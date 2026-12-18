import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:lifeostv/data/services/ai_atolye.dart';
import 'package:lifeostv/data/services/ai_cli_backend.dart';

/// One model a CLI offers, with the effort levels it accepts.
class AiCliModelInfo {
  const AiCliModelInfo({
    required this.id,
    required this.label,
    this.description,
    this.efforts = const [],
    this.defaultEffort,
  });

  /// What the CLI's model flag takes (for agy the id without the effort
  /// suffix; [AiCliBackend] adds it back).
  final String id;
  final String label;
  final String? description;
  final List<String> efforts;
  final String? defaultEffort;
}

/// What a CLI offers right now, read from the CLI itself.
class AiCliCatalog {
  const AiCliCatalog({
    this.models = const [],
    this.defaultModel,
    this.defaultEffort,
    this.efforts = const [],
    this.error,
  });

  final List<AiCliModelInfo> models;

  /// The CLI's own configured default (its settings file), if known.
  final String? defaultModel;
  final String? defaultEffort;

  /// Efforts for "the CLI's default model" when that model is unknown.
  final List<String> efforts;

  /// Set when the list could not be read; [models] may then be empty.
  final String? error;

  AiCliModelInfo? find(String? id) {
    if (id == null || id.isEmpty) return null;
    final low = id.toLowerCase();
    for (final m in models) {
      if (m.id.toLowerCase() == low) return m;
    }
    return null;
  }

  /// The model "default" stands for, when it is one of [models].
  AiCliModelInfo? get defaultInfo {
    final d = defaultModel?.toLowerCase();
    if (d == null || d.isEmpty) return null;
    return find(d) ??
        models.where((m) {
          final i = m.id.toLowerCase();
          final l = m.label.toLowerCase();
          return d.startsWith('$i-') || d == l || d.startsWith('$l (');
        }).firstOrNull;
  }

  /// Effort levels the chosen model takes (null = the CLI's default model).
  List<String> effortsFor(String? model) {
    final m = (model == null || model.isEmpty) ? defaultInfo : find(model);
    if (m != null) return m.efforts;
    return efforts;
  }
}

/// Reads each CLI's models and effort levels from the CLI itself:
/// Codex through `codex app-server` (`model/list`), Antigravity through
/// `agy models`, Claude Code's effort levels from `claude --help` (it has
/// no model list; its aliases always point at the latest models). On
/// Android the lists come from Atölye's bridge.
class AiCliModels {
  static final Map<AiCliProvider, ({DateTime at, AiCliCatalog catalog})>
  _cache = {};
  static const _ttl = Duration(minutes: 10);

  static Future<AiCliCatalog> load(
    AiCliProvider provider, {
    bool refresh = false,
  }) async {
    if (provider == AiCliProvider.none) return const AiCliCatalog();
    final hit = _cache[provider];
    if (!refresh &&
        hit != null &&
        hit.catalog.error == null &&
        DateTime.now().difference(hit.at) < _ttl) {
      return hit.catalog;
    }
    AiCliCatalog catalog;
    try {
      catalog = aiCliThroughAtolye
          ? await _viaAtolye(provider)
          : await _local(provider);
    } catch (e) {
      catalog = AiCliCatalog(error: '$e');
    }
    _cache[provider] = (at: DateTime.now(), catalog: catalog);
    return catalog;
  }

  static Future<AiCliCatalog> _local(AiCliProvider provider) async {
    final exe = await AiCliBackend.locate(provider);
    if (exe == null) return const AiCliCatalog(error: 'cli_missing');
    final home =
        Platform.environment['HOME'] ??
        Platform.environment['USERPROFILE'] ??
        '';
    final sep = Platform.pathSeparator;
    String? read(String path) {
      try {
        return File(path).readAsStringSync();
      } catch (_) {
        return null;
      }
    }

    switch (provider) {
      case AiCliProvider.claude:
        final help = await _run(exe, ['--help'], const Duration(seconds: 20));
        final dir =
            Platform.environment['CLAUDE_CONFIG_DIR'] ?? '$home$sep.claude';
        final d = claudeDefaults(read('$dir${sep}settings.json'));
        final efforts = parseClaudeEfforts(help ?? '');
        return AiCliCatalog(
          models: [
            for (final m in claudeModels)
              AiCliModelInfo(
                id: m.id,
                label: m.label,
                description: m.description,
                efforts: efforts,
              ),
            // A full model name set in Claude's own settings stays pickable.
            if (d.model != null &&
                !claudeModels.any((m) => m.id == d.model!.toLowerCase()))
              AiCliModelInfo(id: d.model!, label: d.model!, efforts: efforts),
          ],
          defaultModel: d.model,
          defaultEffort: d.effort,
          efforts: efforts,
          error: help == null ? 'list_failed' : null,
        );
      case AiCliProvider.codex:
        final dir = Platform.environment['CODEX_HOME'] ?? '$home$sep.codex';
        final d = codexDefaults(read('$dir${sep}config.toml'));
        final list = await _codexModelList(exe);
        final models = list == null ? <AiCliModelInfo>[] : parseCodexModels(list);
        final fallback = models.where((m) => m.id == list?['_default']);
        return AiCliCatalog(
          models: models,
          defaultModel: d.model ?? fallback.firstOrNull?.id,
          defaultEffort: d.effort,
          error: list == null ? 'list_failed' : null,
        );
      case AiCliProvider.antigravity:
        final out = await _run(exe, ['models'], const Duration(seconds: 40));
        final d = agyDefaults(
          read('$home$sep.gemini${sep}antigravity-cli${sep}settings.json'),
        );
        return AiCliCatalog(
          models: parseAgyModels(out ?? ''),
          defaultModel: d.model,
          defaultEffort: d.effort,
          error: out == null ? 'list_failed' : null,
        );
      case AiCliProvider.none:
        return const AiCliCatalog();
    }
  }

  static Future<AiCliCatalog> _viaAtolye(AiCliProvider provider) async {
    final got = await AtolyeAi.models(provider.id);
    if (got != null) return parseAtolyeModels(got);
    // An older Atölye does not hand out its lists: Claude's aliases are
    // fixed, so they still work; Codex keeps its own default.
    if (provider == AiCliProvider.claude) {
      return AiCliCatalog(
        models: [
          for (final m in claudeModels)
            AiCliModelInfo(
              id: m.id,
              label: m.label,
              description: m.description,
              efforts: claudeFallbackEfforts,
            ),
        ],
        efforts: claudeFallbackEfforts,
        error: 'atolye_no_list',
      );
    }
    return const AiCliCatalog(error: 'atolye_no_list');
  }

  static Future<String?> _run(
    String exe,
    List<String> args,
    Duration timeout,
  ) async {
    try {
      final r = await Process.run(
        exe,
        args,
        runInShell:
            Platform.isWindows &&
            RegExp(r'\.(cmd|bat)$', caseSensitive: false).hasMatch(exe),
        environment: const {'NO_COLOR': '1'},
      ).timeout(timeout);
      return r.exitCode == 0 ? '${r.stdout}' : null;
    } catch (_) {
      return null;
    }
  }

  /// `codex app-server` JSON-RPC: initialize → initialized → model/list.
  static Future<Map<String, Object?>?> _codexModelList(String exe) async {
    Process? p;
    try {
      p = await Process.start(
        exe,
        ['app-server'],
        runInShell:
            Platform.isWindows &&
            RegExp(r'\.(cmd|bat)$', caseSensitive: false).hasMatch(exe),
      );
      unawaited(p.stderr.drain<void>().catchError((_) {}));
      final lines = p.stdout
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .asBroadcastStream();
      Future<Map<String, Object?>> reply(int id) => lines
          .map((l) {
            try {
              return jsonDecode(l);
            } catch (_) {
              return null;
            }
          })
          .where((m) => m is Map && m['id'] == id)
          .cast<Map<String, Object?>>()
          .first
          .timeout(const Duration(seconds: 20));
      void send(Map<String, Object?> m) => p!.stdin.writeln(jsonEncode(m));
      final init = reply(1);
      send({
        'id': 1,
        'method': 'initialize',
        'params': {
          'clientInfo': {'name': 'lifeostv', 'version': '1'},
        },
      });
      await init;
      send({'method': 'initialized'});
      final models = <Object?>[];
      String? cursor;
      for (var page = 0; page < 10; page++) {
        final id = 2 + page;
        final r = reply(id);
        send({
          'id': id,
          'method': 'model/list',
          'params': {'cursor': ?cursor},
        });
        final res = (await r)['result'];
        if (res is! Map) return null;
        final data = res['data'];
        if (data is List) models.addAll(data);
        cursor = res['nextCursor'] as String?;
        if (cursor == null || cursor.isEmpty) break;
      }
      return {'data': models};
    } catch (_) {
      return null;
    } finally {
      p?.kill();
    }
  }
}

// ---------------------------------------------------------------------------
// Parsers (pure, tested).

const claudeModels = [
  (id: 'opus', label: 'Opus', description: 'En güçlü, karmaşık işler'),
  (id: 'sonnet', label: 'Sonnet', description: 'Hızlı ve dengeli'),
  (id: 'fable', label: 'Fable', description: 'Uzun ve derin işler'),
  (id: 'haiku', label: 'Haiku', description: 'En hızlı, basit işler'),
];

const claudeFallbackEfforts = ['low', 'medium', 'high', 'xhigh', 'max'];

/// `--effort <level>  Effort level … (low, medium, high, xhigh, max)`.
List<String> parseClaudeEfforts(String help) {
  final at = help.indexOf('--effort');
  if (at < 0) return const [];
  final m = RegExp(r'\(([a-z, ]+)\)').firstMatch(help.substring(at));
  if (m == null) return const [];
  return [
    for (final e in m.group(1)!.split(','))
      if (e.trim().isNotEmpty) e.trim(),
  ];
}

({String? model, String? effort}) claudeDefaults(String? settingsJson) {
  try {
    final d = jsonDecode(settingsJson ?? '');
    if (d is Map) {
      final model = d['model'];
      final effort = d['effortLevel'];
      return (
        model: model is String && model.isNotEmpty ? model : null,
        effort: effort is String && effort.isNotEmpty ? effort : null,
      );
    }
  } catch (_) {}
  return (model: null, effort: null);
}

/// Top-level `model` and `model_reasoning_effort` of Codex's config.toml
/// (before the first table).
({String? model, String? effort}) codexDefaults(String? toml) {
  String? model;
  String? effort;
  for (final raw in (toml ?? '').split(RegExp(r'\r?\n'))) {
    final line = raw.trim();
    if (line.startsWith('[')) break;
    final m = RegExp(r'^(model|model_reasoning_effort)\s*=\s*"([^"]*)"')
        .firstMatch(line);
    if (m == null) continue;
    if (m.group(1) == 'model') {
      model = m.group(2);
    } else {
      effort = m.group(2);
    }
  }
  return (
    model: (model?.isEmpty ?? true) ? null : model,
    effort: (effort?.isEmpty ?? true) ? null : effort,
  );
}

List<AiCliModelInfo> parseCodexModels(Map<String, Object?> result) {
  final data = result['data'];
  if (data is! List) return const [];
  String? defaultId;
  final seen = <String>{};
  final out = <AiCliModelInfo>[];
  for (final m in data) {
    if (m is! Map || m['hidden'] == true) continue;
    final id = m['model'] ?? m['id'];
    // Empty or repeated ids would break the picker (one value per item).
    if (id is! String || id.trim().isEmpty || !seen.add(id.toLowerCase())) {
      continue;
    }
    if (m['isDefault'] == true) defaultId ??= id;
    final efforts = [
      for (final e in (m['supportedReasoningEfforts'] as List? ?? const []))
        if (e is Map && e['reasoningEffort'] is String)
          e['reasoningEffort'] as String
        else if (e is String)
          e,
    ];
    final def = m['defaultReasoningEffort'];
    out.add(
      AiCliModelInfo(
        id: id,
        label: (m['displayName'] as String?)?.trim().isNotEmpty == true
            ? m['displayName'] as String
            : id,
        description: m['description'] as String?,
        efforts: efforts,
        defaultEffort: def is String ? def : null,
      ),
    );
  }
  result['_default'] = defaultId;
  return out;
}

const _agyEfforts = {'minimal', 'low', 'medium', 'high', 'xhigh', 'max'};

/// `agy models`: `gemini-4-neon-high<TAB>Gemini Neon (High)` — one model
/// per base id, its suffixes as effort levels.
List<AiCliModelInfo> parseAgyModels(String out) {
  final byBase = <String, ({String label, List<String> efforts})>{};
  for (final line in out.split(RegExp(r'\r?\n'))) {
    final tab = line.indexOf('\t');
    if (tab < 0) continue;
    final id = line.substring(0, tab).trim();
    final name = line.substring(tab + 1).trim();
    if (id.isEmpty) continue;
    final dash = id.lastIndexOf('-');
    final suffix = dash > 0 ? id.substring(dash + 1) : '';
    final isEffort = _agyEfforts.contains(suffix);
    final base = isEffort ? id.substring(0, dash) : id;
    final entry = byBase.putIfAbsent(
      base,
      () => (
        label: isEffort ? name.replaceFirst(RegExp(r'\s*\([^)]*\)$'), '') : name,
        efforts: <String>[],
      ),
    );
    if (isEffort && !entry.efforts.contains(suffix)) entry.efforts.add(suffix);
  }
  const order = ['minimal', 'low', 'medium', 'high', 'xhigh', 'max'];
  return [
    for (final e in byBase.entries)
      AiCliModelInfo(
        id: e.key,
        label: e.value.label,
        efforts: [...e.value.efforts]
          ..sort((a, b) => order.indexOf(a).compareTo(order.indexOf(b))),
        defaultEffort: e.value.efforts.contains('high')
            ? 'high'
            : e.value.efforts.firstOrNull,
      ),
  ];
}

/// `"Gemini Neon (Medium)"` → model `Gemini Neon`, effort `medium`.
({String? model, String? effort}) agyDefaults(String? settingsJson) {
  try {
    final d = jsonDecode(settingsJson ?? '');
    final name = d is Map ? '${d['model'] ?? ''}'.trim() : '';
    if (name.isEmpty) return (model: null, effort: null);
    final m = RegExp(r'^(.*?)\s*\((\w+)\)$').firstMatch(name);
    return m == null
        ? (model: name, effort: null)
        : (model: m.group(1), effort: m.group(2)!.toLowerCase());
  } catch (_) {
    return (model: null, effort: null);
  }
}

/// Atölye's `modeller` reply: `{modeller: [{id, ad, aciklama, effortlar,
/// varsayilan, varsayilan_effort}]}`.
AiCliCatalog parseAtolyeModels(Map<String, Object?> reply) {
  final list = reply['modeller'];
  String? defaultModel;
  String? defaultEffort;
  final models = <AiCliModelInfo>[];
  final seen = <String>{};
  for (final m in list is List ? list : const []) {
    if (m is! Map || m['id'] is! String) continue;
    final id = (m['id'] as String).trim();
    if (id.isEmpty || !seen.add(id.toLowerCase())) continue;
    final efforts = [
      for (final e in (m['effortlar'] as List? ?? const []))
        if (e is String) e,
    ];
    final def = m['varsayilan_effort'];
    if (m['varsayilan'] == true) {
      defaultModel = id;
      if (def is String) defaultEffort = def;
    }
    models.add(
      AiCliModelInfo(
        id: id,
        label: '${m['ad'] ?? id}',
        description: m['aciklama'] as String?,
        efforts: efforts,
        defaultEffort: def is String ? def : null,
      ),
    );
  }
  return AiCliCatalog(
    models: models,
    defaultModel: defaultModel,
    defaultEffort: defaultEffort,
  );
}

/// Turkish/English names for effort levels; unknown ones are shown as-is.
String effortLabel(String effort, {required bool turkish}) {
  const tr = {
    'none': 'Yok',
    'minimal': 'En az',
    'low': 'Düşük',
    'medium': 'Orta',
    'high': 'Yüksek',
    'xhigh': 'Çok yüksek',
    'max': 'En yüksek',
    'ultra': 'Ultra',
    'persistent': 'Kalıcı',
  };
  const en = {
    'none': 'None',
    'minimal': 'Minimal',
    'low': 'Low',
    'medium': 'Medium',
    'high': 'High',
    'xhigh': 'Extra high',
    'max': 'Max',
    'ultra': 'Ultra',
    'persistent': 'Persistent',
  };
  return (turkish ? tr : en)[effort] ??
      (effort.isEmpty ? effort : effort[0].toUpperCase() + effort.substring(1));
}
