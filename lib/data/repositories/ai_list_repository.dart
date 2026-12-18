import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/data/repositories/work_knowledge_repository.dart';
import 'package:lifeostv/utils/genre_catalog.dart';

/// Catalogue filters parsed from a smart-list request.
class ListFilter {
  const ListFilter({
    this.kind = 'mixed',
    this.genres = const [],
    this.excludeGenres = const [],
    this.words = const [],
    this.yearFrom,
    this.yearTo,
    this.maxAge,
    this.maxViolence,
    this.maxSex,
    this.maxLanguage,
    this.maxFear,
    this.size = 20,
  });

  factory ListFilter.fromJson(Map<String, dynamic> m) {
    List<String> ids(Object? v) => [
      for (final g in (v is List ? v : const []))
        if (g is String && canonicalGenreById(g.trim().toLowerCase()) != null)
          g.trim().toLowerCase(),
    ];
    int? n(Object? v, int lo, int hi) =>
        v is num && v.isFinite ? v.toInt().clamp(lo, hi) : null;
    final kind = m['kind'];
    return ListFilter(
      kind: kind == 'movie' || kind == 'series' ? kind as String : 'mixed',
      genres: ids(m['genres']),
      excludeGenres: ids(m['excludeGenres']),
      words: [
        for (final w in (m['words'] is List ? m['words'] as List : const []))
          if (w is String && w.trim().length >= 2) w.trim().toLowerCase(),
      ].take(10).toList(),
      yearFrom: n(m['yearFrom'], 1880, 2100),
      yearTo: n(m['yearTo'], 1880, 2100),
      maxAge: n(m['maxAge'], 0, 18),
      maxViolence: n(m['maxViolence'], 0, 3),
      maxSex: n(m['maxSex'], 0, 3),
      maxLanguage: n(m['maxLanguage'], 0, 3),
      maxFear: n(m['maxFear'], 0, 3),
      size: n(m['size'], 5, 40) ?? 20,
    );
  }

  final String kind;
  final List<String> genres;
  final List<String> excludeGenres;
  final List<String> words;
  final int? yearFrom;
  final int? yearTo;
  final int? maxAge;
  final int? maxViolence;
  final int? maxSex;
  final int? maxLanguage;
  final int? maxFear;
  final int size;
}

class AiListWithItems {
  const AiListWithItems(this.list, this.items);
  final AiList list;
  final List<AiListItem> items;
}

/// Smart lists: stored by work key so they travel between devices and
/// accounts; shown with whatever copy this account has of each work.
class AiListRepository {
  AiListRepository(this._db);
  final AppDatabase _db;

  Stream<List<AiList>> watchLists({bool pinnedOnly = false}) {
    final q = _db.select(_db.aiLists)
      ..where(
        (l) =>
            l.deleted.equals(false) &
            (pinnedOnly ? l.pinned.equals(true) : const Constant(true)),
      )
      ..orderBy([(l) => OrderingTerm.desc(l.createdAt)]);
    return q.watch();
  }

  Future<List<AiListItem>> itemsOf(String listId) =>
      (_db.select(_db.aiListItems)
            ..where((i) => i.listId.equals(listId))
            ..orderBy([(i) => OrderingTerm.asc(i.position)]))
          .get();

  /// Works of the catalogue that fit [f], most relevant first, for the
  /// model to pick from. Only works this account has and the model knows.
  Future<List<WorkEnrichmentData>> candidates(
    ListFilter f, {
    int limit = 220,
  }) async {
    final where = <String>['(w.user_edited = 1 OR w.confidence > 0)'];
    final vars = <Variable>[];
    if (f.kind != 'mixed') {
      where.add('w.type = ?');
      vars.add(Variable.withString(f.kind));
    }
    if (f.genres.isNotEmpty) {
      where.add(
        '(${[for (final _ in f.genres) "instr(',' || COALESCE(w.genre_ids,'') || ',', ?) > 0"].join(' OR ')})',
      );
      vars.addAll([for (final g in f.genres) Variable.withString(',$g,')]);
    }
    for (final g in f.excludeGenres) {
      where.add("instr(',' || COALESCE(w.genre_ids,'') || ',', ?) = 0");
      vars.add(Variable.withString(',$g,'));
    }
    if (f.yearFrom != null) {
      where.add('w.year >= ?');
      vars.add(Variable.withInt(f.yearFrom!));
    }
    if (f.yearTo != null) {
      where.add('w.year <= ?');
      vars.add(Variable.withInt(f.yearTo!));
    }
    if (f.maxAge != null) {
      // Unknown age is not allowed under a family limit.
      where.add(
        "w.age_rating IS NOT NULL AND "
        "CAST(REPLACE(w.age_rating, '+', '') AS INTEGER) <= ?",
      );
      vars.add(Variable.withInt(f.maxAge!));
    }
    for (final (col, max) in [
      ('warn_violence', f.maxViolence),
      ('warn_sex', f.maxSex),
      ('warn_language', f.maxLanguage),
      ('warn_fear', f.maxFear),
    ]) {
      if (max == null) continue;
      where.add('COALESCE(w.$col, 0) <= ?');
      vars.add(Variable.withInt(max));
    }
    final scope = _db.accountScope;
    if (scope != null) {
      where.add(
        'EXISTS (SELECT 1 FROM channels c WHERE c.account_id = ? '
        'AND c.work_key = w.work_key)',
      );
      vars.add(Variable.withInt(scope));
    }
    const text =
        "lower(COALESCE(w.title,'') || ' ' || COALESCE(w.original_title,'') "
        "|| ' ' || COALESCE(w.moods,'') || ' ' || COALESCE(w.themes,'') || ' ' "
        "|| COALESCE(w.keywords,'') || ' ' || COALESCE(w.franchise,'') || ' ' "
        "|| COALESCE(w.director,'') || ' ' || COALESCE(w.cast_names,'') || ' ' "
        "|| COALESCE(w.summary,''))";
    final relevance = f.words.isEmpty
        ? '0'
        : [for (final _ in f.words) '(instr($text, ?) > 0)'].join(' + ');
    final orderVars = [for (final w in f.words) Variable.withString(w)];
    final rows = await _db
        .customSelect(
          'SELECT w.*, ($relevance) AS rel FROM work_enrichment w '
          'WHERE ${where.join(' AND ')} '
          'ORDER BY rel DESC, w.confidence DESC, w.year DESC LIMIT ?',
          variables: [...orderVars, ...vars, Variable.withInt(limit)],
          readsFrom: {_db.workEnrichment, _db.channels},
        )
        .get();
    // With words, a title matching none of them is only filler: keep it
    // only when the genre filter alone is meaningful.
    return [
      for (final r in rows)
        if (f.words.isEmpty || f.genres.isNotEmpty || r.read<int>('rel') > 0)
          _db.workEnrichment.map(r.data),
    ];
  }

  Future<String> create({
    required String title,
    required String prompt,
    required String kind,
    required List<({String workKey, String? reason})> items,
    String? model,
    String? deviceId,
  }) async {
    final id = _newId();
    final now = DateTime.now();
    await _db.transaction(() async {
      await _db
          .into(_db.aiLists)
          .insert(
            AiListsCompanion.insert(
              id: id,
              title: title,
              prompt: prompt,
              kind: Value(kind),
              model: Value(model),
              deviceId: Value(deviceId),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
      await _writeItems(id, items);
    });
    return id;
  }

  Future<void> setPinned(String id, bool pinned) =>
      (_db.update(_db.aiLists)..where((l) => l.id.equals(id))).write(
        AiListsCompanion(
          pinned: Value(pinned),
          updatedAt: Value(DateTime.now()),
        ),
      );

  Future<void> rename(String id, String title) =>
      (_db.update(_db.aiLists)..where((l) => l.id.equals(id))).write(
        AiListsCompanion(title: Value(title), updatedAt: Value(DateTime.now())),
      );

  /// Kept as a tombstone so the deletion reaches the other devices.
  Future<void> delete(String id) => _db.transaction(() async {
    await (_db.update(_db.aiLists)..where((l) => l.id.equals(id))).write(
      AiListsCompanion(
        deleted: const Value(true),
        updatedAt: Value(DateTime.now()),
      ),
    );
    await (_db.delete(_db.aiListItems)..where((i) => i.listId.equals(id))).go();
  });

  Future<void> _writeItems(
    String id,
    List<({String workKey, String? reason})> items,
  ) async {
    await (_db.delete(_db.aiListItems)..where((i) => i.listId.equals(id))).go();
    final seen = <String>{};
    var pos = 0;
    for (final it in items) {
      if (!seen.add(it.workKey)) continue;
      await _db
          .into(_db.aiListItems)
          .insert(
            AiListItemsCompanion.insert(
              listId: id,
              workKey: it.workKey,
              position: pos++,
              reason: Value(it.reason),
            ),
          );
    }
  }

  // ── Sync ──────────────────────────────────────────────────────────────

  Future<List<Map<String, dynamic>>> exportAll() async {
    final lists = await _db.select(_db.aiLists).get();
    final items = await _db.select(_db.aiListItems).get();
    final byList = <String, List<AiListItem>>{};
    for (final i in items) {
      (byList[i.listId] ??= []).add(i);
    }
    return [
      for (final l in lists)
        aiListToWire(
          l,
          [...?byList[l.id]]..sort((a, b) => a.position.compareTo(b.position)),
        ),
    ];
  }

  /// Applies peer lists: a list is replaced only by a newer version of
  /// itself (see [aiListWins]); unchanged ones write nothing.
  Future<int> merge(List<dynamic> raw) async {
    var changed = 0;
    await _db.transaction(() async {
      for (final r in raw) {
        final remote = aiListFromWire(r);
        if (remote == null) continue;
        final local = await (_db.select(
          _db.aiLists,
        )..where((l) => l.id.equals(remote.list.id))).getSingleOrNull();
        final localItems = local == null
            ? const <AiListItem>[]
            : await itemsOf(local.id);
        if (!aiListWins(
          remote,
          local == null ? null : AiListWithItems(local, localItems),
        )) {
          continue;
        }
        await _db.into(_db.aiLists).insertOnConflictUpdate(remote.list);
        await _writeItems(remote.list.id, [
          if (!remote.list.deleted)
            for (final i in remote.items)
              (workKey: i.workKey, reason: i.reason),
        ]);
        changed++;
      }
    });
    return changed;
  }

  static String _newId() {
    final r = Random.secure();
    return List.generate(
      16,
      (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }
}

final aiListRepositoryProvider = Provider<AiListRepository>(
  (ref) => AiListRepository(ref.watch(appDatabaseProvider)),
);

Map<String, dynamic> aiListToWire(AiList l, List<AiListItem> items) => {
  'id': l.id,
  'title': l.title,
  'prompt': l.prompt,
  'kind': l.kind,
  'pinned': l.pinned,
  'deleted': l.deleted,
  'model': l.model,
  'deviceId': l.deviceId,
  'createdAt': l.createdAt.millisecondsSinceEpoch,
  'updatedAt': l.updatedAt.millisecondsSinceEpoch,
  'items': [
    for (final i in items) {'workKey': i.workKey, 'reason': i.reason},
  ],
};

AiListWithItems? aiListFromWire(Object? raw) {
  if (raw is! Map) return null;
  final id = raw['id'];
  final title = raw['title'];
  if (id is! String ||
      !RegExp(r'^[0-9a-f]{8,64}$').hasMatch(id) ||
      title is! String) {
    return null;
  }
  final now = DateTime.now().millisecondsSinceEpoch;
  DateTime at(Object? v) => DateTime.fromMillisecondsSinceEpoch(
    v is num && v.isFinite ? v.toInt().clamp(0, now) : 0,
  );
  String? str(Object? v, int max) =>
      v is String ? (v.length <= max ? v : v.substring(0, max)) : null;
  final kind = raw['kind'];
  final items = <AiListItem>[];
  var pos = 0;
  for (final it in (raw['items'] is List ? raw['items'] as List : const [])) {
    if (it is! Map || it['workKey'] is! String) continue;
    final key = it['workKey'] as String;
    if (key.split('|').length != 3 || key.length > 300) continue;
    items.add(
      AiListItem(
        listId: id,
        workKey: key,
        position: pos++,
        reason: str(it['reason'], 200),
      ),
    );
    if (items.length >= 60) break;
  }
  return AiListWithItems(
    AiList(
      id: id,
      title: str(title, 80)!,
      prompt: str(raw['prompt'], 500) ?? '',
      kind: kind == 'movie' || kind == 'series' ? kind as String : 'mixed',
      pinned: raw['pinned'] != false,
      deleted: raw['deleted'] == true,
      model: str(raw['model'], 100),
      deviceId: str(raw['deviceId'], 100),
      createdAt: at(raw['createdAt']),
      updatedAt: at(raw['updatedAt']),
    ),
    items,
  );
}

/// Whether [remote] should replace [local]: a newer edit (whole seconds,
/// as stored) wins; ties are broken the same way on both devices.
bool aiListWins(AiListWithItems remote, AiListWithItems? local) {
  if (local == null) return true;
  int sec(AiList l) => l.updatedAt.millisecondsSinceEpoch ~/ 1000;
  final c = sec(remote.list).compareTo(sec(local.list));
  if (c != 0) return c > 0;
  final d = (remote.list.deviceId ?? '').compareTo(local.list.deviceId ?? '');
  if (d != 0) return d > 0;
  String body(AiListWithItems x) {
    final m = aiListToWire(x.list, x.items)
      ..['updatedAt'] = sec(x.list)
      ..['createdAt'] = x.list.createdAt.millisecondsSinceEpoch ~/ 1000;
    return jsonEncode(m);
  }

  return body(remote).compareTo(body(local)) > 0;
}

/// Helper for UI: the list's works as catalogue items of this account.
Future<List<WorkPick>> picksOfList(
  WorkKnowledgeRepository works,
  List<AiListItem> items, {
  Set<String> languages = const {},
}) => works.picksFor([
  for (final i in items) (workKey: i.workKey, note: i.reason),
], languages: languages);
