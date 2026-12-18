import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lifeostv/config/theme.dart';
import 'package:lifeostv/l10n/generated/app_localizations.dart';
import 'package:lifeostv/presentation/state/content_language_provider.dart';
import 'package:lifeostv/presentation/state/settings_provider.dart';
import 'package:lifeostv/utils/content_language.dart';

/// Which tagged languages ("[DE]", "[FR]", "[TR SUB]"…) appear in the
/// "All movies/series" lists and home rails. Untagged titles always do;
/// picking a category still shows everything in it.
class ContentLanguagesTile extends ConsumerWidget {
  const ContentLanguagesTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final kept = ref.watch(contentLanguagesProvider);
    final found = ref.watch(catalogLanguagesProvider).value ?? const [];
    // Offer what the catalogue has plus whatever is already kept.
    final codes = {...found, ...kept}.toList();

    void toggle(String code, bool on) {
      final next = {...kept};
      on ? next.add(code) : next.remove(code);
      final settings = ref.read(settingsProvider);
      ref
          .read(settingsProvider.notifier)
          .updateSettings(settings.copyWith(contentLanguages: next.toList()));
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.translate, color: AppColors.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  l10n.contentLanguagesTitle,
                  style: TextStyle(
                    color: isDark ? AppColors.textDark : AppColors.textLight,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.contentLanguagesDesc,
            style: const TextStyle(
              color: AppColors.textSecondaryDark,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final code in codes)
                FilterChip(
                  label: Text(
                    '${contentLanguageNames[code] ?? code} (${code.toUpperCase()})',
                  ),
                  selected: kept.contains(code),
                  onSelected: (on) => toggle(code, on),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
