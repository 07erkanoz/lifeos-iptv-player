/// One film or series, independent of the provider row that carries it.
///
/// A catalogue often holds the same work several times — "Your Mother…
/// [4K HDR] (2026)", "Your Mother… (2026)", "Training Day [DE] (2001)",
/// "İlk Gün - Training day (2001)" — and every provider (or account)
/// numbers its streams differently. AI knowledge is stored per work key,
/// so it is computed once, shared by all copies, and can travel between
/// accounts and devices.
library;

import 'package:lifeostv/utils/content_language.dart';
import 'package:lifeostv/utils/search_normalizer.dart';
import 'package:lifeostv/utils/trailer_matching.dart';

/// Display title of the work: tags, year and quality removed; for
/// bilingual "Local - Original" names the original (last) half.
String workTitleFor(String name) {
  final variants = trailerTitleVariants(name);
  return variants.length > 1 ? variants.last : variants.first;
}

/// The local-language half of a bilingual name, when there is one.
String? workLocalTitleFor(String name) {
  final variants = trailerTitleVariants(name);
  return variants.length > 2 ? variants[1] : null;
}

String? _yearOf(String? year, String name) {
  for (final s in [year, name]) {
    if (s == null) continue;
    final m = RegExp(r'\b(19|20)\d{2}\b').firstMatch(s);
    if (m != null) return m.group(0);
  }
  return null;
}

/// `movie|training day|2001`. Stable across providers and devices.
/// Null for live channels and names that clean down to nothing.
String? workKeyFor({required String name, required String type, String? year}) {
  if (type != 'movie' && type != 'series') return null;
  final title = SearchNormalizer.normalise(
    workTitleFor(name),
  ).replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ').trim();
  if (title.isEmpty) return null;
  final y = _yearOf(year, name);
  return '$type|$title|${y ?? ''}';
}

/// Language tag for the row ('' = untagged / main language).
String langTagFor(String name, String? categoryName) =>
    contentLanguageOf(name, categoryName) ?? '';
