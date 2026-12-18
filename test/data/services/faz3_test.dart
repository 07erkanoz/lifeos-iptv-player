import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/data/repositories/ai_list_repository.dart';
import 'package:lifeostv/data/repositories/work_knowledge_repository.dart';
import 'package:lifeostv/data/services/ai_list_builder.dart';
import 'package:lifeostv/data/services/lan_sync_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

WorkEnrichmentData w(
  String title, {
  int year = 2000,
  String type = 'movie',
  String? genres,
  String? franchise,
  int? order,
  String? director,
  String? cast,
  String? moods,
  String? age,
  int? fear,
  double conf = 0.9,
}) => WorkEnrichmentData(
  workKey: '$type|${title.toLowerCase()}|$year',
  type: type,
  title: title,
  year: year,
  genreIds: genres,
  franchise: franchise,
  franchiseOrder: order,
  director: director,
  castNames: cast,
  moods: moods,
  ageRating: age,
  warnFear: fear,
  confidence: conf,
  source: 'ai',
  userEdited: false,
  schemaVersion: 1,
  updatedAt: DateTime.fromMillisecondsSinceEpoch(1000000),
  changedAt: 0,
);

void main() {
  test('similarity weighs franchise and director over a shared genre', () {
    final a = w('Alien', genres: 'horror,scifi', director: 'Ridley Scott');
    final sameMaker = w(
      'Prometheus',
      genres: 'scifi',
      director: 'Ridley Scott',
    );
    final genreOnly = w('Event Horizon', genres: 'horror,scifi');
    final unrelated = w('Notting Hill', genres: 'romance,comedy');
    expect(
      workSimilarity(a, sameMaker).score,
      greaterThan(workSimilarity(a, genreOnly).score),
    );
    expect(workSimilarity(a, sameMaker).basis, contains('director'));
    expect(workSimilarity(a, unrelated).score, lessThan(minSimilarity));
  });

  group('catalogue', () {
    late AppDatabase root;
    late AppDatabase db;

    Future<void> add(WorkEnrichmentData x, int streamId, {String? name}) async {
      await root.into(root.workEnrichment).insert(x);
      await db
          .into(db.channels)
          .insert(
            ChannelsCompanion.insert(
              streamId: streamId,
              name: name ?? '${x.title} (${x.year})',
              type: x.type,
              categoryId: 'c',
              workKey: Value(x.workKey),
            ),
          );
    }

    setUp(() async {
      root = AppDatabase.forTesting(
        NativeDatabase.memory(setup: registerAppSqlFunctions),
      );
      await root
          .into(root.accounts)
          .insert(
            AccountsCompanion.insert(name: 'A', type: 'xtream', url: 'x://a'),
          );
      db = root.forAccount(1);
    });
    tearDown(() => root.close());

    test('franchise in watch order, similar excludes unrelated', () async {
      await add(
        w('HP 3', franchise: 'Harry Potter', order: 3, genres: 'fantasy'),
        3,
      );
      await add(
        w('HP 1', franchise: 'Harry Potter', order: 1, genres: 'fantasy'),
        1,
      );
      await add(
        w('HP 2', franchise: 'harry potter', order: 2, genres: 'fantasy'),
        2,
      );
      await add(w('Heat', genres: 'crime'), 9);
      final repo = WorkKnowledgeRepository(db);
      final anchor = await repo.workOf('movie|hp 2|2000');
      final f = await repo.franchiseOf(anchor!);
      expect([for (final p in f) p.work.title], ['HP 1', 'HP 2', 'HP 3']);
      final sim = await repo.similarTo(anchor);
      expect([
        for (final p in sim) p.work.title,
      ], containsAll(['HP 1', 'HP 3']));
      expect([for (final p in sim) p.work.title], isNot(contains('Heat')));
      // Cached in SQL.
      expect(await root.select(root.workSimilar).get(), isNotEmpty);
    });

    test('similar cache serves another account too', () async {
      await add(w('HP 1', franchise: 'HP', order: 1, genres: 'fantasy'), 1);
      await add(w('HP 2', franchise: 'HP', order: 2, genres: 'fantasy'), 2);
      // HP 3 exists only in account 2.
      await root
          .into(root.workEnrichment)
          .insert(w('HP 3', franchise: 'HP', order: 3, genres: 'fantasy'));
      await root
          .into(root.accounts)
          .insert(
            AccountsCompanion.insert(name: 'B', type: 'xtream', url: 'x://b'),
          );
      final db2 = root.forAccount(2);
      await db2
          .into(db2.channels)
          .insert(
            ChannelsCompanion.insert(
              streamId: 30,
              name: 'HP 3 (2000)',
              type: 'movie',
              categoryId: 'c',
              workKey: const Value('movie|hp 3|2000'),
            ),
          );
      final anchor = await WorkKnowledgeRepository(
        db,
      ).workOf('movie|hp 1|2000');
      await WorkKnowledgeRepository(db).similarTo(anchor!); // fills cache
      final onB = await WorkKnowledgeRepository(db2).similarTo(anchor);
      expect([for (final p in onB) p.work.title], ['HP 3']);
    });

    test('a copy in a kept language is preferred', () async {
      final x = w('Dune', year: 2021, genres: 'scifi');
      await add(x, 1, name: 'Dune [DE] (2021)');
      await db
          .into(db.channels)
          .insert(
            ChannelsCompanion.insert(
              streamId: 2,
              name: 'Dune (2021)',
              type: 'movie',
              categoryId: 'c',
              workKey: Value(x.workKey),
            ),
          );
      final picks = await WorkKnowledgeRepository(
        db,
      ).picksFor([(workKey: x.workKey, note: 'n')], languages: {'tr'});
      expect(picks.single.channel.streamId, 2);
      expect(picks.single.note, 'n');
    });

    test('family limits drop unknown ages and scary titles', () async {
      await add(
        w('Toy Story', genres: 'animation,family', age: '0+', fear: 0),
        1,
      );
      await add(w('Coraline', genres: 'animation', age: '7+', fear: 2), 2);
      await add(w('Shrek', genres: 'animation,comedy', fear: 0), 3); // no age
      await add(w('Up', genres: 'animation', age: '7+', fear: 0, conf: 0), 4);
      final c = await AiListRepository(db).candidates(
        ListFilter.fromJson({
          'genres': ['animation'],
          'maxAge': 7,
          'maxFear': 1,
        }),
      );
      expect([for (final x in c) x.title], ['Toy Story']);
    });

    test('words rank matches first', () async {
      await add(w('A', genres: 'scifi', moods: 'cozy'), 1);
      await add(w('B', genres: 'scifi', moods: 'space, tense'), 2);
      final c = await AiListRepository(db).candidates(
        ListFilter.fromJson({
          'genres': ['scifi'],
          'words': ['space'],
        }),
      );
      expect(c.first.title, 'B');
    });

    test('model picks: only given ids, each once', () {
      final cands = [w('A'), w('B')];
      final items = listItemsFrom({
        'items': [
          {'id': 1, 'reason': 'r'},
          {'id': 1},
          {'id': 7},
          {'id': 0, 'reason': '  '},
        ],
      }, cands);
      expect(
        [for (final i in items) i.workKey],
        [cands[1].workKey, cands[0].workKey],
      );
      expect(items.last.reason, isNull);
    });
  });

  group('list sync', () {
    late AppDatabase a, b;
    late AiListRepository ra, rb;
    late LanSyncService sa, sb;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      a = AppDatabase.forTesting(NativeDatabase.memory());
      b = AppDatabase.forTesting(NativeDatabase.memory());
      ra = AiListRepository(a);
      rb = AiListRepository(b);
      sa = LanSyncService(a, prefs);
      sb = LanSyncService(b, prefs);
    });
    tearDown(() async {
      await a.close();
      await b.close();
    });

    Future<void> aToB() async =>
        sb.mergeSyncSnapshot(await sa.buildSyncSnapshot());
    Future<void> bToA() async =>
        sa.mergeSyncSnapshot(await sb.buildSyncSnapshot());

    test(
      'a list reaches the other device; a newer edit wins; delete travels',
      () async {
        final id = await ra.create(
          title: 'Aile',
          prompt: 'aile filmleri',
          kind: 'movie',
          items: [(workKey: 'movie|toy story|1995', reason: 'r')],
          deviceId: 'a',
        );
        await aToB();
        expect((await rb.itemsOf(id)).single.workKey, 'movie|toy story|1995');

        // B renames later; A's older copy must not overwrite it.
        await Future<void>.delayed(const Duration(milliseconds: 1100));
        await rb.rename(id, 'Aile gecesi');
        await aToB();
        await bToA();
        for (final db in [a, b]) {
          expect(
            (await db.select(db.aiLists).getSingle()).title,
            'Aile gecesi',
          );
        }
        expect((await ra.itemsOf(id)), hasLength(1)); // items kept

        await Future<void>.delayed(const Duration(milliseconds: 1100));
        await ra.delete(id);
        await aToB();
        final onB = await b.select(b.aiLists).getSingle();
        expect(onB.deleted, isTrue);
        expect(await rb.itemsOf(id), isEmpty);
        // A second exchange changes nothing.
        expect(await rb.merge(await ra.exportAll()), 0);
      },
    );
  });
}
