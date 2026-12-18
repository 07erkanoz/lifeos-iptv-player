import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/utils/genre_catalog.dart';

/// Canonical genre ids (see genre_catalog.dart) offered by the picker:
/// those named by a category of this type or by a loaded title's genre
/// field, in catalogue order.
List<String> availableGenreIds({
  Iterable<String> categoryNames = const [],
  Iterable<Channel> channels = const [],
}) {
  final found = <String>{};
  for (final name in categoryNames) {
    found.addAll(genreIdsIn(name));
  }
  for (final ch in channels) {
    found.addAll(genreIdsIn(ch.genre));
  }
  return [
    for (final g in canonicalGenres)
      if (found.contains(g.id)) g.id,
  ];
}

/// Picker label for a canonical genre id.
String genreLabel(String id, String languageCode) =>
    canonicalGenreById(id)?.label(languageCode) ?? id;

/// Whether [ch] belongs to the canonical genre [genreId]: its category
/// name or its own (or AI-enriched) genre field names it.
bool channelHasGenre(
  Channel ch,
  String genreId, {
  Map<String, String> categoryNames = const {},
}) =>
    textHasGenre(categoryNames[ch.categoryId], genreId) ||
    textHasGenre(ch.genre, genreId);

/// Keep only channels of [genreId]. `null`/empty is "All" (a fresh copy).
/// [categoryNames] maps category id → name; without it only the titles'
/// own genre fields count, which most IPTV providers leave empty.
List<Channel> filterByGenre(
  List<Channel> channels,
  String? genreId, {
  Map<String, String> categoryNames = const {},
}) {
  if (genreId == null || genreId.isEmpty) {
    return List<Channel>.from(channels);
  }
  return channels
      .where((ch) => channelHasGenre(ch, genreId, categoryNames: categoryNames))
      .toList();
}

/// Per-screen "currently selected genre" (a canonical id). `null` = All.
/// Two separate notifiers so picking a genre on movies doesn't reset
/// the series filter (and vice versa).
class _GenreFilterNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  // ignore: use_setters_to_change_properties
  void set(String? genre) => state = genre;
}

final movieGenreFilterProvider =
    NotifierProvider<_GenreFilterNotifier, String?>(_GenreFilterNotifier.new);

final seriesGenreFilterProvider =
    NotifierProvider<_GenreFilterNotifier, String?>(_GenreFilterNotifier.new);
