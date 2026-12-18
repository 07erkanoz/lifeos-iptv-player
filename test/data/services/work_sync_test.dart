import 'dart:io';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:dio/dio.dart';
import 'package:lifeostv/data/datasources/remote/xtream_api_service.dart';
import 'package:lifeostv/data/repositories/content_repository.dart';
import 'package:lifeostv/data/services/lan_sync_service.dart';
import 'package:lifeostv/data/services/sync_service.dart';
import 'package:lifeostv/data/services/work_sync.dart';
import 'package:shared_preferences/shared_preferences.dart';

WorkEnrichmentData work({
  String key = 'movie|alien|1979',
  double? confidence = 0.9,
  bool userEdited = false,
  int updatedSec = 1000,
  String device = 'a',
  String? genres = 'horror,scifi',
  String? summary,
  String? franchise,
  int schema = 1,
}) => WorkEnrichmentData(
  workKey: key,
  type: key.split('|').first,
  title: 'Alien',
  genreIds: genres,
  summary: summary,
  summaryLang: summary == null ? null : 'tr',
  franchise: franchise,
  confidence: confidence,
  source: userEdited ? 'user' : 'ai',
  userEdited: userEdited,
  schemaVersion: schema,
  deviceId: device,
  updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedSec * 1000),
  changedAt: 0,
);

WorkEnrichmentData roundTrip(WorkEnrichmentData w) =>
    workFromWire(workToWire(w))!;

void main() {
  group('merge rules', () {
    test('a hand edit beats any AI answer, even a newer one', () {
      final edit = work(userEdited: true, genres: 'drama', updatedSec: 10);
      final ai = work(confidence: 1, updatedSec: 99999, device: 'z');
      expect(mergeWork(edit, roundTrip(ai)), isNull); // local edit kept
      expect(mergeWork(ai, roundTrip(edit))!.genreIds, 'drama');
    });

    test('between two edits the newer wins', () {
      final old = work(userEdited: true, genres: 'drama', updatedSec: 10);
      final neu = work(userEdited: true, genres: 'crime', updatedSec: 20);
      expect(mergeWork(old, roundTrip(neu))!.genreIds, 'crime');
      expect(mergeWork(neu, roundTrip(old)), isNull);
    });

    test('an identified work beats an unknown marker', () {
      final unknown = work(confidence: 0, genres: null, updatedSec: 5000);
      final known = work(confidence: 0.6, updatedSec: 1);
      expect(mergeWork(unknown, roundTrip(known))!.genreIds, 'horror,scifi');
      expect(mergeWork(known, roundTrip(unknown)), isNull);
    });

    test('higher confidence wins; the loser only fills empty fields', () {
      final strong = work(confidence: 0.9, summary: null);
      final weak = work(
        confidence: 0.7,
        genres: 'comedy',
        summary: 'Uzayda bir gemi.',
        franchise: 'Alien',
        device: 'b',
      );
      final m = mergeWork(strong, roundTrip(weak))!;
      expect(m.genreIds, 'horror,scifi');
      expect(m.summary, 'Uzayda bir gemi.');
      expect(m.franchise, 'Alien');
      expect(m.confidence, 0.9);
    });

    test('both devices converge whichever merges first', () {
      final a = work(confidence: 0.8, summary: 'A', device: 'a');
      final b = work(
        confidence: 0.8,
        genres: null,
        franchise: 'Alien',
        device: 'b',
      );
      final onA = mergeWork(a, roundTrip(b)) ?? a;
      final onB = mergeWork(b, roundTrip(a)) ?? b;
      expect(workToWire(onA), workToWire(onB));
      // A second exchange changes nothing: no ping-pong.
      expect(mergeWork(onA, roundTrip(onB)), isNull);
      expect(mergeWork(onB, roundTrip(onA)), isNull);
    });

    test('a future clock cannot win forever; bad rows are dropped', () {
      final future = workToWire(work())
        ..['updatedAt'] = DateTime(2999).millisecondsSinceEpoch;
      expect(
        workFromWire(
          future,
        )!.updatedAt.isAfter(DateTime.now().add(const Duration(minutes: 1))),
        isFalse,
      );
      expect(workFromWire({'workKey': 'live|x|', 'type': 'live'}), isNull);
      expect(workFromWire({'workKey': 'garbage', 'type': 'movie'}), isNull);
    });
  });

  group('device sync', () {
    late AppDatabase phoneRoot, tvRoot;
    late AppDatabase tv;
    late LanSyncService phoneSvc, tvSvc;

    Future<void> addWork(AppDatabase db, WorkEnrichmentData w, int at) =>
        db.into(db.workEnrichment).insert(w.copyWith(changedAt: at));

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      phoneRoot = AppDatabase.forTesting(NativeDatabase.memory());
      tvRoot = AppDatabase.forTesting(NativeDatabase.memory());
      await tvRoot
          .into(tvRoot.accounts)
          .insert(
            AccountsCompanion.insert(
              name: 'TV',
              type: 'xtream',
              url: 'https://other.invalid',
            ),
          );
      tv = tvRoot.forAccount(1);
      await tv
          .into(tv.channels)
          .insert(
            ChannelsCompanion.insert(
              streamId: 42,
              name: 'Alien [TR] (1979)',
              type: 'movie',
              categoryId: 'c',
              workKey: const Value('movie|alien|1979'),
            ),
          );
      phoneSvc = LanSyncService(phoneRoot, prefs);
      tvSvc = LanSyncService(tv, prefs);
    });
    tearDown(() async {
      await phoneRoot.close();
      await tvRoot.close();
    });

    test(
      'phone knowledge reaches a TV without a key, on another account',
      () async {
        await addWork(phoneRoot, work(), 5);
        await tvSvc.mergeSyncSnapshot(await phoneSvc.buildSyncSnapshot());
        final got = await tvRoot.select(tvRoot.workEnrichment).getSingle();
        expect(got.genreIds, 'horror,scifi');
        expect(got.updatedAt, work().updatedAt); // provenance kept
        final mirrored = await tv.select(tv.contentEnrichment).getSingle();
        expect(mirrored.streamId, 42);
        expect(mirrored.genres, isNotEmpty);
      },
    );

    test('a TV edit survives the phone sync and travels back', () async {
      await addWork(phoneRoot, work(confidence: 1, updatedSec: 9000), 5);
      await addWork(
        tvRoot,
        work(userEdited: true, genres: 'comedy', updatedSec: 10, device: 't'),
        7,
      );
      await tvSvc.mergeSyncSnapshot(await phoneSvc.buildSyncSnapshot());
      await phoneSvc.mergeSyncSnapshot(await tvSvc.buildSyncSnapshot());
      for (final db in [tvRoot, phoneRoot]) {
        final w = await db.select(db.workEnrichment).getSingle();
        expect(w.genreIds, 'comedy');
        expect(w.userEdited, isTrue);
      }
    });

    test('pages follow the change cursor', () async {
      for (var i = 0; i < workSyncPageSize + 5; i++) {
        await addWork(phoneRoot, work(key: 'movie|m$i|2000'), 100 + i);
      }
      final first = await phoneSvc.buildSyncSnapshot();
      expect((first['works'] as List).length, workSyncPageSize);
      expect(first['worksMore'], isTrue);
      final second = await phoneSvc.buildSyncSnapshot(
        worksAfter: first['worksCursor'],
      );
      expect((second['works'] as List).length, 5);
      expect(second['worksMore'], isFalse);
      final third = await phoneSvc.buildSyncSnapshot(
        worksAfter: second['worksCursor'],
      );
      expect(third['works'], isEmpty);
      expect(third['worksCursor'], second['worksCursor']);
    });

    test(
      'an empty enrichment row from a peer never clears local data',
      () async {
        await tv
            .into(tv.contentEnrichment)
            .insert(
              ContentEnrichmentCompanion.insert(
                streamId: 42,
                type: 'movie',
                year: const Value(1979),
              ),
            );
        final own = await tvSvc.buildSyncSnapshot();
        await tvSvc.mergeSyncSnapshot({
          'contentAccountKey': own['contentAccountKey'],
          'accountKeys': own['accountKeys'],
          'enrichment': [
            {'streamId': 42, 'type': 'movie', 'genres': null, 'year': null},
          ],
        });
        final row = await tv.select(tv.contentEnrichment).getSingle();
        expect(row.year, 1979);
      },
    );

    test('a late AI answer keeps a synced work and its mirror', () async {
      await addWork(phoneRoot, work(genres: 'horror'), 5);
      await tvSvc.mergeSyncSnapshot(await phoneSvc.buildSyncSnapshot());
      final before = await tv.select(tv.contentEnrichment).getSingle();
      final repo = ContentRepository(
        tv,
        SyncService(tv, XtreamApiService(Dio())),
        () => 1,
      );
      await repo.storeWorkKnowledge(
        [
          WorkEnrichmentCompanion.insert(
            workKey: 'movie|alien|1979',
            type: 'movie',
            title: 'Alien',
            genreIds: const Value('comedy'),
            confidence: const Value(0.9),
          ),
        ],
        const [WorkMirror(workKey: 'movie|alien|1979', genres: 'Komedi')],
      );
      expect(
        (await tvRoot.select(tvRoot.workEnrichment).getSingle()).genreIds,
        'horror',
      );
      expect(
        (await tv.select(tv.contentEnrichment).getSingle()).genres,
        before.genres,
      );
    });

    test('merging the same data twice writes nothing', () async {
      await addWork(phoneRoot, work(), 5);
      final snap = await phoneSvc.buildSyncSnapshot();
      expect(await tvSvc.mergeWorks(snap['works'] as List), 1);
      expect(await tvSvc.mergeWorks(snap['works'] as List), 0);
    });

    test(
      'over HTTP: paged first sync, edits kept, a re-sync writes nothing',
      () async {
        for (var i = 0; i < workSyncPageSize + 5; i++) {
          await addWork(phoneRoot, work(key: 'movie|m$i|2000'), 100 + i);
        }
        await addWork(phoneRoot, work(confidence: 1, updatedSec: 9000), 9000);
        await addWork(
          tvRoot,
          work(userEdited: true, genres: 'comedy', updatedSec: 10, device: 't'),
          7,
        );
        tvSvc.addTrustedPeer(
          const TrustedPeer(token: 'tok', deviceId: 'phone', name: 'Phone'),
        );
        final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
        server.listen(tvSvc.handleRequestForTest);
        addTearDown(() => server.close(force: true));
        final peer = SyncPeer(
          name: 'TV',
          host: '127.0.0.1',
          port: server.port,
          deviceId: 'tv',
        );

        expect(await phoneSvc.syncWithPeerForTest(peer, 'tok'), isTrue);
        final onTv = await tvRoot.select(tvRoot.workEnrichment).get();
        expect(onTv.length, workSyncPageSize + 6);
        final alienTv = onTv.firstWhere((w) => w.workKey == 'movie|alien|1979');
        expect(alienTv.genreIds, 'comedy');
        final alienPhone = await (phoneRoot.select(
          phoneRoot.workEnrichment,
        )..where((w) => w.workKey.equals('movie|alien|1979'))).getSingle();
        expect(alienPhone.genreIds, 'comedy');
        expect(alienPhone.userEdited, isTrue);

        Future<List<int>> stamps() async => [
          for (final db in [phoneRoot, tvRoot])
            (await db.select(db.workEnrichment).get())
                .map((w) => w.changedAt)
                .reduce((a, b) => a > b ? a : b),
        ];
        // One more pass settles the echo of rows each side just received;
        // after that, syncing again must not write anything.
        expect(await phoneSvc.syncWithPeerForTest(peer, 'tok'), isTrue);
        final before = await stamps();
        expect(await phoneSvc.syncWithPeerForTest(peer, 'tok'), isTrue);
        expect(await stamps(), before);
      },
    );
  });
}
