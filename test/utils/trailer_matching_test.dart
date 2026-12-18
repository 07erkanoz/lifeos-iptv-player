import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lifeostv/data/services/youtube_trailer_service.dart';
import 'package:lifeostv/utils/trailer_matching.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

void main() {
  test('cleans provider noise', () {
    expect(cleanTrailerTitle('Star Wars: Geschichten der Jedi [DE] (2022)'),
        'Star Wars: Geschichten der Jedi');
    expect(cleanTrailerTitle('TR: Dune 4K (2021)'), 'Dune');
    expect(cleanTrailerTitle('Bollywood.Altyazili.Lagaan.Evvel.Zaman'),
        'Bollywood Lagaan Evvel Zaman');
    expect(cleanTrailerTitle('Mr. Robot (2015)'), 'Mr. Robot');
  });

  test('bilingual names search with the original half', () {
    expect(trailerTitleVariants('İlk Gün - Training day (2001)'),
        ['İlk Gün - Training day', 'İlk Gün', 'Training day']);
    expect(trailerSearchQuery('İlk Gün - Training day (2001)', year: '2001'),
        'Training day 2001 official trailer');
    expect(trailerSearchQuery('Riverdale (2017)', type: 'series'),
        'Riverdale 2017 series official trailer');
  });

  test('scores: title + trailer accepted, unrelated or review rejected', () {
    final v = trailerTitleVariants('Dune (2021)');
    final good = scoreTrailerResult(
        resultTitle: 'DUNE - Official Main Trailer (2021)',
        duration: const Duration(minutes: 3), variants: v, year: '2021')!;
    expect(good, greaterThanOrEqualTo(trailerAcceptScore));
    expect(scoreTrailerResult(
        resultTitle: 'Interstellar Official Trailer',
        duration: const Duration(minutes: 2), variants: v), isNull);
    final review = scoreTrailerResult(
        resultTitle: 'Dune Review - Spoiler Free',
        duration: const Duration(minutes: 12), variants: v)!;
    expect(review, lessThan(trailerAcceptScore));
    final oldDune = scoreTrailerResult(
        resultTitle: 'Dune (1984) Trailer',
        duration: const Duration(minutes: 2), variants: v, year: '2021')!;
    expect(oldDune, lessThan(good));
  });

  // LIFEOS_TRAILER_IT=1: real YouTube searches for real catalogue names.
  if (Platform.environment['LIFEOS_TRAILER_IT'] == '1') {
    const samples = [
      ('Drops of God (2023)', '2023', 'series'),
      ('Terminatör (1984)', '1984', 'movie'),
      ('Star Wars: Geschichten der Jedi [DE] (2022)', '2022', 'series'),
      ('İlk Gün - Training day (2001)', '2001', 'movie'),
      ('Dogs of Berlin (2018)', '2018', 'series'),
      ('Licorice Pizza [DE] (2021)', '2021', 'movie'),
      ('Ne Yaptığını Biliyorum - HIS & HERS (2026)', '2026', 'series'),
      ('Der Herr der Ringe - Die zwei Türme - The Lord of The Rings: The Two Towers [DE] (2002)', '2002', 'movie'),
      ('Riverdale (2017)', '2017', 'series'),
      ('Mavi Korku 3 (2020)', '2020', 'movie'),
      ('Acı Kahve (2024)', '2024', 'movie'),
      ('Echo (2024)', '2024', 'series'),
    ];
    final yt = YoutubeExplode();
    for (final (name, year, type) in samples) {
      test('live: $name', () async {
        final id = await YouTubeTrailerService.instance
            .resolveVideoId(title: name, year: year, type: type);
        final title = id == null ? '—' : (await yt.videos.get(id)).title;
        // ignore: avoid_print
        print('$name  →  $title');
      }, timeout: const Timeout(Duration(seconds: 60)));
    }
  }
}
