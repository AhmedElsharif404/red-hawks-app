import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../../core/network/api_client.dart';
import '../../../core/storage/preferences.dart';
import '../../../shared/domain/models.dart';

final firebaseMessagingProvider = Provider<FirebaseMessaging>(
  (ref) => FirebaseMessaging.instance,
);

final notificationRepositoryProvider = Provider<NotificationRepository>(
  (ref) => ApiNotificationRepository(
    api: ref.watch(apiClientProvider),
    messaging: ref.watch(firebaseMessagingProvider),
    preferences: ref.watch(sharedPreferencesProvider),
  ),
);

abstract interface class NotificationRepository {
  Future<List<NotificationItem>> list();
  Future<int> unreadCount();
  Future<void> markRead(String id, bool read);
  Future<bool> enablePush(String locale);
  Future<void> unregisterDevice();
}

class ApiNotificationRepository implements NotificationRepository {
  ApiNotificationRepository({
    required this._api,
    required this._messaging,
    required this._preferences,
  });

  static const _installationKey = 'notifications.installation_id';
  final ApiClient _api;
  final FirebaseMessaging _messaging;
  final SharedPreferences _preferences;

  @override
  Future<List<NotificationItem>> list() async {
    final json = await _api.getJson('notifications');
    return (json['items'] as List<Object?>? ?? const <Object?>[])
        .map((item) => NotificationItem.fromJson(item! as Map<String, Object?>))
        .toList(growable: false);
  }

  @override
  Future<int> unreadCount() async {
    final json = await _api.getJson(
      'notifications',
      query: const <String, Object?>{'status': 'unread', 'limit': 1},
    );
    return json['total'] as int? ?? 0;
  }

  @override
  Future<void> markRead(String id, bool read) => _api.putEmpty(
    'notifications/${Uri.encodeComponent(id)}/read',
    body: <String, Object?>{'read': read},
  );

  @override
  Future<bool> enablePush(String locale) async {
    final permission = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
    if (permission.authorizationStatus != AuthorizationStatus.authorized &&
        permission.authorizationStatus != AuthorizationStatus.provisional) {
      return false;
    }
    final registration = _messaging.onRegistered.first.timeout(
      const Duration(seconds: 20),
    );
    await _messaging.register();
    final token = await registration;
    final installationId = await _installationId();
    await _api.putEmpty(
      'me/device-installations/$installationId',
      body: <String, Object?>{
        'platform': defaultTargetPlatform == TargetPlatform.iOS
            ? 'ios'
            : 'android',
        'fcmToken': token,
        'locale': locale,
      },
    );
    return true;
  }

  @override
  Future<void> unregisterDevice() async {
    final installationId = _preferences.getString(_installationKey);
    if (installationId != null) {
      await _api.putEmpty(
        'me/device-installations/$installationId',
        body: const <String, Object?>{'enabled': false},
      );
    }
    await _messaging.unregister();
  }

  Future<String> _installationId() async {
    final existing = _preferences.getString(_installationKey);
    if (existing != null) return existing;
    const uuid = Uuid();
    final created = uuid.v4();
    await _preferences.setString(_installationKey, created);
    return created;
  }
}
