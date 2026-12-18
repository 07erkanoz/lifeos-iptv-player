import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lifeostv/config/theme.dart';
import 'package:lifeostv/data/services/ai_atolye.dart';
import 'package:lifeostv/data/services/ai_cli_backend.dart';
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
  late final TextEditingController _model;
  Map<AiCliProvider, bool>? _installed;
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
    _model = TextEditingController(
      text: ref.read(settingsProvider).aiCliModel ?? '',
    );
    _detect();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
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
        _save(provider: AiCliProvider.none, model: '');
      }
      if (!linked) return;
      await AtolyeAi.available(refresh: true);
    }
    AiCliBackend.resetDetection();
    final found = await AiCliBackend.detectAll();
    if (mounted) setState(() => _installed = found);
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
      _save(provider: AiCliProvider.none, model: '');
    }
    await _detect();
  }

  void _save({AiCliProvider? provider, String? model}) {
    final settings = ref.read(settingsProvider);
    ref
        .read(settingsProvider.notifier)
        .updateSettings(
          settings.copyWith(aiCliProvider: provider?.id, aiCliModel: model),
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
      final text = await AiCliBackend(
        provider,
        model: _model.text,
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
                tooltip: MaterialLocalizations.of(context)
                    .refreshIndicatorSemanticLabel,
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
                              final suggested = p.suggestedModels.isEmpty
                                  ? ''
                                  : p.suggestedModels.first;
                              if (p != current) {
                                _model.text = suggested;
                                _save(provider: p, model: suggested);
                              }
                            }
                          : null,
                    ),
              ],
            ),
            if (current != AiCliProvider.none) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _model,
                      decoration: InputDecoration(
                        labelText: l10n.aiCliModelLabel,
                        hintText: current.suggestedModels
                            .where((m) => m.isNotEmpty)
                            .join(', '),
                        isDense: true,
                        border: const OutlineInputBorder(),
                      ),
                      onSubmitted: (v) => _save(model: v.trim()),
                      onTapOutside: (_) {
                        final v = _model.text.trim();
                        if (v !=
                            (ref.read(settingsProvider).aiCliModel ?? '')) {
                          _save(model: v);
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.tonalIcon(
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
                ],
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
