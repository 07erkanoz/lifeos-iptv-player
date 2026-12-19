import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lifeostv/config/theme.dart';
import 'package:lifeostv/data/services/ai_atolye.dart';
import 'package:lifeostv/data/services/ai_cli_backend.dart';
import 'package:lifeostv/data/services/ai_cli_models.dart';
import 'package:lifeostv/data/services/ai_operation.dart';
import 'package:lifeostv/l10n/generated/app_localizations.dart';
import 'package:lifeostv/presentation/state/settings_provider.dart';

/// Desktop: pick a signed-in coding-agent CLI (Claude Code, Codex,
/// Antigravity) to answer the AI text features instead of Gemini.
/// Android: the same, with Claude Code or Codex run by Atölye on the phone
/// once the app is connected to it.
class AiCliSection extends ConsumerStatefulWidget {
  const AiCliSection({super.key});

  @override
  ConsumerState<AiCliSection> createState() => _AiCliSectionState();
}

class _AiCliSectionState extends ConsumerState<AiCliSection> {
  Map<AiCliProvider, bool>? _installed;

  // The selected CLI's models and effort levels, read from the CLI.
  AiCliCatalog? _catalog;
  AiCliProvider? _catalogFor;
  bool _loadingCatalog = false;
  int _catalogSeq = 0;
  bool _testing = false;
  String? _result;
  bool _resultOk = false;

  // Android (Atölye): whether it is installed, and connected to this app.
  bool? _atolyeInstalled;
  bool _atolyeLinked = false;
  bool _connecting = false;

  @override
  void initState() {
    super.initState();
    _detect();
  }

  Future<void> _detect() async {
    if (aiCliThroughAtolye) {
      final here = await AtolyeAi.installed();
      final linked = here && await AtolyeAi.link() != null;
      if (!mounted) return;
      setState(() {
        _atolyeInstalled = here;
        _atolyeLinked = linked;
      });
      // Atölye removed from the phone: drop the choice so AI features
      // don't keep offering a model that can't answer.
      if (!here &&
          ref.read(settingsProvider).aiCliProvider != AiCliProvider.none.id) {
        _select(AiCliProvider.none);
      }
      if (!linked) return;
      await AtolyeAi.available(refresh: true);
    }
    AiCliBackend.resetDetection();
    final found = await AiCliBackend.detectAll();
    if (!mounted) return;
    setState(() => _installed = found);
    await _loadCatalog(refresh: true);
  }

  /// Reads the selected CLI's models; a later call wins over a slower
  /// earlier one.
  Future<void> _loadCatalog({bool refresh = false}) async {
    final provider = AiCliProvider.fromId(
      ref.read(settingsProvider).aiCliProvider,
    );
    final seq = ++_catalogSeq;
    if (provider == AiCliProvider.none) {
      setState(() {
        _catalog = null;
        _catalogFor = null;
        _loadingCatalog = false;
      });
      return;
    }
    setState(() {
      _loadingCatalog = true;
      if (_catalogFor != provider) _catalog = null;
    });
    final catalog = await AiCliModels.load(provider, refresh: refresh);
    if (!mounted || seq != _catalogSeq) return;
    setState(() {
      _catalog = catalog;
      _catalogFor = provider;
      _loadingCatalog = false;
    });
  }

  Future<void> _connect() async {
    setState(() {
      _connecting = true;
      _result = null;
    });
    final error = await AtolyeAi.connect();
    if (!mounted) return;
    setState(() {
      _connecting = false;
      _resultOk = false;
      _result = error;
    });
    await _detect();
  }

  Future<void> _disconnect() async {
    await AtolyeAi.forget();
    if (ref.read(settingsProvider).aiCliProvider != AiCliProvider.none.id) {
      _select(AiCliProvider.none);
    }
    await _detect();
  }

  /// Switches CLI; its own saved model and effort come back with it.
  void _select(AiCliProvider provider) {
    final settings = ref.read(settingsProvider);
    ref
        .read(settingsProvider.notifier)
        .updateSettings(settings.copyWith(aiCliProvider: provider.id));
    setState(() => _result = null);
    _loadCatalog();
  }

  /// Saves [provider]'s model and effort (null = the CLI's default).
  void _choose(
    AiCliProvider provider,
    String? model,
    String? effort, {
    bool bulk = false,
  }) {
    final settings = ref.read(settingsProvider);
    ref
        .read(settingsProvider.notifier)
        .updateSettings(
          settings.withAiCliChoice(
            provider.id,
            model: model,
            effort: effort,
            bulk: bulk,
          ),
        );
    setState(() => _result = null);
  }

  Future<void> _test(AiCliProvider provider) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _testing = true;
      _result = null;
    });
    final watch = Stopwatch()..start();
    String? error;
    try {
      final settings = ref.read(settingsProvider);
      final text = await AiCliBackend(
        provider,
        model: settings.aiCliModel,
        effort: settings.aiCliEffort,
      ).generate('Reply with only the word: OK');
      if (!text.toUpperCase().contains('OK')) error = text;
    } on AiRequestException catch (e) {
      error = e.code;
    } catch (e) {
      error = '$e';
    }
    if (!mounted) return;
    setState(() {
      _testing = false;
      _resultOk = error == null;
      _result = error == null
          ? l10n.aiCliTestOk(
              (watch.elapsedMilliseconds / 1000).toStringAsFixed(1),
            )
          : l10n.aiCliTestFailed(error);
    });
  }

  Widget _modelPicker(
    AiCliProvider current,
    AppLocalizations l10n,
    Color secondary, {
    bool bulk = false,
  }) {
    final model = ref.watch(
      settingsProvider.select((s) => bulk ? s.aiCliBulkModel : s.aiCliModel),
    );
    final effort = ref.watch(
      settingsProvider.select((s) => bulk ? s.aiCliBulkEffort : s.aiCliEffort),
    );
    // Bulk jobs: "unset" is the CLI's fast default, not its own default.
    final fast = aiCliBulkDefault(current);
    final catalog = _catalogFor == current ? _catalog : null;
    final turkish = Localizations.localeOf(context).languageCode == 'tr';
    final small = TextStyle(fontSize: 12, color: secondary);

    if (catalog == null) {
      if (bulk) return const SizedBox.shrink();
      return Row(
        children: [
          const SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: 8),
          Text(l10n.aiCliModelsLoading, style: small),
        ],
      );
    }

    final info = catalog.find(model);
    final defaultInfo = catalog.defaultInfo;
    final fastInfo = bulk ? catalog.find(fast.model) : null;
    final defaultName = bulk && fast.model != null
        ? fastInfo?.label ?? fast.model
        : defaultInfo?.label ?? catalog.defaultModel;
    String defaultTitle(String? name) => bulk
        ? l10n.aiCliBulkFast(name ?? l10n.aiCliDefault)
        : name == null
        ? l10n.aiCliDefault
        : l10n.aiCliDefaultNamed(name);
    // Antigravity takes model and effort as one id: no effort without a
    // model.
    final effectiveModel = (model ?? '').isEmpty && bulk ? fast.model : model;
    final effortNeedsModel =
        current == AiCliProvider.antigravity && (effectiveModel ?? '').isEmpty;
    final efforts = effortNeedsModel
        ? const <String>[]
        : catalog.effortsFor(effectiveModel);
    final defaultEffort = bulk && fast.effort != null
        ? fast.effort
        : (model ?? '').isEmpty
        ? catalog.defaultEffort ?? defaultInfo?.defaultEffort
        : info?.defaultEffort ?? catalog.defaultEffort;

    DropdownMenuItem<String> item(String value, String title, String? sub) =>
        DropdownMenuItem(
          value: value,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, overflow: TextOverflow.ellipsis),
              if (sub != null && sub.isNotEmpty)
                Text(
                  sub,
                  style: small.copyWith(fontSize: 11),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                key: ValueKey('model-${current.id}-$bulk'),
                // The listed id: a saved 'Sonnet' matches 'sonnet'.
                initialValue: info?.id ?? model ?? '',
                isExpanded: true,
                itemHeight: null,
                decoration: InputDecoration(
                  labelText: l10n.aiCliModel,
                  isDense: true,
                  border: const OutlineInputBorder(),
                ),
                selectedItemBuilder: (_) => [
                  Text(
                    defaultTitle(defaultName),
                    overflow: TextOverflow.ellipsis,
                  ),
                  for (final m in catalog.models)
                    Text(m.label, overflow: TextOverflow.ellipsis),
                  if (model != null && info == null)
                    Text(
                      l10n.aiCliModelNotListed(model),
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
                items: [
                  item('', defaultTitle(defaultName), null),
                  for (final m in catalog.models)
                    item(m.id, m.label, m.description),
                  if (model != null && info == null)
                    item(model, l10n.aiCliModelNotListed(model), null),
                ],
                onChanged: (v) {
                  final next = (v ?? '').isEmpty ? null : v;
                  final nextModel = next == null && bulk ? fast.model : next;
                  final allowed =
                      current == AiCliProvider.antigravity && nextModel == null
                      ? const <String>[]
                      : catalog.effortsFor(nextModel);
                  // Keep the effort only if the new model takes it.
                  _choose(
                    current,
                    next,
                    effort != null && allowed.contains(effort) ? effort : null,
                    bulk: bulk,
                  );
                },
              ),
            ),
            if (!bulk)
              IconButton(
                tooltip: MaterialLocalizations.of(
                  context,
                ).refreshIndicatorSemanticLabel,
                icon: _loadingCatalog
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh, size: 18),
                onPressed: _loadingCatalog
                    ? null
                    : () => _loadCatalog(refresh: true),
              ),
          ],
        ),
        if (!bulk && catalog.error != null) ...[
          const SizedBox(height: 6),
          Text(
            catalog.error == 'atolye_no_list'
                ? l10n.aiCliModelsAtolyeOld
                : l10n.aiCliModelsFailed,
            style: small.copyWith(color: Colors.orangeAccent),
          ),
        ],
        const SizedBox(height: 12),
        Text(l10n.aiCliEffort, style: small),
        const SizedBox(height: 6),
        if (effortNeedsModel)
          Text(l10n.aiCliEffortNeedsModel, style: small)
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                label: Text(
                  bulk
                      ? l10n.aiCliBulkFast(
                          defaultEffort == null
                              ? l10n.aiCliDefault
                              : effortLabel(defaultEffort, turkish: turkish),
                        )
                      : defaultEffort == null
                      ? l10n.aiCliDefault
                      : l10n.aiCliDefaultNamed(
                          effortLabel(defaultEffort, turkish: turkish),
                        ),
                ),
                selected: effort == null,
                onSelected: (_) => _choose(current, model, null, bulk: bulk),
              ),
              for (final e in efforts)
                ChoiceChip(
                  label: Text(effortLabel(e, turkish: turkish)),
                  selected: effort == e,
                  onSelected: (_) => _choose(current, model, e, bulk: bulk),
                ),
              // A saved effort this model no longer lists stays visible.
              if (effort != null && !efforts.contains(effort))
                ChoiceChip(
                  label: Text(
                    l10n.aiCliModelNotListed(
                      effortLabel(effort, turkish: turkish),
                    ),
                  ),
                  selected: true,
                  onSelected: (_) {},
                ),
            ],
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final current = AiCliProvider.fromId(
      ref.watch(settingsProvider.select((s) => s.aiCliProvider)),
    );
    final installed = _installed;
    final secondary = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;

    // Android: the setting exists only when Atölye is on this phone.
    if (aiCliThroughAtolye && _atolyeInstalled != true) {
      return const SizedBox.shrink();
    }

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
              const Icon(Icons.terminal, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  aiCliThroughAtolye ? l10n.aiAtolyeTitle : l10n.aiCliTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.textDark : AppColors.textLight,
                  ),
                ),
              ),
              IconButton(
                tooltip: MaterialLocalizations.of(
                  context,
                ).refreshIndicatorSemanticLabel,
                icon: const Icon(Icons.refresh, size: 18),
                onPressed: _detect,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            aiCliThroughAtolye
                ? l10n.aiAtolyeDescription
                : l10n.aiCliDescription,
            style: TextStyle(fontSize: 12, color: secondary, height: 1.4),
          ),
          const SizedBox(height: 12),
          if (aiCliThroughAtolye && !_atolyeLinked)
            FilledButton.tonalIcon(
              onPressed: _connecting || _atolyeInstalled == null
                  ? null
                  : _connect,
              icon: _connecting
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.link, size: 18),
              label: Text(l10n.aiAtolyeConnect),
            )
          else ...[
            if (aiCliThroughAtolye)
              Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    size: 16,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      l10n.aiAtolyeConnected,
                      style: TextStyle(fontSize: 12, color: secondary),
                    ),
                  ),
                  TextButton(
                    onPressed: _disconnect,
                    child: Text(l10n.aiAtolyeDisconnect),
                  ),
                ],
              ),
            Text(
              l10n.aiCliProviderLabel,
              style: TextStyle(fontSize: 12, color: secondary),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final p in AiCliProvider.values)
                  if (!aiCliThroughAtolye ||
                      p == AiCliProvider.none ||
                      AtolyeAi.agents.contains(p.id))
                    ChoiceChip(
                      label: Text(
                        p == AiCliProvider.none ||
                                installed == null ||
                                installed[p] == true
                            ? p.label
                            : '${p.label} (${l10n.aiCliNotFound})',
                      ),
                      selected: current == p,
                      onSelected:
                          p == AiCliProvider.none ||
                              installed == null ||
                              installed[p] == true ||
                              current == p
                          ? (_) {
                              if (p != current) _select(p);
                            }
                          : null,
                    ),
              ],
            ),
            if (current != AiCliProvider.none) ...[
              const SizedBox(height: 14),
              _modelPicker(current, l10n, secondary),
              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 12),
              Text(
                l10n.aiCliBulkTitle,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.aiCliBulkHint,
                style: TextStyle(fontSize: 12, color: secondary, height: 1.4),
              ),
              const SizedBox(height: 12),
              _modelPicker(current, l10n, secondary, bulk: true),
              const SizedBox(height: 12),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FilledButton.tonalIcon(
                  onPressed: _testing ? null : () => _test(current),
                  icon: _testing
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.play_arrow, size: 18),
                  label: Text(l10n.aiCliTest),
                ),
              ),
              if (_result != null) ...[
                const SizedBox(height: 8),
                Text(
                  _result!,
                  style: TextStyle(
                    fontSize: 12,
                    color: _resultOk ? AppColors.primary : Colors.redAccent,
                  ),
                ),
              ],
            ],
          ],
          // Atölye's answer to "connect" (refused, bridge not running).
          if (aiCliThroughAtolye && !_atolyeLinked && _result != null) ...[
            const SizedBox(height: 8),
            Text(
              _result!,
              style: const TextStyle(fontSize: 12, color: Colors.redAccent),
            ),
          ],
        ],
      ),
    );
  }
}
