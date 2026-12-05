import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/red_hawks_app.dart';
import 'core/config/app_config.dart';
import 'core/storage/preferences.dart';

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
      await Firebase.initializeApp(options: config.firebaseOptions);
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      runApp(
        ProviderScope(
          overrides: [
            appConfigProvider.overrideWithValue(config),
            sharedPreferencesProvider.overrideWithValue(preferences),
          ],
          child: const RedHawksApp(),
        ),
      );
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
