import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../shared/domain/models.dart';
import '../data/ai_chat_repository.dart';

final aiChatControllerProvider =
    NotifierProvider<AiChatController, AiChatState>(AiChatController.new);

class AiChatState {
  const AiChatState({
    this.courseId,
    this.sessionId,
    this.messages = const <ChatMessage>[],
    this.busy = false,
    this.status,
  });
  final String? courseId;
  final String? sessionId;
  final List<ChatMessage> messages;
  final bool busy;
  final String? status;

  AiChatState copyWith({
    String? courseId,
    String? sessionId,
    List<ChatMessage>? messages,
    bool? busy,
    String? status,
    bool clearSession = false,
    bool clearStatus = false,
  }) => AiChatState(
    courseId: courseId ?? this.courseId,
    sessionId: clearSession ? null : sessionId ?? this.sessionId,
    messages: messages ?? this.messages,
    busy: busy ?? this.busy,
    status: clearStatus ? null : status ?? this.status,
  );
}

class AiChatController extends Notifier<AiChatState> {
  var _generation = 0;
  static const _uuid = Uuid();

  @override
  AiChatState build() => const AiChatState();

  void selectCourse(String courseId) {
    if (state.courseId == courseId) return;
    _generation++;
    state = AiChatState(courseId: courseId);
  }

  Future<void> ask(String rawText) async {
    final text = rawText.trim();
    final courseId = state.courseId;
    if (text.isEmpty || text.length > 2000 || courseId == null || state.busy) {
      return;
    }
    final generation = ++_generation;
    final now = DateTime.now().toUtc();
    final clientMessageId = _uuid.v4();
    final placeholderId = _uuid.v4();
    final initialMessages = <ChatMessage>[
      ...state.messages,
      ChatMessage(
        id: clientMessageId,
        role: ChatMessageRole.user,
        content: text,
        status: ChatMessageStatus.complete,
        createdAt: now,
      ),
      ChatMessage(
        id: placeholderId,
        role: ChatMessageRole.assistant,
        content: '',
        status: ChatMessageStatus.pending,
        createdAt: now,
      ),
    ];
    state = state.copyWith(
      messages: initialMessages,
      busy: true,
      status: 'Finding relevant syllabus passages…',
    );
    try {
      var sessionId = state.sessionId;
      if (sessionId == null) {
        final session = await ref
            .read(aiChatRepositoryProvider)
            .createSession(courseId);
        sessionId = session.id;
        if (generation != _generation) return;
        state = state.copyWith(sessionId: sessionId);
      }
      final submitted = await ref
          .read(aiChatRepositoryProvider)
          .submit(
            sessionId: sessionId,
            clientMessageId: clientMessageId,
            text: text,
          );
      await for (final event
          in ref
              .read(aiChatRepositoryProvider)
              .answer(sessionId: sessionId, messageId: submitted.messageId)) {
        if (generation != _generation) return;
        _applyEvent(placeholderId, event);
      }
    } on Object {
      if (generation != _generation) return;
      _replaceAssistant(
        placeholderId,
        (message) => message.copyWith(
          status: ChatMessageStatus.failed,
          safeFailureMessage:
              'The answer could not be completed. Please try again.',
        ),
      );
      state = state.copyWith(busy: false, clearStatus: true);
    }
  }

  void _applyEvent(String placeholderId, ChatStreamEvent event) {
    switch (event) {
      case ChatStatusEvent(:final value):
        state = state.copyWith(status: value);
        break;
      case ChatDeltaEvent(:final text):
        _replaceAssistant(
          placeholderId,
          (message) => message.copyWith(
            content: '${message.content}$text',
            status: ChatMessageStatus.streaming,
          ),
        );
        break;
      case ChatCitationEvent(:final citation):
        _replaceAssistant(
          placeholderId,
          (message) => message.copyWith(
            citations: <Citation>[...message.citations, citation],
          ),
        );
        break;
      case ChatDoneEvent(:final messageId, :final groundingStatus):
        _replaceAssistant(
          placeholderId,
          (message) => message.copyWith(
            id: messageId,
            groundingStatus: groundingStatus,
            status: groundingStatus == GroundingStatus.grounded
                ? ChatMessageStatus.complete
                : ChatMessageStatus.refused,
          ),
        );
        state = state.copyWith(busy: false, clearStatus: true);
        break;
      case ChatFailureEvent(:final safeMessage):
        _replaceAssistant(
          placeholderId,
          (message) => message.copyWith(
            status: ChatMessageStatus.failed,
            safeFailureMessage: safeMessage,
          ),
        );
        state = state.copyWith(busy: false, clearStatus: true);
        break;
    }
  }

  void _replaceAssistant(String id, ChatMessage Function(ChatMessage) update) {
    state = state.copyWith(
      messages: state.messages
          .map((message) => message.id == id ? update(message) : message)
          .toList(growable: false),
    );
  }
}
