import 'dart:async';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';

/// A release newer than the installed app, read from the site's
/// version.json (written by the release workflow: tool/release/
/// version_json.sh).
class AppUpdate {
  const AppUpdate({
    required this.version,
    required this.build,
    required this.url,
    required this.fileName,
    required this.size,
    required this.sha256,
    required this.notes,
    required this.page,
  });

  final String version;
  final int build;
  final String url;
  final String fileName;
  final int size;
  final String sha256;
  final Map<String, String> notes;
  final String page;

  String notesFor(String languageCode) =>
      notes[languageCode] ?? notes['en'] ?? notes.values.firstOrNull ?? '';
}

enum UpdateInstallResult { started, needsPermission, failed }

/// Checks lifeos.com.tr for a newer LifeOS TV and installs it on Android
/// (system package installer) and Windows (the Inno Setup installer, run
/// silently; it closes and reopens the app). Linux gets its updates from
/// the LifeOS Mağaza / pacman, so it only reports that one exists.
class AppUpdateService {
  AppUpdateService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(minutes: 10),
            ),
          );

  static const manifestUrl =
      'https://lifeos.com.tr/downloads/iptv/version.json';
  static const _channel = MethodChannel('com.lifeostv.lifeostv/platform');

  final Dio _dio;

  static String? get platformKey {
    if (kIsWeb) return null;
    if (Platform.isAndroid) return 'android';
    if (Platform.isWindows) return 'windows';
    if (Platform.isLinux) return 'linux';
    return null;
  }

  /// Android and Windows can download and install by themselves.
  static bool get canSelfInstall =>
      !kIsWeb && (Platform.isAndroid || Platform.isWindows);

  Future<({String version, int build})> installed() async {
    final info = await PackageInfo.fromPlatform();
    return (version: info.version, build: int.tryParse(info.buildNumber) ?? 0);
  }

  /// The newer release for this platform, or null when up to date.
  /// Throws on network errors so the caller can say so.
  Future<AppUpdate?> check() async {
    final key = platformKey;
    if (key == null) return null;
    final res = await _dio.get<Map<String, dynamic>>(
      manifestUrl,
      options: Options(responseType: ResponseType.json),
    );
    final data = res.data;
    if (data == null) return null;
    final update = parseManifest(data, key);
    if (update == null) return null;
    final current = await installed();
    return isNewer(update, current.version, current.build) ? update : null;
  }

  @visibleForTesting
  static AppUpdate? parseManifest(Map<String, dynamic> data, String key) {
    final files = data['files'];
    final downloads = data['downloads'];
    final file = files is Map ? files[key] : null;
    final url = downloads is Map ? downloads[key] : null;
    final version = data['latest'];
    if (file is! Map || url is! String || version is! String) return null;
    final notes = data['notes'];
    return AppUpdate(
      version: version,
      build: (data['build'] as num?)?.toInt() ?? 0,
      url: url,
      fileName: file['name'] as String? ?? url.split('/').last,
      size: (file['size'] as num?)?.toInt() ?? 0,
      sha256: (file['sha256'] as String? ?? '').toLowerCase(),
      notes: {
        if (notes is Map)
          for (final e in notes.entries)
            if (e.value is String) '${e.key}': e.value as String,
      },
      page: data['page'] as String? ?? 'https://lifeos.com.tr/iptv',
    );
  }

  /// Build numbers decide when both sides have one; otherwise X.Y.Z.
  @visibleForTesting
  static bool isNewer(AppUpdate u, String version, int build) {
    if (u.build > 0 && build > 0) return u.build > build;
    List<int> parts(String v) =>
        v.split('.').map((p) => int.tryParse(p) ?? 0).toList();
    final a = parts(u.version), b = parts(version);
    for (var i = 0; i < 3; i++) {
      final x = i < a.length ? a[i] : 0, y = i < b.length ? b[i] : 0;
      if (x != y) return x > y;
    }
    return false;
  }

  /// Downloads the installer into the cache and checks its SHA-256.
  /// Re-uses an already verified file.
  Future<File> download(
    AppUpdate update, {
    void Function(int received, int total)? onProgress,
    CancelToken? cancelToken,
  }) async {
    final dir = Directory(
      '${(await getTemporaryDirectory()).path}${Platform.pathSeparator}lifeostv-update',
    );
    if (!dir.existsSync()) dir.createSync(recursive: true);
    // Keep only this release's file.
    for (final f in dir.listSync()) {
      if (f is File && !f.path.endsWith(update.fileName)) {
        try {
          f.deleteSync();
        } catch (_) {}
      }
    }
    final file = File('${dir.path}${Platform.pathSeparator}${update.fileName}');
    if (file.existsSync() && await _verified(file, update)) return file;

    final part = File('${file.path}.part');
    await _dio.download(
      update.url,
      part.path,
      cancelToken: cancelToken,
      onReceiveProgress: (r, t) => onProgress?.call(r, t > 0 ? t : update.size),
    );
    if (!await _verified(part, update)) {
      try {
        part.deleteSync();
      } catch (_) {}
      throw const FileSystemException('checksum mismatch');
    }
    return part.renameSync(file.path);
  }

  Future<bool> _verified(File f, AppUpdate u) async {
    if (u.size > 0 && f.lengthSync() != u.size) return false;
    if (u.sha256.isEmpty) return true;
    final digest = await sha256.bind(f.openRead()).first;
    return digest.toString() == u.sha256;
  }

  /// Hands the verified file to the platform installer.
  Future<UpdateInstallResult> install(File file) async {
    if (Platform.isAndroid) {
      final r = await _channel.invokeMethod<String>('installApk', {
        'path': file.path,
      });
      return switch (r) {
        'started' => UpdateInstallResult.started,
        'needs_permission' => UpdateInstallResult.needsPermission,
        _ => UpdateInstallResult.failed,
      };
    }
    if (Platform.isWindows) {
      // /SILENT shows only a progress window; setup.iss closes the running
      // app (CloseApplications) and starts it again when silent.
      await Process.start(
        file.path,
        const ['/SILENT', '/SUPPRESSMSGBOXES', '/NORESTART', '/CLOSEAPPLICATIONS'],
        mode: ProcessStartMode.detached,
      );
      return UpdateInstallResult.started;
    }
    return UpdateInstallResult.failed;
  }
}
