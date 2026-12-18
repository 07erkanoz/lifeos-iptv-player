/// Language tag of a catalogue item, read the way providers write it:
/// "Twisted [FR] (2026)", "Ray Gunn [TR SUB] (2026)", "ACTION [DE]",
/// "DE: Tatort", "|FR| Lupin". Untagged items are in the provider's main
/// language and are always shown; tagged ones only when the user keeps
/// that language (TiviMate-style "All movies" behaviour).
library;

/// ISO 639-1 codes we recognise in tags, with display names.
const contentLanguageNames = <String, String>{
  'tr': 'Türkçe',
  'en': 'English',
  'de': 'Deutsch',
  'fr': 'Français',
  'es': 'Español',
  'it': 'Italiano',
  'nl': 'Nederlands',
  'pt': 'Português',
  'pl': 'Polski',
  'ru': 'Русский',
  'ar': 'العربية',
  'ku': 'Kurdî',
  'fa': 'فارسی',
  'hi': 'हिन्दी',
  'sv': 'Svenska',
  'da': 'Dansk',
  'no': 'Norsk',
  'fi': 'Suomi',
  'el': 'Ελληνικά',
  'ro': 'Română',
  'bg': 'Български',
  'sq': 'Shqip',
  'hu': 'Magyar',
  'cs': 'Čeština',
  'ja': '日本語',
  'ko': '한국어',
  'zh': '中文',
};

const _aliases = <String, String>{
  'uk': 'en', 'us': 'en', 'eng': 'en', 'ger': 'de', 'deu': 'de',
  'fra': 'fr', 'fre': 'fr', 'esp': 'es', 'spa': 'es', 'ita': 'it',
  'tur': 'tr', 'ara': 'ar', 'rus': 'ru', 'pol': 'pl', 'por': 'pt',
  'br': 'pt', 'gr': 'el', 'al': 'sq', 'ind': 'hi', 'jp': 'ja',
  'kr': 'ko', 'cn': 'zh', 'se': 'sv', 'dk': 'da', 'nld': 'nl',
};

final _bracket = RegExp(r'\[([^\]]{2,12})\]');
final _prefix = RegExp(r'^\s*\|?([A-Za-z]{2,3})\|?\s*[:|]');

String? _code(String token) {
  // "[TR SUB]" / "[TR DUB]" / "[MULTI-SUB]": the first word names it.
  final word = token.trim().split(RegExp(r'[\s\-_/]+')).first.toLowerCase();
  if (contentLanguageNames.containsKey(word)) return word;
  return _aliases[word];
}

String? _tagIn(String? text) {
  if (text == null || text.isEmpty) return null;
  for (final m in _bracket.allMatches(text)) {
    final c = _code(m.group(1)!);
    if (c != null) return c;
  }
  final p = _prefix.firstMatch(text);
  if (p != null) return _code(p.group(1)!);
  return null;
}

/// The item's language code, or null when untagged (main language).
/// The title's own tag wins over its category's.
String? contentLanguageOf(String title, [String? categoryName]) =>
    _tagIn(title) ?? _tagIn(categoryName);

/// Whether an item is shown in "All" lists for the kept [languages].
bool contentLanguageAllowed(
  String title,
  String? categoryName,
  Set<String> languages,
) {
  final code = contentLanguageOf(title, categoryName);
  return code == null || languages.contains(code);
}

/// SQLite scalar `lifeos_content_lang(title, category_name)` → code or ''.
const sqlLanguageFunction = 'lifeos_content_lang';

/// Languages kept by default: the app's language. "[TR SUB]" items count
/// as Turkish, so a Turkish user keeps them.
Set<String> defaultContentLanguages(String appLanguageCode) => {appLanguageCode};
