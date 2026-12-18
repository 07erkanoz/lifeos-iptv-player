import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lifeostv/config/theme.dart';
import 'package:lifeostv/core/platform_helper.dart';
import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/data/repositories/ai_list_repository.dart';
import 'package:lifeostv/data/repositories/work_knowledge_repository.dart';
import 'package:lifeostv/data/services/ai_list_builder.dart';
import 'package:lifeostv/data/services/ai_operation.dart';
import 'package:lifeostv/data/services/gemini_service.dart';
import 'package:lifeostv/l10n/generated/app_localizations.dart';
import 'package:lifeostv/presentation/state/content_language_provider.dart';
import 'package:lifeostv/presentation/widgets/content/content_list.dart';

final aiListsProvider = StreamProvider.autoDispose<List<AiList>>(
  (ref) => ref.watch(aiListRepositoryProvider).watchLists(),
);

final pinnedAiListsProvider = StreamProvider.autoDispose<List<AiList>>(
  (ref) => ref.watch(aiListRepositoryProvider).watchLists(pinnedOnly: true),
);

/// A list's works as this account's catalogue items, in list order.
final aiListPicksProvider = FutureProvider.autoDispose
    .family<List<WorkPick>, String>((ref, listId) async {
      ref.watch(aiListsProvider); // refresh when lists change (sync, edit)
      final items = await ref.watch(aiListRepositoryProvider).itemsOf(listId);
      return picksOfList(
        ref.watch(workKnowledgeRepositoryProvider),
        items,
        languages: ref.watch(contentLanguagesProvider),
      );
    });

/// Home-screen rails of the pinned smart lists (also on TV: lists made on
/// another device arrive through sync).
class AiListRails extends ConsumerWidget {
  const AiListRails({super.key, required this.onTap, this.onLeftEdge});
  final void Function(Channel) onTap;
  final VoidCallback? onLeftEdge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lists = ref.watch(pinnedAiListsProvider).value ?? const [];
    if (lists.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        for (final l in lists)
          _AiListRail(list: l, onTap: onTap, onLeftEdge: onLeftEdge),
      ],
    );
  }
}

class _AiListRail extends ConsumerWidget {
  const _AiListRail({required this.list, required this.onTap, this.onLeftEdge});
  final AiList list;
  final void Function(Channel) onTap;
  final VoidCallback? onLeftEdge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picks = ref.watch(aiListPicksProvider(list.id)).value;
    if (picks == null || picks.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    return ContentList(
      title: list.title,
      icon: Icons.auto_awesome,
      channels: [for (final p in picks) p.channel],
      onChannelTap: onTap,
      onChannelFocus: (_) {},
      onCarouselLeftEdge: onLeftEdge,
      trailing: PlatformHelper.isTV
          ? null
          : PopupMenuButton<String>(
              icon: const Icon(Icons.more_horiz, size: 18),
              tooltip: l10n.aiListsMenu,
              onSelected: (v) {
                final repo = ref.read(aiListRepositoryProvider);
                if (v == 'hide') repo.setPinned(list.id, false);
                if (v == 'delete') repo.delete(list.id);
              },
              itemBuilder: (_) => [
                PopupMenuItem(value: 'hide', child: Text(l10n.aiListsHide)),
                PopupMenuItem(value: 'delete', child: Text(l10n.aiListsDelete)),
              ],
            ),
    );
  }
}

/// "Smart list" entry on the home screen, shown when a model is set up.
class AiListCreateButton extends ConsumerWidget {
  const AiListCreateButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (PlatformHelper.isTV || ref.watch(geminiServiceProvider) == null) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.sizeOf(context).width > 600 ? 24 : 12,
        vertical: 6,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: OutlinedButton.icon(
          onPressed: () => showAiListCreator(context),
          icon: const Icon(Icons.auto_awesome, size: 16),
          label: Text(l10n.aiListsCreate),
        ),
      ),
    );
  }
}

Future<void> showAiListCreator(BuildContext context) => showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => const _AiListCreator(),
);

class _AiListCreator extends ConsumerStatefulWidget {
  const _AiListCreator();
  @override
  ConsumerState<_AiListCreator> createState() => _AiListCreatorState();
}

class _AiListCreatorState extends ConsumerState<_AiListCreator> {
  final _text = TextEditingController();
  AiOperation? _op;
  String? _error;

  @override
  void dispose() {
    _op?.cancel();
    _text.dispose();
    super.dispose();
  }

  Future<void> _build() async {
    final request = _text.text.trim();
    if (request.length < 3 || _op != null) return;
    final op = AiOperation();
    setState(() {
      _op = op;
      _error = null;
    });
    final r = await ref
        .read(aiListBuilderProvider)
        .build(request, operation: op);
    // Stopped meanwhile (and maybe a new request started): this answer is
    // no longer the sheet's business.
    if (!mounted || _op != op || op.cancelled) return;
    final l10n = AppLocalizations.of(context)!;
    if (r.id != null) {
      Navigator.of(context).pop();
      ScaffoldMessenger.maybeOf(
        context,
      )?.showSnackBar(SnackBar(content: Text(l10n.aiListsCreated)));
      return;
    }
    setState(() {
      _op = null;
      _error = switch (r.error) {
        'no_candidates' => l10n.aiListsNoCandidates,
        'no_model' => l10n.worksNeedsModel,
        'cancelled' => null,
        _ => l10n.aiListsFailed(r.error ?? ''),
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final busy = _op != null;
    final presets = [
      l10n.aiListsPresetFamily,
      l10n.aiListsPresetNoScare,
      l10n.aiListsPresetSaga,
      l10n.aiListsPreset90s,
      l10n.aiListsPresetMindBending,
    ];
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.aiListsCreate,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.aiListsCreateHint,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary(context),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _text,
            enabled: !busy,
            autofocus: true,
            minLines: 1,
            maxLines: 3,
            maxLength: 300,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _build(),
            decoration: InputDecoration(
              hintText: l10n.aiListsPresetMindBending,
              border: const OutlineInputBorder(),
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final p in presets)
                ActionChip(
                  label: Text(p),
                  onPressed: busy ? null : () => _text.text = p,
                ),
            ],
          ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            Text(_error!, style: const TextStyle(color: Colors.redAccent)),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              if (busy)
                Expanded(
                  child: Text(
                    l10n.aiListsBuilding,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary(context),
                    ),
                  ),
                )
              else
                const Spacer(),
              if (busy)
                TextButton(
                  onPressed: () {
                    _op?.cancel();
                    setState(() => _op = null);
                  },
                  child: Text(l10n.worksStop),
                ),
              const SizedBox(width: 8),
              FilledButton.icon(
                onPressed: busy ? null : _build,
                icon: busy
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.auto_awesome, size: 18),
                label: Text(l10n.aiListsBuild),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Settings: every smart list, with show-on-home and delete.
class AiListsSection extends ConsumerWidget {
  const AiListsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lists = ref.watch(aiListsProvider).value ?? const [];
    final canCreate =
        !PlatformHelper.isTV && ref.watch(geminiServiceProvider) != null;
    if (lists.isEmpty && !canCreate) return const SizedBox.shrink();
    final repo = ref.read(aiListRepositoryProvider);
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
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
                Icons.auto_awesome,
                color: AppColors.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.aiListsTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.textDark : AppColors.textLight,
                  ),
                ),
              ),
              if (canCreate)
                TextButton.icon(
                  onPressed: () => showAiListCreator(context),
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(l10n.aiListsNew),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.aiListsDescription,
            style: TextStyle(
              fontSize: 12,
              height: 1.4,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          for (final l in lists)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.title),
              subtitle: Text(
                l.prompt,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              value: l.pinned,
              onChanged: (v) => repo.setPinned(l.id, v),
              secondary: IconButton(
                tooltip: l10n.aiListsDelete,
                icon: const Icon(Icons.delete_outline),
                onPressed: () => repo.delete(l.id),
              ),
            ),
        ],
      ),
    );
  }
}
