import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lifeostv/data/services/ai_atolye.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A stand-in for Atölye's bridge: the external-app protocol (hello,
/// oturum_ac, gonder → events, onay, oturum_sil), without running an agent.
class FakeBridge {
  late HttpServer server;
  final ops = <Map<String, dynamic>>[];
  String token = 'iptv-key';
  bool askTool = true;
  bool oneShot = false;

  int get port => server.port;

  Future<void> start() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((req) async {
      final ws = await WebSocketTransformer.upgrade(req);
      ws.listen((raw) async {
        final m = jsonDecode(raw as String) as Map<String, dynamic>;
        ops.add(m);
        void reply(Object? sonuc) => ws.add(jsonEncode({'no': m['no'], 'sonuc': sonuc}));
        void event(Map<String, Object?> e) => ws.add(jsonEncode({'oturum': 's1', ...e}));
        switch (m['op']) {
          case 'hello':
            if (m['token'] != token) {
              ws.add(jsonEncode({'no': m['no'], 'hata': 'yetkisiz'}));
              await ws.close(4401);
              return;
            }
            reply({
              if (oneShot) 'yetenekler': ['tek_tur'],
              'ajanlar': [
                {'ad': 'claude', 'kurulu': true, 'giris': true},
                {'ad': 'codex', 'kurulu': true, 'giris': false},
                {'ad': 'opencode', 'kurulu': true},
              ],
            });
          case 'tek_tur':
            reply({'metin': 'answer to ${m['metin']} (${m['model']}/${m['effort']})'});
          case 'oturum_ac':
            reply({
              'oturum': {'id': 's1'},
            });
          case 'gonder':
            reply({});
            event({'ev': 'parca', 'anahtar': 'a', 'metin': 'Let me check.'});
            if (askTool) {
              event({'ev': 'arac', 'ad': 'Bash', 'aid': 't1'});
              event({'ev': 'onay', 'rid': 'r1', 'arac': 'Bash'});
              return; // the turn goes on once the tool is answered
            }
            event({'ev': 'parca', 'anahtar': 'b', 'metin': '{"ok":'});
            event({'ev': 'parca', 'anahtar': 'b', 'metin': ' true}'});
            event({'ev': 'bitti'});
          case 'onay':
            reply({});
            event({'ev': 'parca', 'anahtar': 'b', 'metin': '{"ok": true}'});
            event({'ev': 'bitti'});
          default:
            reply({});
        }
      });
    });
  }
}

void main() {
  late FakeBridge bridge;

  setUp(() async {
    bridge = FakeBridge();
    await bridge.start();
    SharedPreferences.setMockInitialValues({
      'atolye_port': bridge.port,
      'atolye_token': 'iptv-key',
    });
  });

  tearDown(() => bridge.server.close(force: true));

  test('one turn: answer after the last tool, tool refused, session deleted', () async {
    final text = await AtolyeAi.ask('claude', 'Reply OK', model: 'sonnet');
    expect(text, '{"ok": true}');
    final names = bridge.ops.map((m) => m['op']).toList();
    expect(names, ['hello', 'oturum_ac', 'gonder', 'onay', 'oturum_sil']);
    final open = bridge.ops[1];
    expect(open['ajan'], 'claude');
    expect(open['mod'], 'sor');
    expect(open['model'], 'sonnet');
    expect(bridge.ops[3]['karar'], 'red');
    expect(bridge.ops[4]['oturum'], 's1');
  });

  test('streamed parts are joined', () async {
    bridge.askTool = false;
    expect(await AtolyeAi.ask('codex', 'x'), 'Let me check.\n\n{"ok": true}');
  });

  test('lean one-shot turns over one kept connection', () async {
    bridge.oneShot = true;
    final a = await AtolyeAi.ask('claude', 'q1', model: 'sonnet', effort: 'low');
    final b = await AtolyeAi.ask('claude', 'q2');
    expect(a, 'answer to q1 (sonnet/low)');
    expect(b, 'answer to q2 (null/null)');
    final names = [for (final o in bridge.ops) o['op']];
    expect(names.where((n) => n == 'hello').length, 1);
    expect(names, isNot(contains('oturum_ac')));
  });

  test('which agents can answer', () async {
    final a = await AtolyeAi.available(refresh: true);
    expect(a, {'claude': true, 'codex': false});
  });

  test('a key taken back is forgotten', () async {
    bridge.token = 'other';
    await expectLater(
      AtolyeAi.ask('claude', 'x'),
      throwsA(isA<AtolyeFailure>().having((e) => e.unlinked, 'unlinked', true)),
    );
    expect(await AtolyeAi.link(), isNull);
  });

  test('bridge not running', () async {
    await bridge.server.close(force: true);
    await expectLater(
      AtolyeAi.ask('claude', 'x'),
      throwsA(isA<AtolyeFailure>().having((e) => e.message, 'message', 'bridge_unreachable')),
    );
  });

  test('timeout stops the turn', () async {
    bridge.askTool = true;
    // The fake never ends a turn whose tool is not answered; simulate by
    // a very short timeout before the refusal's answer arrives.
    final f = AtolyeAi.ask('claude', 'x', timeout: Duration.zero);
    await expectLater(
      f,
      throwsA(isA<AtolyeFailure>().having((e) => e.message, 'message', 'timeout')),
    );
  });
}
