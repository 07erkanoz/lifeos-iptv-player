import 'package:lifeostv/utils/search_normalizer.dart';

/// One genre the movie/series filters offer, whatever language the
/// provider wrote it in.
///
/// IPTV catalogues rarely fill a title's own genre field (on the test
/// account 56 of 28,896 films had one, in four languages: "Dram",
/// "Drame", "Drama", "Komödie"), but their categories are usually
/// genres: "AKSiYON & MACERA & GiZEM", "KORKU & PSiKOLOJiK", "HORROR
/// [DE]". A title's genres are therefore read from its category name,
/// its own genre field and the AI enrichment, all mapped onto this list.
class CanonicalGenre {
  const CanonicalGenre(this.id, this.tr, this.en, this.keys);
  final String id;
  final String tr;
  final String en;

  /// Folded (lowercase ASCII) words. Keys up to 4 letters must match a
  /// whole word ("war", "dram"); longer ones a word start ("romant" →
  /// "romantik", "liebes" → "liebesfilm").
  final List<String> keys;

  String label(String languageCode) => languageCode == 'tr' ? tr : en;
}

const canonicalGenres = <CanonicalGenre>[
  CanonicalGenre('action', 'Aksiyon', 'Action',
      ['aksiyon', 'action', 'accion', 'azione', 'actie']),
  CanonicalGenre('adventure', 'Macera', 'Adventure',
      ['macera', 'adventure', 'abenteuer', 'aventure', 'aventura', 'avventura']),
  CanonicalGenre('animation', 'Animasyon', 'Animation',
      ['animasyon', 'animation', 'anime', 'animacion', 'animazione', 'cartoon', 'cizgi film', 'zeichentrick']),
  CanonicalGenre('biography', 'Biyografi', 'Biography',
      ['biyografi', 'biography', 'biografie', 'biographie', 'biografia', 'biopic']),
  CanonicalGenre('comedy', 'Komedi', 'Comedy',
      ['komedi', 'comedy', 'komodie', 'comedie', 'comedia', 'commedia', 'stand up', 'standup']),
  CanonicalGenre('crime', 'Suç / Polisiye', 'Crime',
      ['suc', 'crime', 'krimi', 'polisiye', 'policier', 'crimen', 'polar', 'gangster', 'mafia', 'heist']),
  CanonicalGenre('documentary', 'Belgesel', 'Documentary',
      ['belgesel', 'documentary', 'dokumentar', 'documentaire', 'documental', 'documentario', 'dokumentation', 'doku', 'docu']),
  CanonicalGenre('drama', 'Dram', 'Drama',
      ['dram', 'drama', 'drame', 'dramma']),
  CanonicalGenre('family', 'Aile / Çocuk', 'Family / Kids',
      ['aile', 'family', 'familie', 'famille', 'familia', 'cocuk', 'kids', 'kinder', 'enfant', 'children', 'infantil']),
  CanonicalGenre('fantasy', 'Fantastik', 'Fantasy',
      ['fantastik', 'fantasy', 'fantastique', 'fantasia', 'fantastico']),
  CanonicalGenre('history', 'Tarih', 'History',
      ['tarih', 'tarihi', 'history', 'historie', 'histoire', 'historia', 'historical', 'storico', 'historisch']),
  CanonicalGenre('horror', 'Korku', 'Horror',
      ['korku', 'horror', 'horreur', 'terror', 'terreur', 'orrore']),
  CanonicalGenre('music', 'Müzik', 'Music',
      ['muzik', 'muzikal', 'music', 'musical', 'musik', 'musique', 'musica']),
  CanonicalGenre('mystery', 'Gizem', 'Mystery',
      ['gizem', 'gizemli', 'mystery', 'mystere', 'misterio', 'mistero']),
  CanonicalGenre('romance', 'Romantik', 'Romance',
      ['romant', 'romance', 'romcom', 'liebes', 'ask', 'amour', 'romantico']),
  CanonicalGenre('scifi', 'Bilim Kurgu', 'Sci-Fi',
      ['bilim kurgu', 'bilimkurgu', 'sci fi', 'scifi', 'science fiction', 'ciencia ficcion', 'fantascienza']),
  CanonicalGenre('thriller', 'Gerilim', 'Thriller',
      ['gerilim', 'thriller', 'psikolojik', 'suspense', 'suspenso', 'spannung']),
  CanonicalGenre('war', 'Savaş', 'War',
      ['savas', 'war', 'krieg', 'kriegsfilm', 'guerre', 'guerra']),
  CanonicalGenre('western', 'Western', 'Western',
      ['western', 'kovboy', 'cowboy']),
  CanonicalGenre('sport', 'Spor', 'Sport',
      ['spor', 'sport', 'sports', 'deporte']),
];

final Map<String, CanonicalGenre> _byId = {
  for (final g in canonicalGenres) g.id: g,
};

CanonicalGenre? canonicalGenreById(String? id) => _byId[id];

String _foldText(String raw) =>
    ' ${SearchNormalizer.normalise(raw).replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim()} ';

bool _matches(String folded, String key) =>
    key.length <= 4 ? folded.contains(' $key ') : folded.contains(' $key');

/// Canonical genre ids found in [text] (a genre field or a category name).
Set<String> genreIdsIn(String? text) {
  if (text == null || text.trim().isEmpty) return const {};
  final folded = _foldText(text);
  return {
    for (final g in canonicalGenres)
      if (g.keys.any((k) => _matches(folded, k))) g.id,
  };
}

/// True when [text] names the genre [id].
bool textHasGenre(String? text, String id) {
  if (text == null || text.isEmpty) return false;
  final g = _byId[id];
  if (g == null) return false;
  final folded = _foldText(text);
  return g.keys.any((k) => _matches(folded, k));
}

/// SQLite scalar function `lifeos_has_genre(text, id)` registered on the
/// app database, so the "All" grid can filter the whole catalogue in SQL
/// (and keep paging) instead of filtering only the rows already loaded.
const sqlGenreFunction = 'lifeos_has_genre';
