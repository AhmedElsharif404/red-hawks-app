import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/domain/models.dart';
import '../../../shared/presentation/async_value_view.dart';
import '../application/notification_controller.dart';
import '../data/notification_repository.dart';

class NotificationScreen extends ConsumerWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifications = ref.watch(notificationsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(notificationsProvider.future),
        child: AsyncValueView<List<NotificationItem>>(
          value: notifications,
          onRetry: () => ref.invalidate(notificationsProvider),
          data: (items) => items.isEmpty
              ? const EmptyState(
                  icon: Icons.notifications_none_rounded,
                  title: 'You are all caught up',
                  message:
                      'Important reminders will appear here without exposing private course details on your lock screen.',
                )
              : ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const Divider(),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return ListTile(
                      leading: Icon(
                        item.readAt == null
                            ? Icons.notifications_active_rounded
                            : Icons.notifications_outlined,
                      ),
                      title: Text(
                        item.title,
                        style: TextStyle(
                          fontWeight: item.readAt == null
                              ? FontWeight.w700
                              : FontWeight.normal,
                        ),
                      ),
                      subtitle: Text(
                        '${item.body}\n${DateFormat.MMMd().add_jm().format(item.createdAt.toLocal())}',
                      ),
                      isThreeLine: true,
                      onTap: () async {
                        if (item.readAt == null) {
                          await ref
                              .read(notificationRepositoryProvider)
                              .markRead(item.id, true);
                          ref.invalidate(notificationsProvider);
                          ref.invalidate(unreadNotificationCountProvider);
                        }
                        if (item.deepLinkPath != null && context.mounted) {
                          await context.push(item.deepLinkPath!);
                        }
                      },
                    );
                  },
                ),
        ),
      ),
    );
  }
}
