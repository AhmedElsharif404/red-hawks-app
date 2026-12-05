import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/domain/models.dart';
import '../../../shared/presentation/async_value_view.dart';
import '../data/assignment_repository.dart';

class AssignmentScreen extends ConsumerWidget {
  const AssignmentScreen({this.courseId, super.key});
  final String? courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = assignmentsProvider(courseId);
    final assignments = ref.watch(provider);
    return Scaffold(
      appBar: AppBar(title: const Text('Assignments')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(provider.future),
        child: AsyncValueView<List<Assignment>>(
          value: assignments,
          onRetry: () => ref.invalidate(provider),
          data: (items) => items.isEmpty
              ? const EmptyState(
                  icon: Icons.assignment_turned_in_outlined,
                  title: 'No assignments',
                  message:
                      'Assignments confirmed from your courses and syllabi will appear here.',
                )
              : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Card(
                      child: CheckboxListTile(
                        value: item.completed,
                        title: Text(item.title),
                        subtitle: Text(
                          '${item.courseCode} • ${_dueText(item)}',
                        ),
                        secondary: const Icon(Icons.assignment_outlined),
                        onChanged: (value) async {
                          if (value == null) return;
                          try {
                            await ref
                                .read(assignmentRepositoryProvider)
                                .setCompleted(item, value);
                            ref.invalidate(provider);
                          } on Object {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'The assignment could not be updated. Refresh and try again.',
                                  ),
                                ),
                              );
                            }
                          }
                        },
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

String _dueText(Assignment item) {
  if (item.dueAt != null) {
    return DateFormat.yMMMd().add_jm().format(item.dueAt!.toLocal());
  }
  if (item.dueDate != null) {
    return '${DateFormat.yMMMd().format(item.dueDate!)}${item.dueTimeKind == AcademicTimeKind.timeTbd ? ' • Time TBD' : ''}';
  }
  return 'No due date';
}
