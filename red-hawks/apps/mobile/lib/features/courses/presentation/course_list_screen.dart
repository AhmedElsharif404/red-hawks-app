import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/domain/models.dart';
import '../../../shared/presentation/async_value_view.dart';
import '../data/course_repository.dart';

class CourseListScreen extends ConsumerWidget {
  const CourseListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Courses')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(coursesProvider.future),
        child: AsyncValueView<List<CourseSummary>>(
          value: courses,
          onRetry: () => ref.invalidate(coursesProvider),
          data: (items) => items.isEmpty
              ? const EmptyState(
                  icon: Icons.menu_book_outlined,
                  title: 'No active courses',
                  message:
                      'Your enrolled courses will appear here after the term is synchronized.',
                )
              : ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) =>
                      _CourseCard(course: items[index]),
                ),
        ),
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({required this.course});
  final CourseSummary course;
  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => context.push('/courses/${course.id}'),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    '${course.code} • ${course.section}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
            const SizedBox(height: 6),
            Text(course.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              '${course.termName}${course.instructorName == null ? '' : ' • ${course.instructorName}'}',
            ),
            if (course.nextItemTitle != null) ...<Widget>[
              const Divider(height: 28),
              Text(
                'Next: ${course.nextItemTitle}${course.nextItemAt == null ? '' : ' • ${DateFormat.MMMd().add_jm().format(course.nextItemAt!.toLocal())}'}',
              ),
            ],
          ],
        ),
      ),
    ),
  );
}
