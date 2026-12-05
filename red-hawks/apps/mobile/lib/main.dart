import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/red_hawks_app.dart';
import 'core/config/app_config.dart';
import 'core/network/api_client.dart';
import 'core/storage/preferences.dart';
import 'demo/demo_environment.dart';
import 'features/authentication/data/authentication_repository.dart';
import 'features/notifications/data/notification_repository.dart';
import 'features/syllabus/data/syllabus_repository.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  final config = AppConfig.fromEnvironment();
  await Firebase.initializeApp(options: config.firebaseOptions);
  // No FERPA data is processed in the background isolate. The authenticated
  // app fetches content using the opaque notification ID after launch.
}

Future<void> main() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      final config = AppConfig.fromEnvironment();
      final preferences = await SharedPreferences.getInstance();
      if (!config.isDemo) {
        await Firebase.initializeApp(options: config.firebaseOptions);
        FirebaseMessaging.onBackgroundMessage(
          firebaseMessagingBackgroundHandler,
        );
      }

      final overrides = [
        appConfigProvider.overrideWithValue(config),
        sharedPreferencesProvider.overrideWithValue(preferences),
      ];
      if (config.isDemo) {
        final demo = DemoEnvironment();
        overrides.addAll([
          apiClientProvider.overrideWithValue(demo.api),
          authenticationRepositoryProvider.overrideWithValue(
            demo.authentication,
          ),
          notificationRepositoryProvider.overrideWithValue(demo.notifications),
          syllabusRepositoryProvider.overrideWithValue(demo.syllabus),
        ]);
      }

      runApp(ProviderScope(overrides: overrides, child: const RedHawksApp()));
    },
    (error, stackTrace) {
      // Production telemetry adapter records a redacted fatal event. Never print
      // tokens, request bodies, chat text, grades, or document names.
      FlutterError.reportError(
        FlutterErrorDetails(exception: error, stack: stackTrace),
      );
    },
  );
}
