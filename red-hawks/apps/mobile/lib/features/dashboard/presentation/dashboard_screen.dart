import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/domain/models.dart';
import '../../../shared/presentation/async_value_view.dart';
import '../../authentication/application/authentication_controller.dart';
import '../../notifications/application/notification_controller.dart';
import '../data/dashboard_repository.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(dashboardProvider);
    final session = ref.watch(authenticationControllerProvider).value;
    final firstName =
        session?.user.displayName.trim().split(' ').first ?? 'Student';
    final unread = ref.watch(unreadNotificationCountProvider).value ?? 0;
    return Scaffold(
      appBar: AppBar(
        title: Text('Hi, $firstName'),
        actions: <Widget>[
          Badge(
            isLabelVisible: unread > 0,
            label: Text('$unread'),
            child: IconButton(
              tooltip: 'Notifications',
              onPressed: () => context.push('/notifications'),
              icon: const Icon(Icons.notifications_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(dashboardProvider.future),
        child: AsyncValueView<DashboardData>(
          value: dashboard,
          onRetry: () => ref.invalidate(dashboardProvider),
          data: (data) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: <Widget>[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        data.termName,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text('Week ${data.weekNumber} of ${data.totalWeeks}'),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: data.totalWeeks == 0
                            ? 0
                            : data.weekNumber / data.totalWeeks,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _SectionTitle(
                title: 'Coming up',
                action: TextButton(
                  onPressed: () => context.go('/calendar'),
                  child: const Text('View calendar'),
                ),
              ),
              if (data.upcoming.isEmpty)
                const _CompactEmpty(
                  message: 'No upcoming deadlines in this window.',
                )
              else
                ...data.upcoming.map((item) => _DashboardItemTile(item: item)),
              const SizedBox(height: 20),
              const _SectionTitle(title: 'This week'),
              if (data.weeklyPlan.isEmpty)
                const _CompactEmpty(message: 'Your weekly plan is clear.')
              else
                ...data.weeklyPlan.map(
                  (item) => _DashboardItemTile(item: item),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.action});
  final String title;
  final Widget? action;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: <Widget>[
      Flexible(
        child: Text(title, style: Theme.of(context).textTheme.titleLarge),
      ),
      ?action,
    ],
  );
}

class _DashboardItemTile extends StatelessWidget {
  const _DashboardItemTile({required this.item});
  final DashboardItem item;

  @override
  Widget build(BuildContext context) {
    final when = item.startsAt ?? item.date;
    final subtitle = <String>[
      item.courseCode,
      if (when != null) DateFormat.MMMd().add_jm().format(when.toLocal()),
      if (item.timeKind == AcademicTimeKind.timeTbd) 'Time TBD',
      if (item.subtitle != null) item.subtitle!,
    ].join(' • ');
    return Card(
      child: ListTile(
        leading: Icon(_icon(item.kind)),
        title: Text(item.title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: item.route == null ? null : () => context.push(item.route!),
      ),
    );
  }

  IconData _icon(DashboardItemKind kind) => switch (kind) {
    DashboardItemKind.assignment => Icons.assignment_outlined,
    DashboardItemKind.exam => Icons.quiz_outlined,
    DashboardItemKind.event => Icons.event_outlined,
    DashboardItemKind.studyBlock => Icons.timer_outlined,
    DashboardItemKind.announcement => Icons.campaign_outlined,
  };
}

class _CompactEmpty extends StatelessWidget {
  const _CompactEmpty({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 20),
    child: Text(message, textAlign: TextAlign.center),
  );
}
