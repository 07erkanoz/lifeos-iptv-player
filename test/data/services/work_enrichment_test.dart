import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/data/datasources/remote/xtream_api_service.dart';
import 'package:lifeostv/data/repositories/content_repository.dart';
import 'package:lifeostv/data/services/sync_service.dart';
import 'package:lifeostv/data/services/work_enrichment_runner.dart';
import 'package:lifeostv/utils/work_identity.dart';

void main() {
  group('workKeyFor', () {
    test('copies of one film share a key', () {
      final a = workKeyFor(name: 'Training Day [DE] (2001)', type: 'movie');
      final b = workKeyFor(
        name: 'Training Day 4K',
        type: 'movie',
        year: '2001',
      );
      final c = workKeyFor(
        name: 'İlk Gün - Training Day (2001)',
        type: 'movie',
      );
      expect(a, 'movie|training day|2001');
      expect(b, a);
      expect(c, a);
    });

    test('type and year separate works; live has none', () {
      expect(
        workKeyFor(name: 'Dune (1984)', type: 'movie'),
        isNot(workKeyFor(name: 'Dune (2021)', type: 'movie')),
      );
      expect(
        workKeyFor(name: 'Fargo', type: 'series'),
        isNot(workKeyFor(name: 'Fargo', type: 'movie')),
      );
      expect(workKeyFor(name: 'TRT 1', type: 'live'), isNull);
    });

    test('title words that look like tags survive', () {
      expect(
        workKeyFor(
          name: 'The Only Living Pickpocket in New York [TR SUB] (2026)',
          type: 'movie',
        ),
        'movie|the only living pickpocket in new york|2026',
      );
      expect(
        workKeyFor(name: 'It Follows (2014)', type: 'movie'),
        'movie|it follows|2014',
      );
      expect(
        workKeyFor(name: 'TR: Dune NEW 4K (2021)', type: 'movie'),
        'movie|dune|2021',
      );
    });

    test('non-Latin titles keep a key', () {
      expect(workKeyFor(name: 'Брат (1997)', type: 'movie'), 'movie|брат|1997');
    });
  });

  group('parseWorkResults', () {
    const asked = [
      PendingWork(workKey: 'movie|alien|1979', type: 'movie', name: 'Alien'),
      PendingWork(workKey: 'movie|xyz|', type: 'movie', name: 'XYZ'),
    ];

    test('keeps only canonical genres and asked ids; tombstones the rest', () {
      final p = parseWorkResults(
        asked,
        [
          {
            'id': 0,
            'genres': ['horror', 'scifi', 'space-opera'],
            'moods': ['gergin', 'karanlık'],
            'warnings': {'violence': 3, 'sex': 0, 'language': 2, 'fear': 3},
            'age': '18+',
            'confidence': 0.95,
            'year': 1979,
          },
          {'id': 7, 'confidence': 0.9},
        ],
        language: 'tr',
        model: 'claude:sonnet',
      );
      expect(p.identified, 1);
      expect(p.works, hasLength(2));
      expect(p.works[0].genreIds.value, 'horror,scifi');
      expect(p.works[0].warnFear.value, 3);
      expect(p.works[1].confidence.value, 0);
      expect(p.mirrors.single.genres, 'Korku, Bilim Kurgu');
      expect(p.mirrors.single.warnings, contains('şiddet'));
    });

    test('low confidence is stored but not mirrored', () {
      final p = parseWorkResults(
        asked,
        [
          {
            'id': 0,
            'genres': ['horror'],
            'confidence': 0.55,
          },
        ],
        language: 'en',
        model: 'gemini',
      );
      expect(p.identified, 1);
      expect(p.mirrors, isEmpty);
    });
  });

  group('storeWorkKnowledge', () {
    late AppDatabase root;
    late AppDatabase db;
    late ContentRepository repo;

    setUp(() async {
      root = AppDatabase.forTesting(
        NativeDatabase.memory(setup: registerAppSqlFunctions),
      );
      await root
          .into(root.accounts)
          .insert(
            AccountsCompanion.insert(
              name: 'A',
              type: 'xtream',
              url: 'https://synthetic.invalid',
            ),
          );
      db = root.forAccount(1);
      repo = ContentRepository(
        db,
        SyncService(db, XtreamApiService(Dio())),
        () => 1,
      );
      for (final (id, name) in [
        (1, 'Alien (1979)'),
        (2, 'Alien [DE] (1979)'),
        (3, 'Heat (1995)'),
      ]) {
        await db
            .into(db.channels)
            .insert(
              ChannelsCompanion.insert(
                streamId: id,
                name: name,
                type: 'movie',
                categoryId: 'c',
              ),
            );
      }
    });
    tearDown(() => root.close());

    test('backfills keys, groups copies, mirrors and respects edits', () async {
      await repo.refreshWorkKeys();
      var pending = await repo.pendingWorks(limit: 10, languages: {'tr'});
      expect(pending.map((w) => w.workKey), {
        'movie|alien|1979',
        'movie|heat|1995',
      });

      final parsed = parseWorkResults(
        pending,
        [
          for (var i = 0; i < pending.length; i++)
            {
              'id': i,
              'genres': [
                pending[i].workKey.contains('alien') ? 'horror' : 'crime',
              ],
              'confidence': 0.9,
            },
        ],
        language: 'tr',
        model: 'test',
      );
      await repo.storeWorkKnowledge(parsed.works, parsed.mirrors);

      expect(await repo.pendingWorks(limit: 10), isEmpty);

      // An unidentified work is asked again once it is 30+ days old.
      final alien = root.update(root.workEnrichment)
        ..where((w) => w.workKey.equals('movie|alien|1979'));
      await alien.write(
        WorkEnrichmentCompanion(
          confidence: const Value(0),
          updatedAt: Value(DateTime.now().subtract(const Duration(days: 40))),
        ),
      );
      expect((await repo.pendingWorks(limit: 10)).map((w) => w.workKey), [
        'movie|alien|1979',
      ]);
      await (root.update(root.workEnrichment)
            ..where((w) => w.workKey.equals('movie|alien|1979')))
          .write(const WorkEnrichmentCompanion(confidence: Value(0.9)));
      final counts = await repo.workEnrichmentCounts();
      expect((counts.done, counts.total), (2, 2));
      final mirrored = await db.select(db.contentEnrichment).get();
      expect(mirrored, hasLength(3));
      expect(mirrored.where((e) => e.streamId == 2).single.genres, 'Korku');

      // A hand-edited work is not overwritten by a later AI answer.
      await (root.update(
        root.workEnrichment,
      )..where((w) => w.workKey.equals('movie|heat|1995'))).write(
        const WorkEnrichmentCompanion(
          userEdited: Value(true),
          genreIds: Value('drama'),
        ),
      );
      await repo.storeWorkKnowledge([
        WorkEnrichmentCompanion.insert(
          workKey: 'movie|heat|1995',
          type: 'movie',
          title: 'Heat',
          genreIds: const Value('comedy'),
        ),
      ], const []);
      final heat = await (root.select(
        root.workEnrichment,
      )..where((w) => w.workKey.equals('movie|heat|1995'))).getSingle();
      expect(heat.genreIds, 'drama');
    });
  });
}
