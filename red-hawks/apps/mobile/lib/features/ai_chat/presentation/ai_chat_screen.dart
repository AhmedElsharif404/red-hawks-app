import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/domain/models.dart';
import '../../courses/data/course_repository.dart';
import '../application/ai_chat_controller.dart';

class AiChatScreen extends ConsumerStatefulWidget {
  const AiChatScreen({super.key});
  @override
  ConsumerState<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends ConsumerState<AiChatScreen> {
  final _message = TextEditingController();
  final _scroll = ScrollController();
  bool _readRoute = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_readRoute) return;
    _readRoute = true;
    final courseId = GoRouterState.of(context).uri.queryParameters['courseId'];
    if (courseId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(aiChatControllerProvider.notifier).selectCourse(courseId);
      });
    }
  }

  @override
  void dispose() {
    _message.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chat = ref.watch(aiChatControllerProvider);
    final courses = ref.watch(coursesProvider);
    ref.listen(aiChatControllerProvider, (previous, next) {
      final previousContent = previous == null || previous.messages.isEmpty
          ? null
          : previous.messages.last.content;
      final nextContent = next.messages.isEmpty
          ? null
          : next.messages.last.content;
      if (previous?.messages.length != next.messages.length ||
          previousContent != nextContent) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_scroll.hasClients) {
            _scroll.animateTo(
              _scroll.position.maxScrollExtent,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
            );
          }
        });
      }
    });
    return Scaffold(
      appBar: AppBar(title: const Text('Ask Your Syllabus')),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: courses.when(
                data: (items) => DropdownButtonFormField<String>(
                  isExpanded: true,
                  initialValue: items.any((item) => item.id == chat.courseId)
                      ? chat.courseId
                      : null,
                  decoration: const InputDecoration(
                    labelText: 'Course',
                    prefixIcon: Icon(Icons.menu_book_outlined),
                  ),
                  items: items
                      .map(
                        (course) => DropdownMenuItem(
                          value: course.id,
                          child: Text(
                            '${course.code} — ${course.title}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(growable: false),
                  onChanged: chat.busy
                      ? null
                      : (value) {
                          if (value != null) {
                            ref
                                .read(aiChatControllerProvider.notifier)
                                .selectCourse(value);
                          }
                        },
                ),
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => const Text('Courses could not be loaded.'),
              ),
            ),
            Expanded(
              child: chat.messages.isEmpty
                  ? _Welcome(courseSelected: chat.courseId != null)
                  : ListView.builder(
                      controller: _scroll,
                      padding: const EdgeInsets.all(16),
                      itemCount: chat.messages.length,
                      itemBuilder: (context, index) =>
                          _MessageBubble(message: chat.messages[index]),
                    ),
            ),
            if (chat.status != null)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Row(
                  children: <Widget>[
                    const SizedBox.square(
                      dimension: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        chat.status!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      controller: _message,
                      minLines: 1,
                      maxLines: 5,
                      maxLength: 2000,
                      enabled: !chat.busy && chat.courseId != null,
                      decoration: const InputDecoration(
                        hintText: 'Ask about dates, grading, or office hours…',
                        counterText: '',
                      ),
                      onSubmitted: (_) async {
                        await _send(chat);
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    tooltip: 'Send question',
                    onPressed: chat.busy || chat.courseId == null
                        ? null
                        : () async => _send(chat),
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _send(AiChatState chat) async {
    final text = _message.text;
    if (text.trim().isEmpty || chat.busy || chat.courseId == null) return;
    _message.clear();
    await ref.read(aiChatControllerProvider.notifier).ask(text);
  }
}

class _Welcome extends StatelessWidget {
  const _Welcome({required this.courseSelected});
  final bool courseSelected;
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.auto_awesome_rounded,
            size: 56,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text(
            'Answers grounded in your syllabus',
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            courseSelected
                ? 'Try “When is Exam 2?” or “What is the late-work policy?”'
                : 'Choose a course to begin.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Always verify important dates using the cited page. If the syllabus does not support an answer, Red Hawks will say so.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});
  final ChatMessage message;
  @override
  Widget build(BuildContext context) {
    final user = message.role == ChatMessageRole.user;
    final scheme = Theme.of(context).colorScheme;
    final content =
        message.safeFailureMessage ??
        (message.content.isEmpty ? '…' : message.content);
    return Align(
      alignment: user ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 520),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: user ? scheme.primary : scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              content,
              style: TextStyle(
                color: user ? scheme.onPrimary : scheme.onSurface,
              ),
            ),
            if (!user &&
                message.groundingStatus ==
                    GroundingStatus.insufficientEvidence) ...<Widget>[
              const SizedBox(height: 10),
              const Text(
                'The syllabus did not contain enough evidence for a reliable answer.',
              ),
            ],
            if (message.citations.isNotEmpty) ...<Widget>[
              const Divider(),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: message.citations
                    .map(
                      (citation) => ActionChip(
                        avatar: const Icon(
                          Icons.description_outlined,
                          size: 16,
                        ),
                        label: Text('${citation.label} • p. ${citation.page}'),
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Syllabus citation'),
                            content: Text(
                              '${citation.label}, page ${citation.page}. Open the authorized document viewer from the course to verify the passage.',
                            ),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Close'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(growable: false),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
