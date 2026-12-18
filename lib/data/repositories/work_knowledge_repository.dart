import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/utils/content_language.dart';
import 'package:lifeostv/utils/search_normalizer.dart';

/// A catalogue item standing for a work, with what links it to the work
/// the user is looking at.
class WorkPick {
  const WorkPick(this.channel, this.work, {this.basis = const [], this.note});
  final Channel channel;
  final WorkEnrichmentData work;

  /// Similarity axes ("franchise", "director", "genre", …).
  final List<String> basis;

  /// Free text shown under the poster (an AI list's reason).
  final String? note;
}

/// Reads AI work knowledge for detail pages and lists (Faz 3). Nothing
/// here calls a model: it works on a TV without a key, from knowledge
/// synced in from other devices.
class WorkKnowledgeRepository {
  WorkKnowledgeRepository(this._db);
  final AppDatabase _db;

  static const _similarTtl = Duration(days: 7);

  Future<WorkEnrichmentData?> workOf(String? workKey) async {
    if (workKey == null || workKey.isEmpty) return null;
    return (_db.select(
      _db.workEnrichment,
    )..where((w) => w.workKey.equals(workKey))).getSingleOrNull();
  }

  /// Other parts of [anchor]'s franchise that this account has, in watch
  /// order ([anchor] itself included so the page can show "3 / 8").
  Future<List<WorkPick>> franchiseOf(
    WorkEnrichmentData anchor, {
    Set<String> languages = const {},
  }) async {
    final name = anchor.franchise?.trim();
    if (name == null || name.isEmpty) return const [];
    final works =
        await (_db.select(_db.workEnrichment)
              ..where(
                (w) =>
                    w.franchise.lower().equals(name.toLowerCase()) &
                    w.type.equals(anchor.type) &
                    (w.userEdited.equals(true) |
                        w.confidence.isBiggerThanValue(0)),
              )
              ..orderBy([
                (w) => OrderingTerm(
                  expression: w.franchiseOrder.isNull(),
                ), // numbered first
                (w) => OrderingTerm.asc(w.franchiseOrder),
                (w) => OrderingTerm.asc(w.year),
              ])
              ..limit(60))
            .get();
    if (works.length < 2) return const [];
    final channels = await _channelsFor(works.map((w) => w.workKey), languages);
    return [
      for (final w in works)
        if (channels[w.workKey] != null)
          WorkPick(channels[w.workKey]!, w, basis: const ['franchise']),
    ];
  }

  /// Works most like [anchor] that this account has, best first. Scored
  /// locally from the knowledge and cached in `work_similar`.
  Future<List<WorkPick>> similarTo(
    WorkEnrichmentData anchor, {
    int limit = 14,
    Set<String> languages = const {},
  }) async {
    final stamp = anchor.updatedAt.millisecondsSinceEpoch ~/ 1000;
    final fresh = DateTime.now().subtract(_similarTtl).millisecondsSinceEpoch;
    var cached =
        await (_db.select(_db.workSimilar)
              ..where(
                (s) =>
                    s.workKey.equals(anchor.workKey) &
                    s.sourceStamp.equals(stamp) &
                    s.computedAt.isBiggerThanValue(fresh),
              )
              ..orderBy([(s) => OrderingTerm.asc(s.rank)]))
            .get();
    if (cached.isEmpty) {
      await _computeSimilar(anchor, stamp);
      cached =
          await (_db.select(_db.workSimilar)
                ..where((s) => s.workKey.equals(anchor.workKey))
                ..orderBy([(s) => OrderingTerm.asc(s.rank)]))
              .get();
    }
    final keys = [
      for (final s in cached)
        if (s.similarKey != anchor.workKey) s.similarKey,
    ];
    if (keys.isEmpty) return const [];
    final works = {
      for (final w in await (_db.select(
        _db.workEnrichment,
      )..where((w) => w.workKey.isIn(keys))).get())
        w.workKey: w,
    };
    final channels = await _channelsFor(keys, languages);
    final out = <WorkPick>[];
    for (final s in cached) {
      final ch = channels[s.similarKey];
      final w = works[s.similarKey];
      if (ch == null || w == null) continue;
      out.add(
        WorkPick(
          ch,
          w,
          basis: (s.basis ?? '').split(',').where((b) => b.isNotEmpty).toList(),
        ),
      );
      if (out.length >= limit) break;
    }
    return out;
  }

  /// The given works, in order, as this account's catalogue items; works
  /// the account doesn't have are skipped.
  Future<List<WorkPick>> picksFor(
    List<({String workKey, String? note})> refs, {
    Set<String> languages = const {},
  }) async {
    if (refs.isEmpty) return const [];
    final keys = [for (final r in refs) r.workKey];
    final works = <String, WorkEnrichmentData>{};
    for (var i = 0; i < keys.length; i += 500) {
      final chunk = keys.sublist(i, (i + 500).clamp(0, keys.length));
      for (final w in await (_db.select(
        _db.workEnrichment,
      )..where((w) => w.workKey.isIn(chunk))).get()) {
        works[w.workKey] = w;
      }
    }
    final channels = await _channelsFor(keys, languages);
    return [
      for (final r in refs)
        if (channels[r.workKey] != null && works[r.workKey] != null)
          WorkPick(channels[r.workKey]!, works[r.workKey]!, note: r.note),
    ];
  }

  Future<void> _computeSimilar(WorkEnrichmentData anchor, int stamp) async {
    final genres = splitList(anchor.genreIds);
    if (genres.isEmpty && (anchor.franchise ?? '').isEmpty) return;
    final genreSql = [
      for (final _ in genres)
        "instr(',' || COALESCE(w.genre_ids, '') || ',', ?) > 0",
    ];
    final franchise = anchor.franchise?.trim().toLowerCase();
    final rows = await _db
        .customSelect(
          'SELECT w.* FROM work_enrichment w '
          'WHERE w.type = ? AND w.work_key != ? '
          'AND (w.user_edited = 1 OR w.confidence > 0) '
          'AND (${[...genreSql, if (franchise != null && franchise.isNotEmpty) 'lower(w.franchise) = ?'].join(' OR ')}) '
          'LIMIT 8000',
          variables: [
            Variable.withString(anchor.type),
            Variable.withString(anchor.workKey),
            for (final g in genres) Variable.withString(',$g,'),
            if (franchise != null && franchise.isNotEmpty)
              Variable.withString(franchise),
          ],
          readsFrom: {_db.workEnrichment, _db.channels},
        )
        .get();
    final scored = <({String key, double score, List<String> basis})>[];
    for (final r in rows) {
      final w = _db.workEnrichment.map(r.data);
      final s = workSimilarity(anchor, w);
      if (s.score >= minSimilarity) {
        scored.add((key: w.workKey, score: s.score, basis: s.basis));
      }
    }
    scored.sort((a, b) => b.score.compareTo(a.score));
    // The cache is global (work knowledge is): keep a deep list so every
    // account still finds enough of it in its own catalogue.
    final top = scored.take(200).toList();
    final now = DateTime.now().millisecondsSinceEpoch;
    await _db.transaction(() async {
      await (_db.delete(
        _db.workSimilar,
      )..where((s) => s.workKey.equals(anchor.workKey))).go();
      await _db.accountBatch((b) {
        for (var i = 0; i < top.length; i++) {
          b.insert(
            _db.workSimilar,
            WorkSimilarCompanion.insert(
              workKey: anchor.workKey,
              similarKey: top[i].key,
              score: top[i].score,
              rank: i,
              basis: Value(top[i].basis.join(',')),
              sourceStamp: stamp,
              computedAt: now,
            ),
          );
        }
      });
    });
  }

  /// One catalogue item per work: a copy in a kept language (untagged
  /// first), then the newest.
  Future<Map<String, Channel>> _channelsFor(
    Iterable<String> workKeys,
    Set<String> languages,
  ) async {
    final keys = workKeys.toSet().toList();
    final out = <String, Channel>{};
    final rank = <String, (int, int)>{};
    for (var i = 0; i < keys.length; i += 500) {
      final chunk = keys.sublist(i, (i + 500).clamp(0, keys.length));
      final rows = await (_db.select(_db.channels).join([
        leftOuterJoin(
          _db.categories,
          _db.categories.id.equalsExp(_db.channels.categoryId) &
              _db.categories.type.equalsExp(_db.channels.type) &
              _db.categories.accountId.equalsExp(_db.channels.accountId),
        ),
      ])..where(_db.channels.workKey.isIn(chunk))).get();
      for (final row in rows) {
        final ch = row.readTable(_db.channels);
        final cat = row.readTableOrNull(_db.categories)?.name;
        final key = ch.workKey;
        if (key == null) continue;
        final lang = contentLanguageOf(ch.name, cat);
        final langRank = lang == null ? 0 : (languages.contains(lang) ? 1 : 2);
        final added = int.tryParse(ch.added ?? '') ?? 0;
        final r = (langRank, -added);
        final prev = rank[key];
        if (prev == null ||
            r.$1 < prev.$1 ||
            (r.$1 == prev.$1 && r.$2 < prev.$2)) {
          rank[key] = r;
          out[key] = ch;
        }
      }
    }
    return out;
  }
}

final workKnowledgeRepositoryProvider = Provider<WorkKnowledgeRepository>(
  (ref) => WorkKnowledgeRepository(ref.watch(appDatabaseProvider)),
);

/// Below this two works only share a broad genre.
const double minSimilarity = 3.0;

/// How alike two works are, and on which axes. Shared franchise and
/// creator weigh most, then genres (Jaccard), cast, mood and themes.
({double score, List<String> basis}) workSimilarity(
  WorkEnrichmentData a,
  WorkEnrichmentData b,
) {
  var score = 0.0;
  final basis = <String>[];
  final fa = _fold(a.franchise), fb = _fold(b.franchise);
  if (fa.isNotEmpty && fa == fb) {
    score += 6;
    basis.add('franchise');
  }
  if (_overlap(_names(a.director), _names(b.director)) > 0) {
    score += 3;
    basis.add('director');
  }
  final cast = _overlap(_names(a.castNames), _names(b.castNames));
  if (cast > 0) {
    score += (cast * 1.5).clamp(0, 3);
    basis.add('cast');
  }
  final ga = splitList(a.genreIds).toSet(), gb = splitList(b.genreIds).toSet();
  final gi = ga.intersection(gb).length;
  if (gi > 0) {
    score += 4 * gi / ga.union(gb).length;
    basis.add('genre');
  }
  final moods = _overlap(_names(a.moods), _names(b.moods));
  if (moods > 0) {
    score += moods.clamp(0, 2).toDouble();
    basis.add('mood');
  }
  final themes = _overlap(
    {..._names(a.themes), ..._names(a.keywords)},
    {..._names(b.themes), ..._names(b.keywords)},
  );
  if (themes > 0) {
    score += themes.clamp(0, 3).toDouble();
    basis.add('theme');
  }
  if (a.year != null && b.year != null && (a.year! - b.year!).abs() <= 5) {
    score += 0.5;
  }
  if (a.ageRating != null && a.ageRating == b.ageRating) score += 0.3;
  return (score: score, basis: basis);
}

List<String> splitList(String? s) => [
  for (final p in (s ?? '').split(','))
    if (p.trim().isNotEmpty) p.trim(),
];

String _fold(String? s) => s == null
    ? ''
    : SearchNormalizer.normalise(
        s,
      ).replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ').trim();

Set<String> _names(String? s) => {
  for (final p in splitList(s))
    if (_fold(p).isNotEmpty) _fold(p),
};

int _overlap(Set<String> a, Set<String> b) => a.intersection(b).length;
