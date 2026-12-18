import 'package:flutter_test/flutter_test.dart';
import 'package:lifeostv/data/services/ai_cli_backend.dart';
import 'package:lifeostv/data/services/ai_cli_models.dart';
import 'package:lifeostv/domain/models/app_settings.dart';

void main() {
  test('claude efforts come from --help', () {
    const help = '''
  --effort <level>                      Effort level for the current session
                                        (low, medium, high, xhigh, max)
  --model <model>                       Model (e.g. 'fable', 'opus')''';
    expect(parseClaudeEfforts(help), ['low', 'medium', 'high', 'xhigh', 'max']);
    expect(parseClaudeEfforts('no flag'), isEmpty);
  });

  test('claude and codex defaults', () {
    final c = claudeDefaults('{"model":"opus","effortLevel":"medium"}');
    expect((c.model, c.effort), ('opus', 'medium'));
    expect(claudeDefaults('bozuk').model, isNull);
    final x = codexDefaults(
      'model = "gpt-6.3-astra"\nmodel_reasoning_effort = "medium"\n'
      '[profiles.x]\nmodel = "other"\n',
    );
    expect((x.model, x.effort), ('gpt-6.3-astra', 'medium'));
  });

  test('codex model/list keeps visible models with their efforts', () {
    final result = <String, Object?>{
      'data': [
        {
          'model': 'gpt-a',
          'displayName': 'GPT A',
          'description': 'best',
          'isDefault': true,
          'supportedReasoningEfforts': [
            {'reasoningEffort': 'low'},
            {'reasoningEffort': 'ultra'},
          ],
          'defaultReasoningEffort': 'low',
        },
        {'model': 'gpt-hidden', 'hidden': true},
        {'model': 'GPT-A', 'displayName': 'dup'},
        {'model': ' '},
      ],
    };
    final models = parseCodexModels(result);
    expect(models.map((m) => m.id), ['gpt-a']);
    expect(models.single.efforts, ['low', 'ultra']);
    expect(models.single.defaultEffort, 'low');
    expect(result['_default'], 'gpt-a');
  });

  test('agy models group effort suffixes per model', () {
    const out = 'Fetching available models...\n'
        'gemini-4-neon-high\tGemini Neon (High)\n'
        'gemini-4-neon-low\tGemini Neon (Low)\n'
        'gemini-pro-orchestrator-neon\tOrchestrator (Neon)\n';
    final m = parseAgyModels(out);
    expect(m.map((e) => e.id), ['gemini-4-neon', 'gemini-pro-orchestrator-neon']);
    expect(m.first.label, 'Gemini Neon');
    expect(m.first.efforts, ['low', 'high']);
    expect(m.last.efforts, isEmpty);
    expect(m.last.label, 'Orchestrator (Neon)');
    final d = agyDefaults('{"model":"Gemini Neon (Medium)"}');
    expect((d.model, d.effort), ('Gemini Neon', 'medium'));
    final cat = AiCliCatalog(models: m, defaultModel: d.model);
    expect(cat.defaultInfo?.id, 'gemini-4-neon');
  });

  test('catalog efforts follow the model; default resolves by id prefix', () {
    final cat = AiCliCatalog(
      models: const [
        AiCliModelInfo(id: 'a', label: 'A', efforts: ['low']),
        AiCliModelInfo(id: 'b', label: 'B', efforts: ['high', 'max']),
      ],
      defaultModel: 'b',
      efforts: const ['x'],
    );
    expect(cat.effortsFor('a'), ['low']);
    expect(cat.effortsFor(null), ['high', 'max']);
    expect(const AiCliCatalog(efforts: ['x']).effortsFor(null), ['x']);
  });

  test('atolye modeller reply', () {
    final cat = parseAtolyeModels({
      'modeller': [
        {'id': 'opus', 'ad': 'Opus', 'effortlar': ['low', 'high']},
        {'id': '', 'ad': 'boş'},
        {'id': 'Opus', 'ad': 'kopya'},
        {
          'id': 'sonnet',
          'ad': 'Sonnet',
          'effortlar': ['low'],
          'varsayilan': true,
          'varsayilan_effort': 'low',
        },
      ],
    });
    expect(cat.models.length, 2);
    expect((cat.defaultModel, cat.defaultEffort), ('sonnet', 'low'));
  });

  test('backend passes effort the way each CLI takes it', () {
    final agy = AiCliBackend(
      AiCliProvider.antigravity,
      model: 'gemini-4-neon',
      effort: 'high',
    );
    expect(agy.modelArg, 'gemini-4-neon-high');
    expect(
      AiCliBackend(AiCliProvider.antigravity, effort: 'high').modelArg,
      isNull,
    );
    final claude = AiCliBackend(AiCliProvider.claude, model: 'opus', effort: ' ');
    expect((claude.modelArg, claude.effort), ('opus', null));
  });

  test('effort labels', () {
    expect(effortLabel('xhigh', turkish: true), 'Çok yüksek');
    expect(effortLabel('persistent', turkish: false), 'Persistent');
    expect(effortLabel('weird', turkish: true), 'Weird');
  });

  test('each CLI keeps its own model and effort', () {
    var s = const AppSettings(aiCliProvider: 'claude');
    s = s.withAiCliChoice('claude', model: 'sonnet', effort: 'low');
    s = s.withAiCliChoice('codex', model: 'gpt-a', effort: 'ultra');
    expect((s.aiCliModel, s.aiCliEffort), ('sonnet', 'low'));
    s = s.copyWith(aiCliProvider: 'codex');
    expect((s.aiCliModel, s.aiCliEffort), ('gpt-a', 'ultra'));
    s = s.withAiCliChoice('codex', model: null, effort: '');
    expect((s.aiCliModel, s.aiCliEffort), (null, null));
    expect(s.aiCliChoices['claude.model'], 'sonnet');
  });
}
