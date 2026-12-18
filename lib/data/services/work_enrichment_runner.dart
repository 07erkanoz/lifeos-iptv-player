import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lifeostv/core/playback_signal.dart';
import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/data/repositories/content_repository.dart';
import 'package:lifeostv/data/services/ai_operation.dart';
import 'package:lifeostv/data/services/gemini_service.dart';
import 'package:lifeostv/data/services/lan_sync_service.dart';
import 'package:lifeostv/presentation/state/content_language_provider.dart';
import 'package:lifeostv/presentation/state/locale_provider.dart';
import 'package:lifeostv/utils/genre_catalog.dart';
import 'package:lifeostv/utils/work_identity.dart';

/// Progress of the user-started catalogue enrichment job.
@immutable
class WorkEnrichmentState {
  const WorkEnrichmentState({
    this.running = false,
    this.done = 0,
    this.total = 0,
    this.addedThisRun = 0,
    this.error,
    this.secondsPerWork,
  });

  final bool running;

  /// Works of this account that already have AI knowledge / all works.
  final int done;
  final int total;
  final int addedThisRun;

  /// Last failure ("timeout", "no_key", ...) when the job stopped on it.
  final String? error;

  /// Measured pace, for the time estimate.
  final double? secondsPerWork;

  Duration? get remaining {
    final pace = secondsPerWork;
    if (pace == null || total <= done) return null;
    return Duration(seconds: ((total - done) * pace).round());
  }

  WorkEnrichmentState copyWith({
    bool? running,
    int? done,
    int? total,
    int? addedThisRun,
    String? error,
    bool clearError = false,
    double? secondsPerWork,
  }) => WorkEnrichmentState(
    running: running ?? this.running,
    done: done ?? this.done,
    total: total ?? this.total,
    addedThisRun: addedThisRun ?? this.addedThisRun,
    error: clearError ? null : (error ?? this.error),
    secondsPerWork: secondsPerWork ?? this.secondsPerWork,
  );
}

/// Asks the model (a desktop CLI or Gemini) what each catalogue *work* is
/// — genres, moods, themes, franchise, content warnings, a summary — and
/// stores it once per work in `work_enrichment`, so every stream of that
/// film (4K, [TR], [DE] copies) and every account shares the answer.
class WorkEnrichmentController extends Notifier<WorkEnrichmentState> {
  static const double minConfidence = 0.5;
  static const double mirrorConfidence = 0.65;

  bool _stopRequested = false;
  AiOperation? _op;

  @override
  WorkEnrichmentState build() {
    ref.onDispose(stop);
    unawaited(refreshCounts());
    return const WorkEnrichmentState();
  }

  Future<void> refreshCounts() async {
    try {
      final c = await ref
          .read(contentRepositoryProvider)
          .workEnrichmentCounts();
      if (!ref.mounted) return;
      state = state.copyWith(done: c.done, total: c.total);
    } catch (_) {}
  }

  void stop() {
    _stopRequested = true;
    _op?.cancel();
  }

  Future<void> start() async {
    if (state.running) return;
    final gemini = ref.read(geminiServiceProvider);
    if (gemini == null) {
      state = state.copyWith(error: 'no_key');
      return;
    }
    _stopRequested = false;
    state = state.copyWith(running: true, addedThisRun: 0, clearError: true);
    final repo = ref.read(contentRepositoryProvider);
    final lang = ref.read(resolvedLocaleProvider).languageCode;
    final languages = ref.read(contentLanguagesProvider);
    String? deviceId;
    try {
      deviceId = ref.read(lanSyncServiceProvider).deviceId;
    } catch (_) {}
    final batchSize = gemini.usesCli ? 40 : 20;
    var failures = 0;
    try {
      await repo.refreshWorkKeys();
      await refreshCounts();
      while (!_stopRequested && ref.mounted) {
        if (playbackActiveNotifier.value) {
          await Future<void>.delayed(const Duration(seconds: 5));
          continue;
        }
        final pending = await repo.pendingWorks(
          limit: batchSize,
          languages: languages,
        );
        if (pending.isEmpty) break;
        final started = DateTime.now();
        final op = _op = AiOperation();
        final results = await op.run(
          () => gemini.enrichWorksBatch([
            for (var i = 0; i < pending.length; i++) workPrompt(i, pending[i]),
          ], targetLanguage: lang),
        );
        _op = null;
        if (_stopRequested || !ref.mounted) break;
        if (results == null) {
          failures++;
          if (failures >= 3) {
            state = state.copyWith(error: op.errorCode ?? 'failed');
            break;
          }
          await Future<void>.delayed(Duration(seconds: 10 * failures));
          continue;
        }
        failures = 0;
        final parsed = parseWorkResults(
          pending,
          results,
          language: lang,
          model: gemini.modelLabel,
          deviceId: deviceId,
        );
        await repo.storeWorkKnowledge(parsed.works, parsed.mirrors);
        if (!ref.mounted) return;
        final took = DateTime.now().difference(started).inMilliseconds / 1000;
        state = state.copyWith(
          addedThisRun: state.addedThisRun + parsed.identified,
          done: state.done + pending.length,
          secondsPerWork: took / pending.length,
        );
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[works] enrichment failed: $e');
      if (ref.mounted) state = state.copyWith(error: 'failed');
    } finally {
      if (ref.mounted) {
        state = state.copyWith(running: false);
        await refreshCounts();
      }
    }
  }
}

final workEnrichmentProvider =
    NotifierProvider<WorkEnrichmentController, WorkEnrichmentState>(
      WorkEnrichmentController.new,
    );

/// The item sent to the model for [w]; `id` is its index in the batch.
Map<String, dynamic> workPrompt(int id, PendingWork w) {
  String? cut(String? s, int max) {
    final t = s?.trim();
    if (t == null || t.isEmpty) return null;
    return t.length <= max ? t : t.substring(0, max);
  }

  final year = int.tryParse(w.workKey.split('|').last);
  return {
    'id': id,
    'type': w.type,
    'title': w.name,
    'cleanTitle': workTitleFor(w.name),
    'year': ?year,
    'providerGenre': ?cut(w.genre, 80),
    'category': ?cut(w.category, 80),
    'director': ?cut(w.director, 60),
    'cast': ?cut(w.cast, 120),
  };
}

/// Validated rows from a model answer: every asked work gets a row (an
/// unidentified one is stored with confidence 0 so the queue moves on),
/// and confident ones are mirrored into the per-stream table.
({
  List<WorkEnrichmentCompanion> works,
  List<WorkMirror> mirrors,
  int identified,
})
parseWorkResults(
  List<PendingWork> asked,
  List<Map<String, dynamic>> results, {
  required String language,
  required String model,
  String? deviceId,
}) {
  final byId = <int, Map<String, dynamic>>{};
  for (final r in results) {
    final id = r['id'];
    if (id is num && id.isFinite && id >= 0 && id < asked.length) {
      byId.putIfAbsent(id.toInt(), () => r);
    }
  }
  final now = DateTime.now();
  final works = <WorkEnrichmentCompanion>[];
  final mirrors = <WorkMirror>[];
  var identified = 0;
  for (var i = 0; i < asked.length; i++) {
    final w = asked[i];
    final r = byId[i];
    final conf = _num(r?['confidence']);
    final base = WorkEnrichmentCompanion(
      workKey: Value(w.workKey),
      type: Value(w.type),
      title: Value(workTitleFor(w.name)),
      model: Value(model),
      deviceId: Value(deviceId),
      updatedAt: Value(now),
    );
    if (r == null ||
        conf == null ||
        conf < WorkEnrichmentController.minConfidence ||
        conf > 1) {
      works.add(base.copyWith(confidence: const Value(0)));
      continue;
    }
    identified++;
    final genres = [
      for (final g in _strings(r['genres'], 4))
        if (canonicalGenreById(g.toLowerCase()) != null) g.toLowerCase(),
    ];
    final warn = r['warnings'] is Map ? r['warnings'] as Map : const {};
    int? level(String k) {
      final v = _num(warn[k]);
      return v == null ? null : v.round().clamp(0, 3);
    }

    final violence = level('violence');
    final sex = level('sex');
    final lang = level('language');
    final fear = level('fear');
    final year = _num(r['year'])?.toInt();
    final validYear = year != null && year >= 1880 && year <= now.year + 3
        ? year
        : null;
    final age = _text(r['age']);
    final ageOk = const {'0+', '7+', '13+', '16+', '18+'}.contains(age)
        ? age
        : null;
    final moods = _strings(r['moods'], 3);
    final themes = _strings(r['themes'], 5);
    works.add(
      base.copyWith(
        originalTitle: Value(_text(r['originalTitle'])),
        year: Value(validYear),
        genreIds: Value(genres.isEmpty ? null : genres.join(',')),
        moods: Value(moods.isEmpty ? null : moods.join(', ')),
        themes: Value(themes.isEmpty ? null : themes.join(', ')),
        keywords: Value(_join(_strings(r['keywords'], 6))),
        director: Value(_text(r['director'])),
        castNames: Value(_text(r['cast'])),
        franchise: Value(_text(r['franchise'])),
        franchiseOrder: Value(_num(r['franchiseOrder'])?.toInt()),
        warnViolence: Value(violence),
        warnSex: Value(sex),
        warnLanguage: Value(lang),
        warnFear: Value(fear),
        ageRating: Value(ageOk),
        summary: Value(_text(r['summary'])),
        summaryLang: Value(language),
        confidence: Value(conf.toDouble()),
      ),
    );
    if (conf >= WorkEnrichmentController.mirrorConfidence &&
        genres.isNotEmpty) {
      mirrors.add(
        WorkMirror(
          workKey: w.workKey,
          genres: genres
              .map((g) => canonicalGenreById(g)!.label(language))
              .join(', '),
          year: validYear,
          moods: _join(moods),
          themes: _join(themes),
          warnings: _join(
            warningLabels(
              language,
              violence: violence,
              sex: sex,
              language: lang,
              fear: fear,
            ),
          ),
          ageRating: ageOk,
          confidence: conf.toDouble(),
        ),
      );
    }
  }
  return (works: works, mirrors: mirrors, identified: identified);
}

/// Labels of the warnings rated 2 (moderate) or 3 (strong).
List<String> warningLabels(
  String code, {
  int? violence,
  int? sex,
  int? language,
  int? fear,
}) {
  final tr = code == 'tr';
  return [
    if ((violence ?? 0) >= 2) tr ? 'şiddet' : 'violence',
    if ((sex ?? 0) >= 2) tr ? 'cinsellik' : 'sexual content',
    if ((language ?? 0) >= 2) tr ? 'küfür' : 'strong language',
    if ((fear ?? 0) >= 2) tr ? 'korkutucu sahneler' : 'frightening scenes',
  ];
}

num? _num(Object? v) => v is num && v.isFinite ? v : null;

String? _text(Object? v) {
  if (v is! String) return null;
  final t = v.trim();
  return t.isEmpty ? null : t;
}

String? _join(List<String> v) => v.isEmpty ? null : v.join(', ');

List<String> _strings(Object? v, int max) {
  final list = v is List
      ? v
      : v is String
      ? v.split(',')
      : const [];
  final out = <String>[];
  for (final e in list) {
    final t = _text(e);
    if (t != null && !out.contains(t)) out.add(t);
    if (out.length >= max) break;
  }
  return out;
}

/// Per-stream projection of a stored work, or null when it isn't sure
/// enough to show (or has no genres).
WorkMirror? workMirrorOf(WorkEnrichmentData w, String language) {
  final conf = w.userEdited ? 1.0 : (w.confidence ?? 0);
  if (conf < WorkEnrichmentController.mirrorConfidence) return null;
  final ids = [
    for (final g in (w.genreIds ?? '').split(','))
      if (canonicalGenreById(g.trim()) != null) g.trim(),
  ];
  if (ids.isEmpty) return null;
  return WorkMirror(
    workKey: w.workKey,
    genres: ids.map((g) => canonicalGenreById(g)!.label(language)).join(', '),
    year: w.year,
    moods: w.moods,
    themes: w.themes,
    warnings: _join(
      warningLabels(
        language,
        violence: w.warnViolence,
        sex: w.warnSex,
        language: w.warnLanguage,
        fear: w.warnFear,
      ),
    ),
    ageRating: w.ageRating,
    confidence: conf,
  );
}
