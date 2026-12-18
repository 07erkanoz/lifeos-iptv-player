import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lifeostv/data/services/ai_cli_backend.dart';
import 'package:lifeostv/data/services/gemini_service.dart';

void main() {
  group('promptFromGeminiPayload', () {
    test('flattens system, input and JSON schema', () {
      final prompt = AiCliBackend.promptFromGeminiPayload({
        'systemInstruction': {
          'parts': [
            {'text': 'You parse queries.'},
          ],
        },
        'contents': [
          {
            'parts': [
              {'text': 'kısa polis filmi'},
            ],
          },
        ],
        'generationConfig': {
          'responseMimeType': 'application/json',
          'responseSchema': {'type': 'OBJECT'},
        },
      });
      expect(prompt, contains('You parse queries.'));
      expect(prompt, contains('kısa polis filmi'));
      expect(prompt, contains('ONLY the JSON'));
      expect(prompt, contains('{"type":"OBJECT"}'));
    });

    test('keeps conversation roles for multi-turn input', () {
      final prompt = AiCliBackend.promptFromGeminiPayload({
        'contents': [
          {
            'role': 'user',
            'parts': [
              {'text': 'a'},
            ],
          },
          {
            'role': 'model',
            'parts': [
              {'text': 'b'},
            ],
          },
          {
            'role': 'user',
            'parts': [
              {'text': 'c'},
            ],
          },
        ],
      });
      expect(prompt, contains('USER:\na'));
      expect(prompt, contains('ASSISTANT:\nb'));
    });
  });

  test('stripFences removes a markdown code fence', () {
    expect(AiCliBackend.stripFences('```json\n{"a":1}\n```'), '{"a":1}');
    expect(AiCliBackend.stripFences('{"a":1}'), '{"a":1}');
  });

  test('fromId falls back to none', () {
    expect(AiCliProvider.fromId('codex'), AiCliProvider.codex);
    expect(AiCliProvider.fromId('agy'), AiCliProvider.antigravity);
    expect(AiCliProvider.fromId('x'), AiCliProvider.none);
    expect(AiCliProvider.fromId(null), AiCliProvider.none);
  });

  // Real CLIs: LIFEOS_CLI_IT=claude,codex,agy flutter test ...
  final live = (Platform.environment['LIFEOS_CLI_IT'] ?? '')
      .split(',')
      .where((s) => s.isNotEmpty);
  for (final id in live) {
    test('live: $id parses a search query without a Gemini key', () async {
      final service = GeminiService(
        '',
        cli: AiCliBackend(
          AiCliProvider.fromId(id),
          model: id == 'claude' ? 'haiku' : null,
        ),
      );
      final watch = Stopwatch()..start();
      final intent = await service.parseSearchQuery(
        '90lar romantik komedi, kısa olsun',
      );
      // ignore: avoid_print
      print('$id: ${watch.elapsedMilliseconds} ms → $intent');
      expect(intent, isNotNull);
      service.dispose();
    }, timeout: const Timeout(Duration(minutes: 2)));
  }
}
