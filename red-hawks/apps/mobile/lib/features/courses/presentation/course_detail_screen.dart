import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/domain/models.dart';
import '../../../shared/presentation/async_value_view.dart';
import '../data/course_repository.dart';

class CourseDetailScreen extends ConsumerWidget {
  const CourseDetailScreen({required this.courseId, super.key});
  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final course = ref.watch(courseDetailProvider(courseId));
    return Scaffold(
      appBar: AppBar(title: const Text('Course')),
      body: AsyncValueView<CourseDetail>(
        value: course,
        onRetry: () => ref.invalidate(courseDetailProvider(courseId)),
        data: (data) => ListView(
          padding: const EdgeInsets.all(16),
          children: <Widget>[
            Text(
              '${data.course.code} • ${data.course.section}',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 6),
            Text(
              data.course.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            if (data.course.instructorName != null)
              Text(data.course.instructorName!),
            if (data.description != null) ...<Widget>[
              const SizedBox(height: 16),
              Text(data.description!),
            ],
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: <Widget>[
                FilledButton.icon(
                  onPressed: () =>
                      context.push('/courses/$courseId/syllabus-upload'),
                  icon: const Icon(Icons.upload_file_rounded),
                  label: const Text('Upload syllabus'),
                ),
                OutlinedButton.icon(
                  onPressed: data.currentSyllabusId == null
                      ? null
                      : () => context.push('/ask?courseId=$courseId'),
                  icon: const Icon(Icons.auto_awesome_rounded),
                  label: const Text('Ask syllabus'),
                ),
                OutlinedButton.icon(
                  onPressed: () =>
                      context.push('/assignments?courseId=$courseId'),
                  icon: const Icon(Icons.assignment_outlined),
                  label: const Text('Assignments'),
                ),
              ],
            ),
            if (data.officeHoursSummary != null) ...<Widget>[
              const SizedBox(height: 24),
              Text(
                'Office hours',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.schedule_rounded),
                title: Text(data.officeHoursSummary!),
              ),
            ],
            const SizedBox(height: 20),
            Text(
              'Upcoming assignments',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (data.assignments.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No assignments published.'),
              )
            else
              ...data.assignments
                  .take(5)
                  .map((item) => _AssignmentTile(item: item)),
            const SizedBox(height: 20),
            Text('Exams', style: Theme.of(context).textTheme.titleLarge),
            if (data.exams.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No exams published.'),
              )
            else
              ...data.exams.map((item) => _ExamTile(item: item)),
          ],
        ),
      ),
    );
  }
}

class _AssignmentTile extends StatelessWidget {
  const _AssignmentTile({required this.item});
  final Assignment item;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(
      item.completed ? Icons.check_circle_rounded : Icons.assignment_outlined,
    ),
    title: Text(item.title),
    subtitle: Text(_when(item.dueAt, item.dueDate, item.dueTimeKind)),
  );
}

class _ExamTile extends StatelessWidget {
  const _ExamTile({required this.item});
  final Exam item;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: const Icon(Icons.quiz_outlined),
    title: Text(item.title),
    subtitle: Text(_when(item.startsAt, item.examDate, item.scheduleKind)),
  );
}

String _when(DateTime? instant, DateTime? date, AcademicTimeKind kind) {
  if (instant != null) {
    return DateFormat.yMMMd().add_jm().format(instant.toLocal());
  }
  if (date != null) {
    return '${DateFormat.yMMMd().format(date)}${kind == AcademicTimeKind.timeTbd ? ' • Time TBD' : ''}';
  }
  return 'Not scheduled';
}
