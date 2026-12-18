import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/data/repositories/work_knowledge_repository.dart';
import 'package:lifeostv/l10n/generated/app_localizations.dart';
import 'package:lifeostv/presentation/state/content_language_provider.dart';

class WorkRailsData {
  const WorkRailsData({
    this.franchise = const [],
    this.franchiseName,
    this.position,
    this.similar = const [],
  });
  final List<WorkPick> franchise;
  final String? franchiseName;

  /// 1-based place of the current work in [franchise].
  final int? position;
  final List<WorkPick> similar;

  bool get isEmpty => franchise.isEmpty && similar.isEmpty;
}

/// Franchise and similar works for a detail page, from AI work knowledge
/// (local or synced from another device). No model call.
final workRailsProvider = FutureProvider.autoDispose
    .family<WorkRailsData, String>((ref, workKey) async {
      final repo = ref.watch(workKnowledgeRepositoryProvider);
      final languages = ref.watch(contentLanguagesProvider);
      final anchor = await repo.workOf(workKey);
      if (anchor == null ||
          (!anchor.userEdited && (anchor.confidence ?? 0) <= 0)) {
        return const WorkRailsData();
      }
      final franchise = await repo.franchiseOf(anchor, languages: languages);
      final inFranchise = {for (final p in franchise) p.work.workKey};
      final similar = await repo.similarTo(anchor, languages: languages);
      final pos = franchise.indexWhere((p) => p.work.workKey == workKey);
      return WorkRailsData(
        franchise: franchise,
        franchiseName: anchor.franchise,
        position: pos < 0 ? null : pos + 1,
        similar: [
          for (final p in similar)
            if (!inFranchise.contains(p.work.workKey)) p,
        ],
      );
    });

/// "Harry Potter serisi · 3 / 8" and "Benzer yapımlar" rails. Cards come
/// from the screen ([cardBuilder]) so they look and take TV focus like
/// its other rails.
class WorkRails extends ConsumerWidget {
  const WorkRails({
    super.key,
    required this.current,
    required this.cardBuilder,
    this.railHeight = 220,
  });

  final Channel current;
  final Widget Function(Channel channel) cardBuilder;
  final double railHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final key = current.workKey;
    if (key == null || key.isEmpty) return const SizedBox.shrink();
    final data = ref.watch(workRailsProvider(key)).value;
    if (data == null || data.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final franchise = [
      for (final p in data.franchise)
        // Any copy of the open work ([4K], [TR]…) is the work itself.
        if (p.work.workKey != key) p,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (franchise.isNotEmpty)
          _rail(
            context,
            data.position == null
                ? l10n.workFranchiseTitle(data.franchiseName ?? '')
                : l10n.workFranchisePosition(
                    data.franchiseName ?? '',
                    data.position!,
                    data.franchise.length,
                  ),
            l10n.workFranchiseSubtitle,
            [for (final p in franchise) p.channel],
          ),
        if (data.similar.length >= 2)
          _rail(context, l10n.workSimilarTitle, l10n.workSimilarSubtitle, [
            for (final p in data.similar) p.channel,
          ]),
      ],
    );
  }

  Widget _rail(
    BuildContext context,
    String title,
    String subtitle,
    List<Channel> items,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.white60, fontSize: 12),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: railHeight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (_, i) => cardBuilder(items[i]),
            ),
          ),
        ],
      ),
    );
  }
}
