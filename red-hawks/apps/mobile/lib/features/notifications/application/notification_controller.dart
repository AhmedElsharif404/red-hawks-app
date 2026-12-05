import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/domain/models.dart';
import '../data/notification_repository.dart';

final notificationsProvider =
    FutureProvider.autoDispose<List<NotificationItem>>(
      (ref) => ref.watch(notificationRepositoryProvider).list(),
    );

final unreadNotificationCountProvider = FutureProvider<int>(
  (ref) => ref.watch(notificationRepositoryProvider).unreadCount(),
);
