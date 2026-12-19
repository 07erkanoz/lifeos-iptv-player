import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:lifeostv/data/services/ai_atolye.dart';
import 'package:lifeostv/data/services/ai_operation.dart';

/// Coding-agent CLIs the desktop app can borrow a model from. The user is
/// already signed in to them, so AI features work without a Gemini key:
/// the CLI runs one non-interactive turn with no tools and prints text.
enum AiCliProvider {
  none('none', '', 'Gemini API'),
  claude('claude', 'claude', 'Claude Code'),
  codex('codex', 'codex', 'Codex'),
  antigravity('agy', 'agy', 'Antigravity (agy)');

  const AiCliProvider(this.id, this.command, this.label);
  final String id;
  final String command;
  final String label;

  static AiCliProvider fromId(String? id) => AiCliProvider.values.firstWhere(
    (p) => p.id == id,
    orElse: () => AiCliProvider.none,
  );
}

/// Model and effort for bulk jobs (catalogue knowledge, thousands of
/// titles) when the user has not picked one: tagging titles needs no
/// top model, and the largest one at medium effort made a 30k catalogue
/// an 18-hour job on a phone. null = the CLI's own default.
({String? model, String? effort}) aiCliBulkDefault(AiCliProvider p) =>
    switch (p) {
      AiCliProvider.claude => (model: 'sonnet', effort: 'low'),
      AiCliProvider.codex => (model: null, effort: 'low'),
      AiCliProvider.antigravity => (model: null, effort: null),
      AiCliProvider.none => (model: null, effort: null),
    };

/// CLIs run on desktop; on Android, Claude Code and Codex are reached
/// through Atölye's bridge on the same phone ([AtolyeAi]). TVs keep the
/// Gemini key (their AI is off anyway).
bool get aiCliSupported =>
    !kIsWeb &&
    (Platform.isLinux ||
        Platform.isWindows ||
        Platform.isMacOS ||
        Platform.isAndroid);

/// Android: the CLIs are Atölye's, not this device's own.
bool get aiCliThroughAtolye => !kIsWeb && Platform.isAndroid;

class AiCliBackend {
  AiCliBackend(
    this.provider, {
    String? model,
    String? effort,
    this.bulk = false,
  }) : model = (model == null || model.trim().isEmpty) ? null : model.trim(),
       effort = (effort == null || effort.trim().isEmpty)
           ? null
           : effort.trim();

  final AiCliProvider provider;

  /// Bulk jobs (catalogue knowledge) wait in their own queue, so a chat
  /// or a search never waits minutes behind them.
  final bool bulk;

  /// null = the CLI's own default model / effort.
  final String? model;
  final String? effort;

  /// What goes after `--model`. Antigravity names a model and its effort
  /// in one id (`gemini-4-neon-high`); its default model is only known by
  /// display name, so an effort without a model is dropped there.
  String? get modelArg {
    if (provider != AiCliProvider.antigravity) return model;
    if (model == null) return null;
    return effort == null ? model : '$model-$effort';
  }

  // Each turn is a whole process (≈4–8 s, a few hundred MB for the Node
  // CLIs). Two at a time keeps the dashboard rails moving without
  // starting a dozen agents when several features load together.
  static final Map<bool, int> _running = {false: 0, true: 0};
  static final Map<bool, List<Completer<void>>> _waiting = {
    false: [],
    true: [],
  };
  // Interactive: two at once. Bulk: two on desktop, one on a phone, where
  // each turn is a CLI in Termux next to the interactive ones.
  static int _maxParallel(bool bulk) => bulk && aiCliThroughAtolye ? 1 : 2;

  /// Bulk turns that can run at once (bulk jobs split their work this wide).
  static int get maxParallel => _maxParallel(true);

  static final Map<AiCliProvider, String?> _resolved = {};

  /// Finds the executable. A desktop session started from the app menu
  /// often lacks the shell's PATH additions (npm global, ~/.local/bin),
  /// so the usual install locations are searched too.
  static Future<String?> locate(AiCliProvider provider) async {
    if (provider == AiCliProvider.none || !aiCliSupported) return null;
    if (_resolved.containsKey(provider)) return _resolved[provider];
    if (aiCliThroughAtolye) {
      final ok =
          AtolyeAi.agents.contains(provider.id) &&
          (await AtolyeAi.available())[provider.id] == true;
      return _resolved[provider] = ok ? 'atolye' : null;
    }
    final name = provider.command;
    String? found;
    try {
      final r = await Process.run(Platform.isWindows ? 'where' : 'which', [
        name,
      ]);
      if (r.exitCode == 0) {
        final lines = (r.stdout as String)
            .split(RegExp(r'\r?\n'))
            .map((l) => l.trim())
            .where((l) => l.isNotEmpty)
            .toList();
        // `where` lists the extensionless npm shim first; prefer a file
        // Windows can actually start.
        found = Platform.isWindows
            ? lines.firstWhere(
                (l) => RegExp(
                  r'\.(exe|cmd|bat)$',
                  caseSensitive: false,
                ).hasMatch(l),
                orElse: () => lines.isEmpty ? '' : lines.first,
              )
            : (lines.isEmpty ? null : lines.first);
        if (found != null && found.isEmpty) found = null;
      }
    } catch (_) {}
    if (found == null) {
      final env = Platform.environment;
      final home = env['HOME'] ?? env['USERPROFILE'] ?? '';
      final candidates = Platform.isWindows
          ? [
              '${env['APPDATA']}\\npm\\$name.cmd',
              '${env['LOCALAPPDATA']}\\Programs\\$name\\$name.exe',
              '$home\\.local\\bin\\$name.exe',
            ]
          : [
              '$home/.local/bin/$name',
              '$home/.npm-global/bin/$name',
              '$home/.bun/bin/$name',
              '$home/.claude/local/$name',
              '/usr/local/bin/$name',
              '/usr/bin/$name',
              '/opt/homebrew/bin/$name',
            ];
      for (final c in candidates) {
        if (File(c).existsSync()) {
          found = c;
          break;
        }
      }
    }
    return _resolved[provider] = found;
  }

  /// Which CLIs are installed — for the settings picker.
  static Future<Map<AiCliProvider, bool>> detectAll() async => {
    for (final p in AiCliProvider.values)
      if (p != AiCliProvider.none) p: await locate(p) != null,
  };

  static void resetDetection() {
    _resolved.clear();
    if (aiCliThroughAtolye) unawaited(AtolyeAi.available(refresh: true));
  }

  /// Runs one turn and returns the model's text. Throws
  /// [AiRequestException] on any failure so callers fall back exactly as
  /// they do for a failed Gemini request.
  Future<String> generate(
    String prompt, {
    Duration timeout = const Duration(seconds: 60),
  }) async {
    if (aiCliThroughAtolye) {
      await _acquire(bulk);
      try {
        return await _viaAtolye(prompt, timeout);
      } finally {
        _release(bulk);
      }
    }
    final exe = await locate(provider);
    if (exe == null) throw const AiRequestException('cli_missing');
    await _acquire(bulk);
    try {
      return await _run(exe, prompt, timeout);
    } finally {
      _release(bulk);
    }
  }

  /// One turn in Atölye (Android): same answer, same failure codes.
  Future<String> _viaAtolye(String prompt, Duration timeout) async {
    final operation = AiOperation.current;
    operation?.checkActive();
    if (!AtolyeAi.agents.contains(provider.id)) {
      throw const AiRequestException('cli_missing');
    }
    final String text;
    try {
      text = await AtolyeAi.ask(
        provider.id,
        prompt,
        model: model,
        effort: effort,
        // Termux starts the CLI cold: give it longer than desktop.
        timeout: timeout + const Duration(seconds: 30),
        cancel: operation?.cancelToken.whenCancel.then((_) {}),
      );
    } on AtolyeFailure catch (e) {
      final low = e.message.toLowerCase();
      final reason = e.unlinked
          ? 'atolye_not_linked'
          : e.message == 'cancelled'
          ? 'cancelled'
          : e.message == 'bridge_unreachable'
          ? 'atolye_unreachable'
          : e.message == 'timeout'
          ? 'timeout'
          : low.contains('login') ||
                low.contains('giriş') ||
                low.contains('authenticat')
          ? 'authentication'
          : low.contains('limit') ||
                low.contains('kota') ||
                low.contains('quota')
          ? 'quota'
          : e.message == 'empty_response'
          ? 'empty_response'
          : 'atolye';
      operation?.errorCode ??= reason;
      throw AiRequestException(reason);
    }
    operation?.checkActive();
    final cleaned = stripFences(text);
    if (cleaned.isEmpty) {
      operation?.errorCode ??= 'empty_response';
      throw const AiRequestException('empty_response');
    }
    return cleaned;
  }

  static Future<void> _acquire(bool bulk) async {
    if (_running[bulk]! < _maxParallel(bulk)) {
      _running[bulk] = _running[bulk]! + 1;
      return;
    }
    final c = Completer<void>();
    _waiting[bulk]!.add(c);
    await c.future;
  }

  static void _release(bool bulk) {
    final waiting = _waiting[bulk]!;
    if (waiting.isNotEmpty) {
      waiting.removeAt(0).complete();
    } else {
      _running[bulk] = _running[bulk]! - 1;
    }
  }

  Future<String> _run(String exe, String prompt, Duration timeout) async {
    final operation = AiOperation.current;
    operation?.checkActive();
    // A neutral, empty working directory: the agents must not read the
    // user's files or pick up a project's instructions.
    final work = Directory(
      '${Directory.systemTemp.path}${Platform.pathSeparator}lifeostv-ai',
    );
    if (!work.existsSync()) work.createSync(recursive: true);

    File? outFile;
    final args = <String>[];
    var viaStdin = true;
    switch (provider) {
      case AiCliProvider.claude:
        args.addAll([
          '-p',
          '--output-format',
          'json',
          '--tools',
          '',
          '--no-session-persistence',
          '--strict-mcp-config',
          '--setting-sources',
          '',
          if (model != null) ...['--model', model!],
          if (effort != null) ...['--effort', effort!],
        ]);
      case AiCliProvider.codex:
        outFile = File(
          '${work.path}${Platform.pathSeparator}codex-${DateTime.now().microsecondsSinceEpoch}.txt',
        );
        args.addAll([
          'exec',
          '--skip-git-repo-check',
          '--ephemeral',
          '-s',
          'read-only',
          '--color',
          'never',
          '-o',
          outFile.path,
          if (model != null) ...['-m', model!],
          if (effort != null) ...['-c', 'model_reasoning_effort="$effort"'],
          '-',
        ]);
      case AiCliProvider.antigravity:
        // agy reads the prompt only from its -p value.
        viaStdin = false;
        args.addAll([
          '-p',
          prompt,
          '--output-format',
          'json',
          '--print-timeout',
          '${timeout.inSeconds}s',
          if (modelArg != null) ...['--model', modelArg!],
        ]);
      case AiCliProvider.none:
        throw const AiRequestException('cli_missing');
    }

    final shell =
        Platform.isWindows &&
        RegExp(r'\.(cmd|bat)$', caseSensitive: false).hasMatch(exe);
    final Process process;
    try {
      process = await Process.start(
        exe,
        args,
        workingDirectory: work.path,
        runInShell: shell,
        environment: const {'NO_COLOR': '1'},
      );
    } catch (_) {
      throw const AiRequestException('cli_missing');
    }

    final cancelSub = operation?.cancelToken.whenCancel.then((_) {
      process.kill();
    });
    final stdout = process.stdout.transform(utf8.decoder).join();
    final stderr = process.stderr.transform(utf8.decoder).join();
    if (viaStdin) {
      process.stdin.write(prompt);
    }
    unawaited(process.stdin.close().catchError((_) {}));

    final int code;
    try {
      code = await process.exitCode.timeout(timeout);
    } on TimeoutException {
      process.kill();
      operation?.errorCode ??= 'timeout';
      throw const AiRequestException('timeout');
    } finally {
      cancelSub?.ignore();
    }
    operation?.checkActive();
    final out = await stdout;
    final err = await stderr;

    try {
      if (code != 0) {
        final low = '$out\n$err'.toLowerCase();
        final reason =
            low.contains('login') ||
                low.contains('log in') ||
                low.contains('sign in') ||
                low.contains('authenticat')
            ? 'authentication'
            : low.contains('rate limit') ||
                  low.contains('quota') ||
                  low.contains('usage limit')
            ? 'quota'
            : 'cli_exit_$code';
        operation?.errorCode ??= reason;
        throw AiRequestException(reason);
      }
      final text = switch (provider) {
        AiCliProvider.claude => _jsonField(out, 'result'),
        AiCliProvider.antigravity => _jsonField(out, 'response'),
        AiCliProvider.codex =>
          outFile != null && outFile.existsSync()
              ? outFile.readAsStringSync()
              : out,
        AiCliProvider.none => null,
      };
      final cleaned = stripFences(text ?? '');
      if (cleaned.isEmpty) {
        operation?.errorCode ??= 'empty_response';
        throw const AiRequestException('empty_response');
      }
      return cleaned;
    } finally {
      try {
        outFile?.deleteSync();
      } catch (_) {}
    }
  }

  static String? _jsonField(String raw, String field) {
    // Some CLIs print a warning line before the JSON object.
    final start = raw.indexOf('{');
    if (start < 0) return null;
    try {
      final decoded = jsonDecode(raw.substring(start));
      if (decoded is Map) {
        if (decoded['is_error'] == true || decoded['status'] == 'ERROR') {
          return null;
        }
        final v = decoded[field];
        return v is String ? v : null;
      }
    } catch (_) {}
    return null;
  }

  /// Removes a ```json … ``` wrapper the models sometimes add even when
  /// told not to.
  static String stripFences(String text) {
    var t = text.trim();
    final fence = RegExp(r'^```[a-zA-Z]*\s*\n([\s\S]*?)\n?```$');
    final m = fence.firstMatch(t);
    if (m != null) t = m.group(1)!.trim();
    return t;
  }

  /// Flattens a Gemini `generateContent` body into one prompt: system
  /// instruction, the turns, and — for JSON responses — the schema the
  /// answer must follow (the existing parsers already tolerate stray
  /// prose around the JSON).
  static String promptFromGeminiPayload(Map<String, dynamic> payload) {
    final buf = StringBuffer();
    final system = payload['systemInstruction'];
    final systemText = system is Map ? _partsText(system['parts']) : '';
    if (systemText.isNotEmpty) {
      buf
        ..writeln('# Instructions')
        ..writeln(systemText.trim())
        ..writeln();
    }
    final contents = payload['contents'];
    if (contents is List) {
      final turns = [
        for (final c in contents)
          if (c is Map)
            (role: c['role'] as String?, text: _partsText(c['parts'])),
      ].where((t) => t.text.trim().isNotEmpty).toList();
      if (turns.length == 1) {
        buf
          ..writeln('# Input')
          ..writeln(turns.first.text.trim());
      } else {
        buf.writeln('# Conversation');
        for (final t in turns) {
          buf
            ..writeln(t.role == 'model' ? 'ASSISTANT:' : 'USER:')
            ..writeln(t.text.trim())
            ..writeln();
        }
      }
    }
    final config = payload['generationConfig'];
    if (config is Map) {
      final schema = config['responseSchema'];
      final json = config['responseMimeType'] == 'application/json';
      if (json || schema != null) {
        buf
          ..writeln()
          ..writeln(
            'Respond with ONLY the JSON value — no markdown fences, no '
            'explanation. Do not use any tools.',
          );
        if (schema != null) {
          buf
            ..writeln('It must match this schema (Gemini schema notation):')
            ..writeln(jsonEncode(schema));
        }
      } else {
        buf
          ..writeln()
          ..writeln(
            'Reply with the answer text only. Do not use any tools or '
            'mention these instructions.',
          );
      }
    }
    return buf.toString();
  }

  static String _partsText(Object? parts) {
    if (parts is! List) return '';
    return [
      for (final p in parts)
        if (p is Map && p['text'] is String) p['text'] as String,
    ].join('\n');
  }
}
