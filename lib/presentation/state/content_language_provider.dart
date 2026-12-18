import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lifeostv/data/repositories/content_repository.dart';
import 'package:lifeostv/presentation/state/locale_provider.dart';
import 'package:lifeostv/presentation/state/settings_provider.dart';
import 'package:lifeostv/utils/content_language.dart';

/// Language codes kept in "All" lists and home rails: the user's choice,
/// or the app language when they haven't chosen.
final contentLanguagesProvider = Provider<Set<String>>((ref) {
  final chosen = ref.watch(settingsProvider.select((s) => s.contentLanguages));
  if (chosen != null) return chosen.toSet();
  return defaultContentLanguages(
    ref.watch(resolvedLocaleProvider).languageCode,
  );
});

/// Language tags that occur in this account's movie/series catalogue,
/// most common first — what the settings picker offers.
final catalogLanguagesProvider = FutureProvider<List<String>>((ref) {
  return ref.watch(contentRepositoryProvider).contentLanguagesInCatalogue();
});
