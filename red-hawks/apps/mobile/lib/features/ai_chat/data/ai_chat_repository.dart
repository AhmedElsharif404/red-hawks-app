import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../shared/domain/models.dart';

final aiChatRepositoryProvider = Provider<AiChatRepository>(
  (ref) => ApiAiChatRepository(ref.watch(apiClientProvider)),
);

class SubmittedQuestion {
  const SubmittedQuestion({required this.messageId});
  final String messageId;
}

abstract interface class AiChatRepository {
  Future<ChatSession> createSession(String courseId);
  Future<SubmittedQuestion> submit({
    required String sessionId,
    required String clientMessageId,
    required String text,
  });
  Stream<ChatStreamEvent> answer({
    required String sessionId,
    required String messageId,
  });
}

class ApiAiChatRepository implements AiChatRepository {
  ApiAiChatRepository(this._api);
  final ApiClient _api;

  @override
  Future<ChatSession> createSession(String courseId) async =>
      ChatSession.fromJson(
        await _api.postJson(
          'courses/${Uri.encodeComponent(courseId)}/chat-sessions',
        ),
      );

  @override
  Future<SubmittedQuestion> submit({
    required String sessionId,
    required String clientMessageId,
    required String text,
  }) async {
    final json = await _api.postJson(
      'chat-sessions/${Uri.encodeComponent(sessionId)}/messages',
      body: <String, Object?>{'text': text, 'clientMessageId': clientMessageId},
    );
    final id = json['messageId'] as String?;
    if (id == null || id.isEmpty) {
      throw StateError('The API did not accept the question.');
    }
    return SubmittedQuestion(messageId: id);
  }

  @override
  Stream<ChatStreamEvent> answer({
    required String sessionId,
    required String messageId,
  }) async* {
    await for (final event in _api.stream(
      'chat-sessions/${Uri.encodeComponent(sessionId)}/messages/${Uri.encodeComponent(messageId)}/stream',
    )) {
      final payload = event.data.isEmpty
          ? <String, Object?>{}
          : Map<String, Object?>.from(jsonDecode(event.data) as Map);
      switch (event.event) {
        case 'status':
          yield ChatStreamEvent.status(
            value: payload['value'] as String? ?? 'working',
          );
          break;
        case 'delta':
          yield ChatStreamEvent.delta(text: payload['text'] as String? ?? '');
          break;
        case 'citation':
          yield ChatStreamEvent.citation(citation: Citation.fromJson(payload));
          break;
        case 'done':
          yield ChatStreamEvent.done(
            messageId: payload['messageId'] as String? ?? messageId,
            groundingStatus: _groundingStatus(
              payload['groundingStatus'] as String?,
            ),
          );
          break;
        case 'failure':
          yield ChatStreamEvent.failure(
            safeMessage:
                payload['safeMessage'] as String? ??
                'The answer could not be completed.',
          );
          break;
      }
    }
  }

  GroundingStatus _groundingStatus(String? value) => switch (value) {
    'grounded' => GroundingStatus.grounded,
    'conflicting_evidence' => GroundingStatus.conflictingEvidence,
    'not_applicable' => GroundingStatus.notApplicable,
    _ => GroundingStatus.insufficientEvidence,
  };
}
