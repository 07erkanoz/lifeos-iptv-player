import 'package:flutter_test/flutter_test.dart';

import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/utils/content_language.dart';
import 'package:lifeostv/utils/genre_catalog.dart';
import 'package:lifeostv/utils/genre_filter.dart';

Channel _ch({
  required int id,
  required String name,
  String? genre,
  String category = 'cat',
}) {
  return Channel(
    accountId: 0,
    streamId: id,
    name: name,
    type: 'movie',
    categoryId: category,
    streamIcon: null,
    rating: null,
    year: null,
    added: null,
    backdropPath: null,
    youtubeTrailer: null,
    genre: genre,
    plot: null,
    director: null,
    cast: null,
    streamUrl: null,
    epgChannelId: null,
  );
}

void main() {
  group('genreIdsIn', () {
    test('maps provider genres in any language to one id', () {
      for (final g in ['Dram', 'Drama', 'Drame']) {
        expect(genreIdsIn(g), {'drama'}, reason: g);
      }
      expect(genreIdsIn('Komödie, Liebesfilm'), {'comedy', 'romance'});
      expect(genreIdsIn('Science-Fiction, Mystère, Thriller'),
          {'scifi', 'mystery', 'thriller'});
    });

    test('reads category names', () {
      expect(genreIdsIn('AKSiYON & MACERA & GiZEM'),
          {'action', 'adventure', 'mystery'});
      expect(genreIdsIn('KORKU & PSİKOLOJİK'), {'horror', 'thriller'});
      expect(genreIdsIn('HORROR [DE]'), {'horror'});
      expect(genreIdsIn('BiLiM KURGU & FANTASTiK'), {'scifi', 'fantasy'});
      expect(genreIdsIn('KRIEGSFILM [DE]'), {'war'});
      expect(genreIdsIn('4K BLURAY'), isEmpty);
      expect(genreIdsIn('IMDb Top 250'), isEmpty);
    });

    test('short keys need a whole word', () {
      expect(genreIdsIn('Warner Classics'), isEmpty);
      expect(genreIdsIn('Star Wars'), isEmpty);
    });
  });

  group('filterByGenre', () {
    final names = {'horror': 'KORKU & PSiKOLOJiK', '4k': '4K'};
    final movies = [
      _ch(id: 1, name: 'A', category: 'horror'),
      _ch(id: 2, name: 'B', category: '4k', genre: 'Horreur, Thriller'),
      _ch(id: 3, name: 'C', category: '4k', genre: 'Komedi'),
      _ch(id: 4, name: 'D', category: '4k'),
    ];

    test('null is All and returns a fresh list', () {
      final out = filterByGenre(movies, null);
      expect(out, hasLength(4));
      expect(identical(out, movies), isFalse);
    });

    test('category name or own genre field counts', () {
      expect(
        filterByGenre(movies, 'horror', categoryNames: names)
            .map((c) => c.streamId),
        [1, 2],
      );
      expect(
        filterByGenre(movies, 'comedy', categoryNames: names)
            .map((c) => c.streamId),
        [3],
      );
    });

    test('availableGenreIds follows catalogue order', () {
      expect(
        availableGenreIds(categoryNames: names.values, channels: movies),
        ['comedy', 'horror', 'thriller'],
      );
    });
  });

  group('content language', () {
    test('reads tags from title or category', () {
      expect(contentLanguageOf('Twisted [FR] (2026)'), 'fr');
      expect(contentLanguageOf('Ray Gunn [TR SUB] (2026)'), 'tr');
      expect(contentLanguageOf('Tatort', 'KRIMI [DE]'), 'de');
      expect(contentLanguageOf('DE: Tatort'), 'de');
      expect(contentLanguageOf('Dune (2021)', 'AKSiYON'), isNull);
      expect(contentLanguageOf('Film [AI Enhanced] 3840'), isNull);
    });

    test('untagged always allowed, tagged only when kept', () {
      expect(contentLanguageAllowed('Dune (2021)', null, {'tr'}), isTrue);
      expect(contentLanguageAllowed('Twisted [FR] (2026)', null, {'tr'}),
          isFalse);
      expect(contentLanguageAllowed('Twisted [FR] (2026)', null, {'tr', 'fr'}),
          isTrue);
      expect(contentLanguageAllowed('X [TR SUB] (2026)', null, {'tr'}), isTrue);
    });
  });
}
