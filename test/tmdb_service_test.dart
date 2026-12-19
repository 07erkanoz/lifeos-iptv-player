import 'package:flutter_test/flutter_test.dart';
import 'package:lifeostv/data/services/tmdb_service.dart';

void main() {
  test('match needs the same title; year raises confidence', () {
    final results = [
      {'id': 1, 'title': 'Inception 2', 'original_title': 'x', 'release_date': '2010-01-01'},
      {'id': 2, 'title': 'Başlangıç', 'original_title': 'Inception', 'release_date': '2010-07-15'},
    ];
    expect(pickMatch('Inception', 2010, results, tv: false), (id: 2, confidence: 0.95));
    expect(pickMatch('Inception', null, results, tv: false)?.id, 2);
    expect(pickMatch('Inception', 1990, results, tv: false), isNull);
    expect(pickMatch('Something else', 2010, results, tv: false), isNull);
  });

  test('age ratings: TR first, then US', () {
    expect(ageFromMovie({'results': [
      {'iso_3166_1': 'US', 'release_dates': [{'certification': 'PG-13'}]},
      {'iso_3166_1': 'TR', 'release_dates': [{'certification': '18+'}]},
    ]}), '18+');
    expect(ageFromMovie({'results': [
      {'iso_3166_1': 'US', 'release_dates': [{'certification': ''}, {'certification': 'R'}]},
    ]}), '16+');
    expect(ageFromTv({'results': [{'iso_3166_1': 'US', 'rating': 'TV-14'}]}), '13+');
    expect(ageFromMovie(null), isNull);
  });

  test('tv genres split into the app genres', () {
    expect(tmdbGenres[10765], ['scifi', 'fantasy']);
    expect(tmdbLanguage('tr'), 'tr-TR');
    expect(tmdbLanguage('ku'), 'en-US');
  });

  test('light cleaning keeps "Dune:"', () {
    expect(lightTitle('Dune: Part Two'), 'Dune: Part Two');
    expect(lightTitle('TR: Başlangıç (2010) 4K'), 'Başlangıç');
    expect(lightTitle('[DE] Matrix 1080p'), 'Matrix');
  });

  test('Turkish capital İ stays one word', () {
    final r = [
      {'id': 7, 'title': 'İSTANBUL KIRMIZISI', 'original_title': 'x', 'release_date': '2017-01-01'},
    ];
    expect(pickMatch('İstanbul Kırmızısı', 2017, r, tv: false)?.confidence, 0.95);
  });
}
