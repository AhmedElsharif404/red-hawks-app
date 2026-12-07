import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/app_shell.dart';
import '../../features/ai_chat/presentation/ai_chat_screen.dart';
import '../../features/assignments/presentation/assignment_screen.dart';
import '../../features/authentication/application/authentication_controller.dart';
import '../../features/authentication/application/onboarding_flow_controller.dart';
import '../../features/authentication/presentation/onboarding_routes.dart';
import '../../features/authentication/presentation/splash_screen.dart';
import '../../features/calendar/presentation/calendar_screen.dart';
import '../../features/connect/presentation/connect_screen.dart';
import '../../features/courses/presentation/course_detail_screen.dart';
import '../../features/courses/presentation/course_list_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/more/presentation/more_screen.dart';
import '../../features/more/presentation/unavailable_feature_screen.dart';
import '../../features/notifications/presentation/notification_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/syllabus/presentation/syllabus_review_screen.dart';
import '../../features/syllabus/presentation/syllabus_upload_screen.dart';

/// One router for the app's lifetime; auth and onboarding changes refresh it.
final appRouterProvider = Provider<GoRouter>(buildAppRouter);

/// Builds the router; a preview may add routes and redirect-free [publicPaths].
GoRouter buildAppRouter(
  Ref ref, {
  String initialLocation = OnboardingPaths.splash,
  List<RouteBase> extraRoutes = const <RouteBase>[],
  Set<String> publicPaths = const <String>{},
}) {
  final refresh = ValueNotifier<int>(0);
  void ping() => refresh.value++;
  ref
    ..listen(authenticationControllerProvider, (_, _) => ping())
    ..listen(onboardingRedirectTrigger, (_, _) => ping());

  final router = GoRouter(
    initialLocation: initialLocation,
    refreshListenable: refresh,
    redirect: (context, state) => publicPaths.contains(state.uri.path)
        ? null
        : onboardingRedirect(
            auth: ref.read(authenticationControllerProvider),
            flow: ref.read(onboardingFlowProvider),
            location: state.uri,
          ),
    routes: appRoutes(extraRoutes: extraRoutes),
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
}

/// Every app route, plus any [extraRoutes] a preview adds.
List<RouteBase> appRoutes({
  List<RouteBase> extraRoutes = const <RouteBase>[],
}) => <RouteBase>[
  GoRoute(
    path: OnboardingPaths.splash,
    builder: (context, state) => const SplashScreen(),
  ),
  ...onboardingRoutes(),
  StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) =>
        AppShell(navigationShell: navigationShell),
    branches: <StatefulShellBranch>[
      StatefulShellBranch(
        routes: <RouteBase>[
          GoRoute(
            path: '/home',
            builder: (context, state) => const DashboardScreen(),
          ),
          // Inside the shell so notification links can push tab routes:
          // go_router 18 cannot re-push a StatefulShellRoute over a root page.
          GoRoute(
            path: '/notifications',
            builder: (context, state) => const NotificationScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: <RouteBase>[
          GoRoute(
            path: '/courses',
            builder: (context, state) => const CourseListScreen(),
            routes: <RouteBase>[
              GoRoute(
                path: ':courseId',
                builder: (context, state) => CourseDetailScreen(
                  courseId: state.pathParameters['courseId']!,
                ),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'syllabus-upload',
                    builder: (context, state) => SyllabusUploadScreen(
                      courseId: state.pathParameters['courseId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Ask Your Syllabus left the tab bar; it keeps its path here.
          GoRoute(
            path: '/ask',
            builder: (context, state) => const AiChatScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: <RouteBase>[
          GoRoute(
            path: '/calendar',
            builder: (context, state) => const CalendarScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: <RouteBase>[
          GoRoute(
            path: '/connect',
            builder: (context, state) => const ConnectScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: <RouteBase>[
          GoRoute(
            path: '/more',
            builder: (context, state) => const MoreScreen(),
            routes: <RouteBase>[
              for (final feature in UnavailableFeature.values)
                GoRoute(
                  path: feature.segment,
                  builder: (context, state) =>
                      UnavailableFeatureScreen(feature: feature),
                ),
            ],
          ),
          // Existing callers keep `/settings`; it opens under the More tab.
          GoRoute(
            path: MoreScreen.settingsPath,
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  ),
  GoRoute(
    path: '/assignments',
    builder: (context, state) =>
        AssignmentScreen(courseId: state.uri.queryParameters['courseId']),
  ),
  GoRoute(
    path: '/syllabus-imports/:importId/review',
    builder: (context, state) =>
        SyllabusReviewScreen(importId: state.pathParameters['importId']!),
  ),
  ...extraRoutes,
];
