/// Picks the right YouTube trailer for an IPTV catalogue item.
///
/// Provider names are noisy: "Star Wars: Geschichten der Jedi [DE] (2022)",
/// "İlk Gün - Training day (2001)", "Bollywood.Altyazili.Lagaan…",
/// "TR: Dune 4K". Searching YouTube with that raw string and taking the
/// first hit opened unrelated films. These helpers clean the name, build a
/// query, and score search results so only one that names the title (and
/// is plausibly a trailer) is accepted.
library;

/// Tags that are never real title words.
const _qualityTokens = {
  '4k', 'hevc', 'h265', 'x265', '1080p', '720p', '2160p', 'multisub',
  'altyazili', 'altyazılı', 'dublaj', 'turkce', 'türkçe', 'vostfr', 'webrip',
  'webdl', 'bluray', 'brrip', 'dvdrip',
};

/// Tags that are also ordinary words ("New York", "It Follows", "Sub
/// Rosa"): dropped only when written as a tag, in capitals ("NEW", "IT").
const _capsOnlyTokens = {
  'uhd', 'fhd', 'hd', 'sd', 'hdr', 'multi', 'dual', 'tr', 'en', 'de', 'fr',
  'es', 'it', 'nl', 'ar', 'ru', 'pl', 'vf', 'sub', 'subbed', 'dubbed', 'web',
  'imax', 'yeni', 'new',
};

bool _isTagWord(String w) {
  final key = _fold(w).replaceAll(RegExp(r'[^a-z0-9]'), '');
  if (_qualityTokens.contains(key)) return true;
  return _capsOnlyTokens.contains(key) && w == w.toUpperCase();
}

/// Removes year, language/quality tags, provider prefixes and dot
/// separators. Keeps both halves of bilingual "Türkçe - Original" names.
String cleanTrailerTitle(String raw) {
  var s = raw;
  // Provider prefixes: "TR: ", "TR | ", "|DE| ", "[4K] ".
  s = s.replaceAll(RegExp(r'^\s*\|?[A-Za-z]{2,4}\|?\s*[:|]\s*'), '');
  s = s.replaceAll(RegExp(r'\[[^\]]*\]'), ' ');
  s = s.replaceAll(RegExp(r'\((19|20)\d{2}\)'), ' ');
  s = s.replaceAll(RegExp(r'\b(19|20)\d{2}\s*$'), ' ');
  s = s.replaceAll(RegExp(r'\b[Ss]\d{1,2}\s*[Ee]\d{1,3}\b'), ' ');
  // "Bollywood.Altyazili.Lagaan" — dots as word separators (not "Mr. X").
  if (RegExp(r'\w\.\w+\.\w').hasMatch(s)) s = s.replaceAll('.', ' ');
  s = s.replaceAll('_', ' ');
  final words = s
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .where((w) => !_isTagWord(w))
      .toList();
  s = words.join(' ');
  s = s.replaceAll(RegExp(r'^[\s\-:|]+|[\s\-:|]+$'), '');
  return s.trim().isEmpty ? raw.trim() : s.trim();
}

/// The title and, for bilingual "Local - Original" names, each half.
List<String> trailerTitleVariants(String raw) {
  final clean = cleanTrailerTitle(raw);
  final parts = clean
      .split(RegExp(r'\s+[-–|/]\s+'))
      .map((p) => p.trim())
      .where((p) => p.length >= 2)
      .toList();
  return {clean, if (parts.length > 1) ...parts}.toList();
}

/// YouTube query for a catalogue item. Bilingual names search with the
/// original (last) half — that is the one official trailers carry.
String trailerSearchQuery(String raw, {String? year, String? type}) {
  final variants = trailerTitleVariants(raw);
  final title = variants.length > 1 ? variants.last : variants.first;
  final y = _year(year) ?? _year(raw);
  final kind = type == 'series' ? 'series official trailer' : 'official trailer';
  return [title, ?y, kind].join(' ');
}

String? _year(String? s) {
  if (s == null) return null;
  final m = RegExp(r'\b(19|20)\d{2}\b').firstMatch(s);
  return m?.group(0);
}

/// Lowercase, Turkish/Latin diacritics folded, punctuation dropped.
String _fold(String s) {
  const map = {
    'ç': 'c', 'ğ': 'g', 'ı': 'i', 'İ': 'i', 'ö': 'o', 'ş': 's', 'ü': 'u',
    'â': 'a', 'î': 'i', 'û': 'u', 'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
    'á': 'a', 'à': 'a', 'ä': 'a', 'ã': 'a', 'å': 'a', 'í': 'i', 'ì': 'i',
    'ï': 'i', 'ó': 'o', 'ò': 'o', 'ô': 'o', 'õ': 'o', 'ú': 'u', 'ù': 'u',
    'ñ': 'n', 'ß': 'ss', 'ø': 'o', 'æ': 'ae', 'œ': 'oe',
  };
  final b = StringBuffer();
  for (final ch in s.toLowerCase().split('')) {
    b.write(map[ch] ?? ch);
  }
  return b.toString();
}

String _norm(String s) => _fold(s)
    .replaceAll('&', ' and ')
    .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
    .trim();

const _badWords = [
  'reaction', 'review', 'explained', 'ending', 'recap', 'full movie',
  'tam film', 'fan made', 'fanmade', 'parody', 'concept', 'breakdown',
  'easter egg', 'behind the scenes', 'interview', 'soundtrack', 'ost',
  'scene', 'clip', 'analysis', 'theory', 'tepki', 'inceleme', 'ai trailer',
];

/// Score of a YouTube result for this item; null = reject. A result must
/// contain one of the title variants (all its words, in order) to count.
double? scoreTrailerResult({
  required String resultTitle,
  required Duration? duration,
  required List<String> variants,
  String? year,
  String? type,
}) {
  final t = ' ${_norm(resultTitle)} ';
  double? best;
  for (final v in variants) {
    final n = _norm(v);
    if (n.isEmpty) continue;
    if (t.contains(' $n ')) {
      // Whole title matched; longer titles are stronger evidence.
      final s = 10.0 + n.length / 10;
      if (best == null || s > best) best = s;
    } else {
      final words = n.split(' ').where((w) => w.length > 1).toList();
      if (words.length >= 2 && words.every((w) => t.contains(' $w '))) {
        final s = 6.0 + n.length / 20;
        if (best == null || s > best) best = s;
      }
    }
  }
  if (best == null) return null;
  var score = best;
  if (RegExp(r'\b(trailer|fragman|teaser|tráiler|bande annonce|fragmani)\b')
      .hasMatch(t)) {
    score += 4;
  }
  if (t.contains(' official ') || t.contains(' resmi ')) score += 1.5;
  for (final w in _badWords) {
    if (t.contains(' $w ')) score -= 6;
  }
  final y = _year(year);
  final years = RegExp(r'\b(19|20)\d{2}\b').allMatches(t).map((m) => m.group(0));
  if (y != null && years.isNotEmpty) {
    // Same title, other year = remake or another film of that name.
    score += years.contains(y) ? 2 : -4;
  }
  if (type == 'series' &&
      RegExp(r'\b(series|season|sezon|dizi|miniseries|netflix|hbo)\b')
          .hasMatch(t)) {
    score += 1.5;
  }
  if (duration != null) {
    final s = duration.inSeconds;
    if (s > 0 && s <= 330) {
      score += 2;
    } else if (s > 900) {
      score -= 6; // full episodes, films, long analyses
    }
  }
  return score;
}

/// Minimum score to accept a result (title match + trailer word).
const double trailerAcceptScore = 14;
