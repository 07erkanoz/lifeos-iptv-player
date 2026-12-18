import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lifeostv/config/theme.dart';
import 'package:lifeostv/data/services/app_update_service.dart';
import 'package:lifeostv/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

final appUpdateServiceProvider = Provider<AppUpdateService>(
  (ref) => AppUpdateService(),
);

/// Installed version, for the About card.
final installedVersionProvider = FutureProvider<String>((ref) async {
  final v = await ref.watch(appUpdateServiceProvider).installed();
  return '${v.version} (${v.build})';
});

enum _Phase { idle, checking, upToDate, available, downloading, installing, error }

/// Settings card: check for a newer release, download, verify and install
/// it (Android, Windows); on Linux point to the LifeOS Mağaza.
class AppUpdatePanel extends ConsumerStatefulWidget {
  const AppUpdatePanel({super.key, this.initial, this.autoCheck = false});

  /// An update already found (e.g. by the start-up check).
  final AppUpdate? initial;
  final bool autoCheck;

  @override
  ConsumerState<AppUpdatePanel> createState() => _AppUpdatePanelState();
}

class _AppUpdatePanelState extends ConsumerState<AppUpdatePanel> {
  _Phase _phase = _Phase.idle;
  AppUpdate? _update;
  double? _progress;
  String? _message;
  CancelToken? _cancel;

  @override
  void initState() {
    super.initState();
    if (widget.initial != null) {
      _update = widget.initial;
      _phase = _Phase.available;
    } else if (widget.autoCheck) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _check());
    }
  }

  @override
  void dispose() {
    _cancel?.cancel();
    super.dispose();
  }

  Future<void> _check() async {
    setState(() {
      _phase = _Phase.checking;
      _message = null;
    });
    try {
      final u = await ref.read(appUpdateServiceProvider).check();
      if (!mounted) return;
      setState(() {
        _update = u;
        _phase = u == null ? _Phase.upToDate : _Phase.available;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _phase = _Phase.error;
        _message = AppLocalizations.of(context)!.updateCheckFailed;
      });
    }
  }

  Future<void> _install() async {
    final update = _update;
    if (update == null) return;
    final l10n = AppLocalizations.of(context)!;
    final service = ref.read(appUpdateServiceProvider);
    final cancel = CancelToken();
    _cancel = cancel;
    setState(() {
      _phase = _Phase.downloading;
      _progress = 0;
      _message = null;
    });
    try {
      final file = await service.download(
        update,
        cancelToken: cancel,
        onProgress: (r, t) {
          if (mounted && t > 0) setState(() => _progress = r / t);
        },
      );
      if (!mounted) return;
      setState(() => _phase = _Phase.installing);
      final result = await service.install(file);
      if (!mounted) return;
      switch (result) {
        case UpdateInstallResult.started:
          if (Platform.isWindows) {
            // The installer replaces our files; leave it the field.
            await Future<void>.delayed(const Duration(seconds: 1));
            exit(0);
          }
          setState(() => _phase = _Phase.available);
        case UpdateInstallResult.needsPermission:
          setState(() {
            _phase = _Phase.available;
            _message = l10n.updateNeedsPermission;
          });
        case UpdateInstallResult.failed:
          setState(() {
            _phase = _Phase.error;
            _message = l10n.updateInstallFailed;
          });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _phase = cancel.isCancelled ? _Phase.available : _Phase.error;
        _message = cancel.isCancelled ? null : l10n.updateDownloadFailed;
      });
    } finally {
      _cancel = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final text = isDark ? AppColors.textDark : AppColors.textLight;
    final secondary =
        isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final installed = ref.watch(installedVersionProvider).value ?? '';
    final update = _update;
    final lang = Localizations.localeOf(context).languageCode;

    Widget action() {
      switch (_phase) {
        case _Phase.checking:
        case _Phase.installing:
          return const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          );
        case _Phase.downloading:
          return TextButton(
            onPressed: () => _cancel?.cancel(),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          );
        case _Phase.available:
          if (!AppUpdateService.canSelfInstall) {
            return OutlinedButton.icon(
              onPressed: () => launchUrl(
                Uri.parse(update?.page ?? 'https://lifeos.com.tr/iptv'),
                mode: LaunchMode.externalApplication,
              ),
              icon: const Icon(Icons.open_in_new, size: 18),
              label: Text(l10n.updateOpenPage),
            );
          }
          return FilledButton.icon(
            onPressed: _install,
            icon: const Icon(Icons.system_update_alt, size: 18),
            label: Text(l10n.updateInstall),
          );
        case _Phase.idle:
        case _Phase.upToDate:
        case _Phase.error:
          return OutlinedButton.icon(
            onPressed: _check,
            icon: const Icon(Icons.refresh, size: 18),
            label: Text(l10n.updateCheck),
          );
      }
    }

    final status = switch (_phase) {
      _Phase.checking => l10n.updateChecking,
      _Phase.upToDate => l10n.updateUpToDate,
      _Phase.available || _Phase.downloading || _Phase.installing =>
        l10n.updateAvailable(update?.version ?? ''),
      _ => null,
    };

    return Container(
      padding: const EdgeInsets.all(20),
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
              const Icon(Icons.system_update, color: AppColors.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.updateTitle,
                      style: TextStyle(
                        color: text,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${l10n.version} $installed',
                      style: TextStyle(color: secondary, fontSize: 12),
                    ),
                  ],
                ),
              ),
              action(),
            ],
          ),
          if (status != null) ...[
            const SizedBox(height: 12),
            Text(
              status,
              style: TextStyle(
                color: _phase == _Phase.upToDate ? secondary : text,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          if (_phase == _Phase.downloading) ...[
            const SizedBox(height: 10),
            LinearProgressIndicator(value: _progress),
            const SizedBox(height: 4),
            Text(
              '${((_progress ?? 0) * 100).round()}% · '
              '${((update?.size ?? 0) / 1048576).toStringAsFixed(0)} MB',
              style: TextStyle(color: secondary, fontSize: 12),
            ),
          ],
          if (update != null &&
              _phase != _Phase.upToDate &&
              update.notesFor(lang).isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              update.notesFor(lang),
              style: TextStyle(color: secondary, fontSize: 13, height: 1.4),
            ),
          ],
          if (_phase == _Phase.available && !AppUpdateService.canSelfInstall) ...[
            const SizedBox(height: 10),
            Text(
              l10n.updateLinuxStore,
              style: TextStyle(color: secondary, fontSize: 12),
            ),
          ],
          if (_message != null) ...[
            const SizedBox(height: 10),
            Text(
              _message!,
              style: const TextStyle(color: Colors.redAccent, fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }
}

/// Start-up check: once per launch, quietly; offers the update in a
/// snack bar when there is one. Errors are ignored (offline start).
Future<void> checkForUpdateOnStart(
  BuildContext context,
  WidgetRef ref,
) async {
  AppUpdate? update;
  try {
    update = await ref.read(appUpdateServiceProvider).check();
  } catch (_) {
    return;
  }
  if (update == null || !context.mounted) return;
  final l10n = AppLocalizations.of(context)!;
  final found = update;
  ScaffoldMessenger.maybeOf(context)?.showSnackBar(
    SnackBar(
      duration: const Duration(seconds: 10),
      content: Text(l10n.updateAvailable(found.version)),
      action: SnackBarAction(
        label: AppUpdateService.canSelfInstall
            ? l10n.updateInstall
            : l10n.updateOpenPage,
        onPressed: () => showDialog<void>(
          context: context,
          builder: (_) => Dialog(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SingleChildScrollView(
                child: AppUpdatePanel(initial: found),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
