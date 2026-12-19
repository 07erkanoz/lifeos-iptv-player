import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lifeostv/data/repositories/content_repository.dart';
import 'package:lifeostv/utils/trailer_matching.dart';
import 'package:lifeostv/utils/work_identity.dart';

/// TMDB read token, built in by CI (`--dart-define=TMDB_TOKEN=…`). A
/// desktop developer build also reads ~/.config/lifeostv/tmdb_token.
const _builtInToken = String.fromEnvironment('TMDB_TOKEN');

String? tmdbToken() {
  if (_builtInToken.isNotEmpty) return _builtInToken;
  if (kIsWeb || !(Platform.isLinux || Platform.isMacOS)) return null;
  try {
    final home = Platform.environment['HOME'] ?? '';
    final t = File('$home/.config/lifeostv/tmdb_token').readAsStringSync();
    return t.trim().isEmpty ? null : t.trim();
  } catch (_) {
    return null;
  }
}

/// null when this build has no TMDB token.
final tmdbServiceProvider = Provider<TmdbService?>((ref) {
  final token = tmdbToken();
  if (token == null) return null;
  final s = TmdbService(token);
  ref.onDispose(s.dispose);
  return s;
});

/// A network failure (not "TMDB has no such title").
class TmdbUnavailable implements Exception {
  const TmdbUnavailable(this.reason);
  final String reason;
  @override
  String toString() => 'TmdbUnavailable($reason)';
}

/// Looks titles up on TMDB and answers in the same shape as the AI
/// catalogue answer, so storage, per-stream mirrors and sync stay one path:
/// `{id, confidence, originalTitle, year, genres, keywords, director, cast,
/// franchise, franchiseOrder, age, summary}`. No mood or content warnings:
/// TMDB has none.
class TmdbService {
  TmdbService(String token, {Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://api.themoviedb.org/3',
              headers: {'Authorization': 'Bearer $token'},
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 20),
            ),
          );

  final Dio _dio;

  // Collection id → its films' ids in release order (one request each).
  final Map<int, Future<List<int>>> _collections = {};

  void dispose() => _dio.close(force: true);

  Future<Map<String, dynamic>> _get(
    String path,
    Map<String, Object?> query,
  ) async {
    for (var attempt = 0; ; attempt++) {
      try {
        final r = await _dio.get<Map<String, dynamic>>(
          path,
          queryParameters: query,
        );
        return r.data ?? const {};
      } on DioException catch (e) {
        final code = e.response?.statusCode;
        if (code == 404) return const {};
        // Rate limit / transient: back off a little and retry.
        if ((code == 429 || code == null || code >= 500) && attempt < 3) {
          final wait = int.tryParse(
            e.response?.headers.value('retry-after') ?? '',
          );
          await Future<void>.delayed(
            Duration(milliseconds: (wait ?? 1) * 1000 * (attempt + 1)),
          );
          continue;
        }
        if (code == 401) throw const TmdbUnavailable('unauthorized');
        throw TmdbUnavailable(code == null ? 'network' : 'http_$code');
      }
    }
  }

  /// [index] goes back as `id` (the position in the asked batch); null
  /// when TMDB has no confident match.
  Future<Map<String, dynamic>?> lookup(
    int index,
    PendingWork w, {
    required String language,
  }) async {
    final tv = w.type == 'series';
    final year = _yearOf(w);
    final lang = tmdbLanguage(language);
    final kind = tv ? 'tv' : 'movie';

    Future<List<Map<String, dynamic>>> search(
      String title, {
      bool withYear = true,
    }) async {
      final r = await _get('/search/$kind', {
        'query': title,
        'language': lang,
        'include_adult': 'false',
        if (withYear && year != null)
          (tv ? 'first_air_date_year' : 'primary_release_year'): year,
      });
      final list = r['results'];
      return [
        for (final e in list is List ? list : const [])
          if (e is Map<String, dynamic>) e,
      ];
    }

    // The cleaned title first; then the other halves of a bilingual name
    // and the raw name lightly cleaned ("Dune: Part Two" must not lose
    // "Dune:" as if it were a language tag).
    final titles = <String>{
      workTitleFor(w.name),
      ...trailerTitleVariants(w.name),
      lightTitle(w.name),
    }.where((t) => t.trim().length > 1).toList();
    ({int id, double confidence})? best;
    for (var k = 0; k < titles.length && best == null; k++) {
      var results = await search(titles[k]);
      if (results.isEmpty && year != null && k == 0) {
        results = await search(titles[k], withYear: false);
      }
      best = pickMatch(titles[k], year, results, tv: tv);
    }
    if (best == null) return null;

    final id = best.id;
    final d = await _get('/$kind/$id', {
      'language': lang,
      'append_to_response': tv
          ? 'aggregate_credits,keywords,content_ratings'
          : 'credits,keywords,release_dates',
    });
    if (d.isEmpty) return null;

    final genres = <String>{
      for (final g in (d['genres'] as List? ?? const []))
        if (g is Map && g['id'] is int) ...?tmdbGenres[g['id']],
    }.toList();

    final credits = (tv ? d['aggregate_credits'] : d['credits']) as Map?;
    final cast = [
      for (final c in (credits?['cast'] as List? ?? const []).take(4))
        if (c is Map && c['name'] is String) c['name'] as String,
    ];
    final director = tv
        ? [
            for (final c in (d['created_by'] as List? ?? const []))
              if (c is Map && c['name'] is String) c['name'] as String,
          ].take(2).join(', ')
        : [
            for (final c in (credits?['crew'] as List? ?? const []))
              if (c is Map && c['job'] == 'Director' && c['name'] is String)
                c['name'] as String,
          ].take(2).join(', ');
    final kw = d['keywords'];
    final kwList = kw is Map ? kw[tv ? 'results' : 'keywords'] : null;
    final keywords = [
      for (final k in kwList is List ? kwList : const [])
        if (k is Map && k['name'] is String) k['name'] as String,
    ].take(6).toList();

    String? franchise;
    int? franchiseOrder;
    final coll = d['belongs_to_collection'];
    if (!tv && coll is Map && coll['id'] is int) {
      franchise = (coll['name'] as String?)?.trim();
      try {
        final parts = await _collectionParts(coll['id'] as int, lang);
        final at = parts.indexOf(id);
        if (at >= 0) franchiseOrder = at + 1;
      } on TmdbUnavailable {
        // The film is still known; only its place in the series is not.
      }
    }

    final date = (tv ? d['first_air_date'] : d['release_date']) as String?;
    final releaseYear = int.tryParse((date ?? '').split('-').first);
    final overview = (d['overview'] as String?)?.trim();
    return {
      'id': index,
      'confidence': best.confidence,
      'originalTitle': (tv ? d['original_name'] : d['original_title']),
      'year': releaseYear,
      'genres': genres,
      'keywords': keywords,
      'director': director.isEmpty ? null : director,
      'cast': cast.isEmpty ? null : cast.join(', '),
      'franchise': franchise,
      'franchiseOrder': franchiseOrder,
      'age': tv
          ? ageFromTv(d['content_ratings'])
          : ageFromMovie(d['release_dates']),
      'summary': overview == null || overview.isEmpty ? null : overview,
      'tmdbId': id,
    };
  }

  Future<List<int>> _collectionParts(int id, String lang) =>
      _collections[id] ??= () async {
        // A failed fetch must not stay cached for the rest of the run.
        try {
          return await _fetchParts(id, lang);
        } catch (_) {
          _collections.remove(id);
          rethrow;
        }
      }();

  Future<List<int>> _fetchParts(int id, String lang) async {
    final c = await _get('/collection/$id', {'language': lang});
    final parts = [
      for (final p in (c['parts'] as List? ?? const []))
        if (p is Map && p['id'] is int)
          (
            id: p['id'] as int,
            date: (p['release_date'] as String?)?.isNotEmpty == true
                ? p['release_date'] as String
                : '9999',
          ),
    ]..sort((a, b) => a.date.compareTo(b.date));
    return [for (final p in parts) p.id];
  }

  static int? _yearOf(PendingWork w) {
    final y = int.tryParse((w.year ?? '').trim().split(RegExp(r'\D')).first);
    if (y != null && y >= 1880 && y <= 2100) return y;
    final fromKey = int.tryParse(w.workKey.split('|').last);
    return fromKey != null && fromKey >= 1880 && fromKey <= 2100
        ? fromKey
        : null;
  }
}

/// The provider's name with only obvious decoration removed: a leading
/// `TR:` / `[DE]` tag, a year in brackets, quality marks.
String lightTitle(String name) => name
    .replaceFirst(RegExp(r'^\s*(\[[A-Za-z]{2,3}\]|[A-Z]{2,3}\s*[:|-])\s*'), '')
    .replaceAll(RegExp(r'[\(\[]\s*(19|20)\d{2}\s*[\)\]]'), ' ')
    .replaceAll(
      RegExp(
        r'\b(4K|UHD|FHD|HD|SD|1080p|720p|2160p|HDR|x26[45]|HEVC)\b',
        caseSensitive: false,
      ),
      ' ',
    )
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

/// `tr` → `tr-TR`; other app languages map to TMDB's form.
String tmdbLanguage(String code) => switch (code) {
  'tr' => 'tr-TR',
  'en' => 'en-US',
  'de' => 'de-DE',
  'fr' => 'fr-FR',
  'es' => 'es-ES',
  'ru' => 'ru-RU',
  'ar' => 'ar-SA',
  _ => 'en-US',
};

/// TMDB genre id → this app's canonical genre ids.
const Map<int, List<String>> tmdbGenres = {
  28: ['action'],
  12: ['adventure'],
  16: ['animation'],
  35: ['comedy'],
  80: ['crime'],
  99: ['documentary'],
  18: ['drama'],
  10751: ['family'],
  14: ['fantasy'],
  36: ['history'],
  27: ['horror'],
  10402: ['music'],
  9648: ['mystery'],
  10749: ['romance'],
  878: ['scifi'],
  53: ['thriller'],
  10752: ['war'],
  37: ['western'],
  // TV
  10759: ['action', 'adventure'],
  10762: ['family'],
  10765: ['scifi', 'fantasy'],
  10768: ['war'],
};

String _fold(String s) => s
    .toLowerCase()
    // 'İ'.toLowerCase() is 'i' + a combining dot: drop marks so
    // "İSTANBUL" stays one word.
    .replaceAll(RegExp(r'\p{M}', unicode: true), '')
    // "KIRMIZI" lower-cases to "kirmizi", "Kırmızı" to "kırmızı".
    .replaceAll('ı', 'i')
    .replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ')
    .trim();

/// The search result that is this title, with how sure we are; null when
/// none is close enough (better no answer than a wrong film).
({int id, double confidence})? pickMatch(
  String title,
  int? year,
  List<Map<String, dynamic>> results, {
  required bool tv,
}) {
  final want = _fold(title);
  if (want.isEmpty) return null;
  final wantWords = want.split(' ').toSet();
  ({int id, double confidence})? best;
  for (final r in results.take(10)) {
    final id = r['id'];
    if (id is! int) continue;
    final names = [
      r[tv ? 'name' : 'title'],
      r[tv ? 'original_name' : 'original_title'],
    ].whereType<String>().map(_fold);
    var sim = 0.0;
    for (final n in names) {
      if (n == want) {
        sim = 1;
        break;
      }
      final words = n.split(' ').toSet();
      final j =
          words.intersection(wantWords).length / words.union(wantWords).length;
      if (j > sim) sim = j;
    }
    final date = (r[tv ? 'first_air_date' : 'release_date'] as String?) ?? '';
    final ry = int.tryParse(date.split('-').first);
    final yearOk = year == null || ry == null ? null : (ry - year).abs() <= 1;
    double? conf;
    if (sim == 1 && yearOk == true) {
      conf = 0.95;
    } else if (sim == 1 && yearOk == null) {
      conf = 0.85;
    } else if (sim >= 0.75 && yearOk == true) {
      conf = 0.8;
    }
    if (conf != null && (best == null || conf > best.confidence)) {
      best = (id: id, confidence: conf);
    }
  }
  return best;
}

String? _ageFromCert(String? c) {
  if (c == null) return null;
  final t = c.trim().toUpperCase();
  if (t.isEmpty) return null;
  const us = {
    'G': '0+',
    'TV-Y': '0+',
    'TV-G': '0+',
    'PG': '7+',
    'TV-Y7': '7+',
    'TV-PG': '7+',
    'PG-13': '13+',
    'TV-14': '13+',
    'R': '16+',
    'NC-17': '18+',
    'TV-MA': '18+',
    'GENEL İZLEYICI': '0+',
    'GENEL İZLEYİCİ': '0+',
    'A': '0+',
    'U': '0+',
  };
  if (us.containsKey(t)) return us[t];
  final n = int.tryParse(RegExp(r'\d+').firstMatch(t)?.group(0) ?? '');
  if (n == null) return null;
  if (n <= 6) return '0+';
  if (n <= 7) return '7+';
  if (n <= 13) return '13+';
  if (n <= 16) return '16+';
  return '18+';
}

/// TR certification first, then US.
String? ageFromMovie(Object? releaseDates) {
  final list = releaseDates is Map ? releaseDates['results'] : null;
  String? of(String country) {
    for (final e in list is List ? list : const []) {
      if (e is Map && e['iso_3166_1'] == country) {
        for (final d in (e['release_dates'] as List? ?? const [])) {
          final a = d is Map
              ? _ageFromCert(d['certification'] as String?)
              : null;
          if (a != null) return a;
        }
      }
    }
    return null;
  }

  return of('TR') ?? of('US');
}

String? ageFromTv(Object? contentRatings) {
  final list = contentRatings is Map ? contentRatings['results'] : null;
  String? of(String country) {
    for (final e in list is List ? list : const []) {
      if (e is Map && e['iso_3166_1'] == country) {
        return _ageFromCert(e['rating'] as String?);
      }
    }
    return null;
  }

  return of('TR') ?? of('US');
}
