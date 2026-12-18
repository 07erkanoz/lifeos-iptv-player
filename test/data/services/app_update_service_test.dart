import 'package:flutter_test/flutter_test.dart';
import 'package:lifeostv/data/services/app_update_service.dart';

void main() {
  final manifest = <String, dynamic>{
    'latest': '1.14.0',
    'build': 2091,
    'page': 'https://lifeos.com.tr/iptv',
    'notes': {'tr': 'Türkçe', 'en': 'English'},
    'downloads': {
      'android': 'https://x/LifeOS-TV-1.14.0-Android.apk',
      'windows': 'https://x/LifeOS-TV-1.14.0-Windows-x64-Setup.exe',
    },
    'files': {
      'android': {
        'name': 'LifeOS-TV-1.14.0-Android.apk',
        'size': 10,
        'sha256': 'ABC',
      },
      'windows': {'name': 'Setup.exe', 'size': 20, 'sha256': 'def'},
    },
  };

  test('parses the platform entry', () {
    final u = AppUpdateService.parseManifest(manifest, 'android')!;
    expect(u.version, '1.14.0');
    expect(u.build, 2091);
    expect(u.fileName, 'LifeOS-TV-1.14.0-Android.apk');
    expect(u.sha256, 'abc');
    expect(u.notesFor('tr'), 'Türkçe');
    expect(u.notesFor('de'), 'English');
    expect(AppUpdateService.parseManifest(manifest, 'linux'), isNull);
  });

  test('newer by build number, else by version', () {
    final u = AppUpdateService.parseManifest(manifest, 'windows')!;
    expect(AppUpdateService.isNewer(u, '1.13.9', 2090), isTrue);
    expect(AppUpdateService.isNewer(u, '1.14.0', 2091), isFalse);
    expect(AppUpdateService.isNewer(u, '1.15.0', 2100), isFalse);
    expect(AppUpdateService.isNewer(u, '1.13.9', 0), isTrue);
    expect(AppUpdateService.isNewer(u, '1.14.0', 0), isFalse);
  });
}
