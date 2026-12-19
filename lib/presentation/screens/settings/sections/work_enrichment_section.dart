import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lifeostv/config/theme.dart';
import 'package:lifeostv/data/services/ai_cli_backend.dart';
import 'package:lifeostv/data/services/gemini_service.dart';
import 'package:lifeostv/data/services/tmdb_service.dart';
import 'package:lifeostv/data/services/work_enrichment_runner.dart';
import 'package:lifeostv/l10n/generated/app_localizations.dart';
import 'package:lifeostv/presentation/state/settings_provider.dart';

/// "Catalogue knowledge": a user-started job that asks the selected model
/// what every film/series is (genres, mood, franchise, warnings, summary).
class WorkEnrichmentSection extends ConsumerStatefulWidget {
  const WorkEnrichmentSection({super.key});

  @override
  ConsumerState<WorkEnrichmentSection> createState() =>
      _WorkEnrichmentSectionState();
}

class _WorkEnrichmentSectionState extends ConsumerState<WorkEnrichmentSection> {
  @override
  void initState() {
    super.initState();
    // Counts change when a paired device syncs knowledge in.
    Future.microtask(
      () => ref.read(workEnrichmentProvider.notifier).refreshCounts(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;
    final gemini = ref.watch(geminiServiceProvider);
    final s = ref.watch(workEnrichmentProvider);
    final cli = AiCliProvider.fromId(
      ref.watch(settingsProvider.select((x) => x.aiCliProvider)),
    );
    final tmdb = ref.watch(tmdbServiceProvider);
    final ai = gemini == null
        ? null
        : gemini.usesCli
        ? cli.label
        : 'Gemini API';
    final source = tmdb != null
        ? (ai == null ? l10n.worksSourceTmdb : l10n.worksSourceTmdbAi(ai))
        : ai == null
        ? null
        : l10n.worksSource(ai);
    final progress = s.total == 0 ? 0.0 : s.done / s.total;
    final remaining = s.remaining;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.auto_awesome_motion,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.worksTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.textDark : AppColors.textLight,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.worksDescription,
            style: TextStyle(fontSize: 12, color: secondary, height: 1.4),
          ),
          const SizedBox(height: 12),
          if (s.total > 0) ...[
            LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
            const SizedBox(height: 6),
            Text(
              [
                if (s.running && s.stage == 'tmdb') l10n.worksStageTmdb,
                if (s.running && s.stage == 'ai' && tmdb != null)
                  l10n.worksStageAi,
                l10n.worksProgress(s.done.clamp(0, s.total), s.total),
                if (s.running && remaining != null)
                  l10n.worksRemaining(_fmt(l10n, remaining)),
                if (s.addedThisRun > 0) l10n.worksAdded(s.addedThisRun),
              ].join(' · '),
              style: TextStyle(fontSize: 12, color: secondary),
            ),
            const SizedBox(height: 12),
          ],
          if (s.error != null) ...[
            Text(
              s.error == 'no_key'
                  ? l10n.worksNeedsModel
                  : s.error == 'tmdb'
                  ? l10n.worksTmdbFailed
                  : l10n.worksFailed(s.error!),
              style: const TextStyle(fontSize: 12, color: Colors.redAccent),
            ),
            const SizedBox(height: 8),
          ],
          Row(
            children: [
              Expanded(
                child: Text(
                  source ?? l10n.worksNeedsModel,
                  style: TextStyle(fontSize: 12, color: secondary),
                ),
              ),
              const SizedBox(width: 12),
              if (s.running)
                FilledButton.tonalIcon(
                  onPressed: () =>
                      ref.read(workEnrichmentProvider.notifier).stop(),
                  icon: const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  label: Text(l10n.worksStop),
                )
              else
                FilledButton.icon(
                  onPressed: gemini == null && tmdb == null
                      ? null
                      : () => ref.read(workEnrichmentProvider.notifier).start(),
                  icon: const Icon(Icons.play_arrow, size: 18),
                  label: Text(l10n.worksStart),
                ),
            ],
          ),
        ],
      ),
    );
  }

  static String _fmt(AppLocalizations l10n, Duration d) => d.inHours > 0
      ? l10n.worksHoursMinutes(d.inHours, d.inMinutes % 60)
      : l10n.worksMinutes(d.inMinutes.clamp(1, 59));
}
