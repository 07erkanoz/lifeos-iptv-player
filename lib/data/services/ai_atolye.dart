import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Where Atölye's bridge listens on this phone, and this app's key to it.
class AtolyeLink {
  const AtolyeLink(this.port, this.token);
  final int port;
  final String token;
}

/// Atölye could not answer. [unlinked] when the key was taken back (the
/// user removed this app in Atölye) — the app forgets it and asks again.
class AtolyeFailure implements Exception {
  const AtolyeFailure(this.message, {this.unlinked = false});
  final String message;
  final bool unlinked;
  @override
  String toString() => message;
}

/// Atölye (tr.com.lifeos.atolye) runs Claude Code and Codex in the phone's
/// Termux behind a bridge on 127.0.0.1. On Android this is how the AI text
/// features use those CLIs, as the desktop app runs them itself
/// ([AiCliBackend]). The app asks Atölye once for a key of its own
/// (Atölye's own screen, "LifeOS TV Atölye'ye bağlanmak istiyor"); the key
/// and the port stay on this phone.
///
/// Each request is one turn in a conversation of its own in Atölye's folder
/// for this app: opened, asked, read until it ends, then deleted. Tools are
/// not wanted: a tool the program asks to use anyway is refused at once.
abstract final class AtolyeAi {
  static const _channel = MethodChannel('com.lifeostv.lifeostv/platform');
  static const _portKey = 'atolye_port';
  static const _tokenKey = 'atolye_token';

  /// The agents Atölye can run for another app.
  static const agents = {'claude', 'codex'};

  static bool get supported => !kIsWeb && Platform.isAndroid;

  /// Whether Atölye is installed on this phone.
  static Future<bool> installed() async {
    if (!supported) return false;
    try {
      return await _channel.invokeMethod<bool>('atolyeKurulu') ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<AtolyeLink?> link() async {
    final p = await SharedPreferences.getInstance();
    final port = p.getInt(_portKey);
    final token = p.getString(_tokenKey);
    if (port == null || port <= 0 || token == null || token.isEmpty) {
      return null;
    }
    return AtolyeLink(port, token);
  }

  static Future<void> forget() async {
    final p = await SharedPreferences.getInstance();
    await p.remove(_portKey);
    await p.remove(_tokenKey);
    _agents = null;
    await _dropShared();
  }

  // One connection, kept open: every new connection costs a handshake in
  // which the bridge checks each agent's version — seconds on a phone.
  static _Socket? _shared;
  static Future<_Socket>? _opening;

  static Future<_Socket> _socket() async {
    final s = _shared;
    final l = await link();
    if (s != null &&
        !s.isClosed &&
        l != null &&
        s.linkKey == '${l.port}:${l.token}') {
      return s;
    }
    if (s != null) await _dropShared();
    return _opening ??= _Socket.open()
        .then((s) => _shared = s)
        .whenComplete(() => _opening = null);
  }

  static Future<void> _dropShared() async {
    final s = _shared;
    _shared = null;
    await s?.close();
  }

  /// Opens Atölye's screen asking for a key; null when it was given, else
  /// what Atölye said (refused, bridge not running…).
  static Future<String?> connect() async {
    try {
      final got = await _channel.invokeMapMethod<String, Object?>(
        'atolyeBaglan',
      );
      if (got == null) return 'Atölye yanıt vermedi.';
      final port = got['port'];
      final token = got['token'];
      if (port is int && token is String && token.isNotEmpty) {
        final p = await SharedPreferences.getInstance();
        await p.setInt(_portKey, port);
        await p.setString(_tokenKey, token);
        _agents = null;
        await _dropShared();
        return null;
      }
      return '${got['hata'] ?? 'Bağlantı kurulamadı.'}';
    } catch (e) {
      return 'Atölye açılamadı: $e';
    }
  }

  static Map<String, bool>? _agents;

  /// Which of [agents] are installed and signed in in Termux; empty when
  /// the app is not linked or the bridge cannot be reached. Cached until
  /// [refresh].
  static Future<Map<String, bool>> available({bool refresh = false}) async {
    if (!refresh && _agents != null) return _agents!;
    final found = <String, bool>{for (final a in agents) a: false};
    try {
      final before = _shared;
      final s = await _socket();
      final fresh = !identical(before, s);
      // A new connection's greeting already lists them; else ask again.
      final list = fresh || !refresh
          ? s.hello['ajanlar']
          : (await s.request('durum', const {}))['ajanlar'];
      for (final a in list is List ? list : const []) {
        if (a is Map && agents.contains(a['ad'])) {
          found['${a['ad']}'] = a['kurulu'] == true && a['giris'] != false;
        }
      }
    } catch (_) {}
    return _agents = found;
  }

  /// [agent]'s models and effort levels as Atölye lists them (`modeller`);
  /// null when this Atölye does not hand them to other apps.
  static Future<Map<String, Object?>?> models(String agent) async {
    if (!agents.contains(agent)) return null;
    try {
      final s = await _socket();
      return await s.request('modeller', {'ajan': agent});
    } catch (_) {
      return null;
    }
  }

  /// [prompt] answered by [agent] ("claude" or "codex") with [model] and
  /// [effort] (null = the CLI's own default): the text it wrote last.
  static Future<String> ask(
    String agent,
    String prompt, {
    String? model,
    String? effort,
    Duration timeout = const Duration(seconds: 90),
    Future<void>? cancel,
  }) async {
    final s = await _socket();
    final abilities = s.hello['yetenekler'];
    if (abilities is List && abilities.contains('tek_tur')) {
      return _oneShot(s, agent, prompt, model, effort, timeout, cancel);
    }
    String? id;
    try {
      final opened = await s.request('oturum_ac', {
        'ajan': agent,
        'mod': 'sor',
        'model': ?model,
        'effort': ?effort,
        'baslik': 'LifeOS TV',
      });
      final o = opened['oturum'];
      id = o is Map ? '${o['id'] ?? ''}' : '';
      if (id.isEmpty) throw const AtolyeFailure('Atölye oturum açamadı.');
      final sid = id;
      final turn = _Turn();
      final sub = s.events.listen((e) {
        if (e['oturum'] != sid) return;
        if (e['ev'] == 'onay') {
          // No tools here: refuse at once rather than wait for nobody.
          unawaited(
            s
                .request('onay', {
                  'oturum': sid,
                  'rid': e['rid'],
                  'karar': 'red',
                })
                .then((_) {}, onError: (_) {}),
          );
          return;
        }
        turn.read(e);
      });
      unawaited(
        s.closed.then((_) => turn.fail('Atölye ile bağlantı kesildi.')),
      );
      unawaited(cancel?.then((_) => turn.fail('cancelled')));
      try {
        await s.request('gonder', {'oturum': sid, 'metin': prompt});
        return await turn.done.timeout(timeout);
      } on TimeoutException {
        try {
          await s.request('durdur', {'oturum': sid});
        } catch (_) {}
        throw const AtolyeFailure('timeout');
      } on AtolyeFailure catch (e) {
        // Cancelled by the app: stop the CLI's turn too, not just delete
        // the conversation under it.
        if (e.message == 'cancelled') {
          try {
            await s
                .request('durdur', {'oturum': sid})
                .timeout(const Duration(seconds: 3));
          } catch (_) {}
        }
        rethrow;
      } finally {
        await sub.cancel();
      }
    } finally {
      if (id != null && id.isNotEmpty) {
        try {
          await s.request('oturum_sil', {'oturum': id});
        } catch (_) {}
      }
    }
  }
}

/// One lean turn (`tek_tur`): the CLI runs once with no tools, settings or
/// MCP servers and the text comes back — no session to open, start cold
/// and delete.
Future<String> _oneShot(
  _Socket s,
  String agent,
  String prompt,
  String? model,
  String? effort,
  Duration timeout,
  Future<void>? cancel,
) async {
  final no = s.nextNo;
  var stopped = false;
  unawaited(
    cancel?.then((_) {
      stopped = true;
      // Stop the CLI too, then let the pending request fail.
      unawaited(
        s
            .request('tek_tur_durdur', {
              'hedef': no,
            }, timeout: const Duration(seconds: 3))
            .then((_) {}, onError: (_) {}),
      );
      s.abandon(no, const AtolyeFailure('cancelled'));
    }),
  );
  try {
    final r = await s.request('tek_tur', {
      'ajan': agent,
      'metin': prompt,
      'model': ?model,
      'effort': ?effort,
      'sure': timeout.inSeconds,
    }, timeout: timeout + const Duration(seconds: 15));
    final text = r['metin'];
    if (text is! String || text.trim().isEmpty) {
      throw const AtolyeFailure('empty_response');
    }
    return text;
  } on AtolyeFailure {
    if (stopped) throw const AtolyeFailure('cancelled');
    rethrow;
  }
}

/// One WebSocket to the bridge: requests answered by their number, the
/// rest events.
class _Socket {
  _Socket(this._ws) {
    _ws.listen(
      (raw) {
        Object? m;
        try {
          m = jsonDecode('$raw');
        } catch (_) {
          return;
        }
        if (m is! Map) return;
        final message = m.cast<String, Object?>();
        final no = message['no'];
        if (!message.containsKey('ev') &&
            no is int &&
            _waiting.containsKey(no)) {
          final c = _waiting.remove(no)!;
          if (message.containsKey('hata')) {
            final said = '${message['hata']}';
            c.completeError(AtolyeFailure(said, unlinked: said == 'yetkisiz'));
          } else {
            final r = message['sonuc'];
            c.complete(r is Map ? r.cast<String, Object?>() : const {});
          }
          return;
        }
        if (message.containsKey('ev')) _events.add(message);
      },
      onDone: _end,
      onError: (Object _) => _end(),
      cancelOnError: true,
    );
  }

  static Future<_Socket> open() async {
    final l = await AtolyeAi.link();
    if (l == null) {
      throw const AtolyeFailure('not_linked', unlinked: true);
    }
    final WebSocket ws;
    try {
      ws = await WebSocket.connect(
        'ws://127.0.0.1:${l.port}',
      ).timeout(const Duration(seconds: 8));
    } catch (_) {
      throw const AtolyeFailure('bridge_unreachable');
    }
    final s = _Socket(ws)..linkKey = '${l.port}:${l.token}';
    try {
      s.hello = await s.request('hello', {'token': l.token});
    } on AtolyeFailure catch (e) {
      await s.close();
      if (e.unlinked) {
        await AtolyeAi.forget();
        throw const AtolyeFailure('unlinked', unlinked: true);
      }
      rethrow;
    }
    return s;
  }

  final WebSocket _ws;
  final _waiting = <int, Completer<Map<String, Object?>>>{};
  final _events = StreamController<Map<String, Object?>>.broadcast();
  final _closed = Completer<void>();
  var _no = 0;
  Map<String, Object?> hello = const {};

  Stream<Map<String, Object?>> get events => _events.stream;
  Future<void> get closed => _closed.future;

  void _end() {
    final unlinked = _ws.closeCode == 4401;
    for (final c in _waiting.values) {
      c.completeError(
        AtolyeFailure(unlinked ? 'yetkisiz' : 'closed', unlinked: unlinked),
      );
    }
    _waiting.clear();
    if (!_closed.isCompleted) _closed.complete();
  }

  /// Number the next [request] will carry (to refer to it, e.g. to stop it).
  int get nextNo => _no + 1;

  bool get isClosed => _closed.isCompleted;

  /// Port and key it was opened with: a new link needs a new connection.
  String linkKey = '';

  /// Gives up waiting for request [no] (its answer is ignored if it comes).
  void abandon(int no, AtolyeFailure why) {
    final c = _waiting.remove(no);
    if (c != null && !c.isCompleted) c.completeError(why);
  }

  Future<Map<String, Object?>> request(
    String op,
    Map<String, Object?> args, {
    Duration timeout = const Duration(seconds: 60),
  }) {
    final no = ++_no;
    final c = _waiting[no] = Completer<Map<String, Object?>>();
    try {
      _ws.add(jsonEncode({'no': no, 'op': op, ...args}));
    } catch (_) {
      _waiting.remove(no);
      return Future.error(const AtolyeFailure('closed'));
    }
    return c.future.timeout(
      timeout,
      onTimeout: () {
        _waiting.remove(no);
        throw const AtolyeFailure('timeout');
      },
    );
  }

  Future<void> close() async {
    if (!_closed.isCompleted) _closed.complete();
    try {
      await _ws.close();
    } catch (_) {}
    await _events.close();
  }
}

/// The answer read from a turn's events: the text written after its last
/// tool, complete when the turn ends ("bitti").
class _Turn {
  _Turn() {
    _done.future.ignore();
  }

  final _done = Completer<String>();
  Future<String> get done => _done.future;

  final _blocks = <String, String>{};
  final _last = <String>[];

  void fail(String why) {
    if (!_done.isCompleted) _done.completeError(AtolyeFailure(why));
  }

  String get text => [
    for (final k in _last)
      if (_blocks[k]?.trim() case final t? when t.isNotEmpty) t,
  ].join('\n\n');

  void read(Map<String, Object?> e) {
    final key = '${e['anahtar'] ?? ''}';
    final said = '${e['metin'] ?? ''}';
    switch (e['ev']) {
      case 'parca':
        if (!_blocks.containsKey(key)) _last.add(key);
        _blocks[key] = (_blocks[key] ?? '') + said;
      case 'metin':
        if (!_blocks.containsKey(key)) _last.add(key);
        _blocks[key] = said;
      case 'arac':
        _last.clear();
      case 'bitti':
        final error = e['hata'];
        if (error != null && '$error'.trim().isNotEmpty) {
          fail('$error');
        } else if (text.trim().isEmpty) {
          fail('empty_response');
        } else if (!_done.isCompleted) {
          _done.complete(text);
        }
    }
  }
}

/// Test access to the turn reader.
@visibleForTesting
({void Function(Map<String, Object?>) read, Future<String> done}) debugTurn() {
  final t = _Turn();
  return (read: t.read, done: t.done);
}
