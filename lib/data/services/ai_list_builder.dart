import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/data/repositories/ai_list_repository.dart';
import 'package:lifeostv/data/services/ai_operation.dart';
import 'package:lifeostv/data/services/gemini_service.dart';
import 'package:lifeostv/data/services/lan_sync_service.dart';
import 'package:lifeostv/presentation/state/locale_provider.dart';

/// Outcome of building a smart list: [id] on success, else [error]
/// ('no_model', 'no_candidates', 'failed', or the model's error code).
typedef AiListResult = ({String? id, String? error});

/// Builds a smart list in two model turns: the request becomes catalogue
/// filters, the matching works (only ones this account has, with what the
/// AI knows about them: genres, mood, age, warnings) go back to the model
/// to pick and order. The list is stored by work key and syncs.
class AiListBuilder {
  AiListBuilder(this._ref);
  final Ref _ref;

  Future<AiListResult> build(String request, {AiOperation? operation}) async {
    final gemini = _ref.read(geminiServiceProvider);
    if (gemini == null) return (id: null, error: 'no_model');
    final repo = _ref.read(aiListRepositoryProvider);
    final lang = _ref.read(resolvedLocaleProvider).languageCode;
    final op = operation ?? AiOperation();
    final parsed = await op.run(
      () => gemini.parseListRequest(request, targetLanguage: lang),
    );
    if (parsed == null) return (id: null, error: op.errorCode ?? 'failed');
    final filter = ListFilter.fromJson(parsed);
    var cands = await repo.candidates(filter);
    if (cands.length < 3 && filter.words.isNotEmpty) {
      // The words were too narrow for what the catalogue knows.
      cands = await repo.candidates(
        ListFilter.fromJson({...parsed, 'words': const []}),
      );
    }
    if (cands.length < 3) return (id: null, error: 'no_candidates');
    final picked = await op.run(
      () => gemini.pickListItems(
        request,
        [for (var i = 0; i < cands.length; i++) listCandidate(i, cands[i])],
        size: filter.size,
        targetLanguage: lang,
      ),
    );
    if (picked == null) return (id: null, error: op.errorCode ?? 'failed');
    final items = listItemsFrom(picked, cands);
    if (items.isEmpty) return (id: null, error: 'no_candidates');
    String? deviceId;
    try {
      deviceId = _ref.read(lanSyncServiceProvider).deviceId;
    } catch (_) {}
    final title = [picked['title'], parsed['title'], request]
        .whereType<String>()
        .map((t) => t.trim())
        .firstWhere((t) => t.isNotEmpty, orElse: () => request);
    final id = await repo.create(
      title: title.length <= 60 ? title : '${title.substring(0, 57)}…',
      prompt: request,
      kind: filter.kind,
      items: items,
      model: gemini.modelLabel,
      deviceId: deviceId,
    );
    return (id: id, error: null);
  }
}

final aiListBuilderProvider = Provider<AiListBuilder>(AiListBuilder.new);

/// Compact candidate row sent to the model; [id] is its index.
Map<String, dynamic> listCandidate(int id, WorkEnrichmentData w) {
  String? cut(String? s, int n) =>
      s == null || s.isEmpty ? null : (s.length <= n ? s : s.substring(0, n));
  final warn = [
    if ((w.warnViolence ?? 0) > 0) 'v${w.warnViolence}',
    if ((w.warnSex ?? 0) > 0) 's${w.warnSex}',
    if ((w.warnLanguage ?? 0) > 0) 'l${w.warnLanguage}',
    if ((w.warnFear ?? 0) > 0) 'f${w.warnFear}',
  ].join(' ');
  return {
    'id': id,
    'title': w.title,
    'original': ?(w.originalTitle == w.title ? null : w.originalTitle),
    'type': w.type,
    'year': ?w.year,
    'genres': ?w.genreIds,
    'mood': ?cut(w.moods, 60),
    'themes': ?cut(w.themes, 80),
    'franchise': ?w.franchise,
    'order': ?w.franchiseOrder,
    'age': ?w.ageRating,
    if (warn.isNotEmpty) 'warn': warn,
  };
}

/// The model's picks as list items: only ids it was given, each once.
List<({String workKey, String? reason})> listItemsFrom(
  Map<String, dynamic> picked,
  List<WorkEnrichmentData> cands,
) {
  final out = <({String workKey, String? reason})>[];
  final seen = <int>{};
  for (final it in (picked['items'] is List ? picked['items'] as List : [])) {
    if (it is! Map) continue;
    final id = it['id'];
    if (id is! num || !id.isFinite) continue;
    final i = id.toInt();
    if (i < 0 || i >= cands.length || !seen.add(i)) continue;
    final reason = it['reason'];
    out.add((
      workKey: cands[i].workKey,
      reason: reason is String && reason.trim().isNotEmpty
          ? reason.trim()
          : null,
    ));
    if (out.length >= 40) break;
  }
  return out;
}
