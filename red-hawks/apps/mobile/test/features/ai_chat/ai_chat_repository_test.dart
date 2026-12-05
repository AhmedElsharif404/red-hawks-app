import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/core/network/api_client.dart';
import 'package:red_hawks_mobile/features/ai_chat/data/ai_chat_repository.dart';
import 'package:red_hawks_mobile/shared/domain/models.dart';

import '../../support/stub_api_client.dart';

void main() {
  test('maps streamed deltas, citations, and grounding status', () async {
    final api = StubApiClient(
      events: const <SseEvent>[
        SseEvent(event: 'delta', id: '1', data: '{"text":"Exam 2 is May 8."}'),
        SseEvent(
          event: 'citation',
          id: '2',
          data:
              '{"citationId":"c-1","documentId":"d-1","page":4,"label":"Course schedule"}',
        ),
        SseEvent(
          event: 'done',
          id: '3',
          data: '{"messageId":"m-1","groundingStatus":"grounded"}',
        ),
      ],
    );
    final repository = ApiAiChatRepository(api);

    final events = await repository
        .answer(sessionId: 'session-1', messageId: 'message-1')
        .toList();

    expect(events, hasLength(3));
    expect(events[0], isA<ChatDeltaEvent>());
    expect((events[1] as ChatCitationEvent).citation.page, 4);
    expect(
      (events[2] as ChatDoneEvent).groundingStatus,
      GroundingStatus.grounded,
    );
  });

  test('defaults unknown grounding results to insufficient evidence', () async {
    final repository = ApiAiChatRepository(
      StubApiClient(
        events: const <SseEvent>[
          SseEvent(
            event: 'done',
            id: '1',
            data: '{"messageId":"m-1","groundingStatus":"future_value"}',
          ),
        ],
      ),
    );

    final event = await repository
        .answer(sessionId: 'session-1', messageId: 'message-1')
        .single;

    expect(
      (event as ChatDoneEvent).groundingStatus,
      GroundingStatus.insufficientEvidence,
    );
  });
}
