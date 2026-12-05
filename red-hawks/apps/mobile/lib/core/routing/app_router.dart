import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/app_shell.dart';
import '../../features/ai_chat/presentation/ai_chat_screen.dart';
import '../../features/assignments/presentation/assignment_screen.dart';
import '../../features/authentication/application/authentication_controller.dart';
import '../../features/authentication/presentation/sign_in_screen.dart';
import '../../features/authentication/presentation/splash_screen.dart';
import '../../features/calendar/presentation/calendar_screen.dart';
import '../../features/courses/presentation/course_detail_screen.dart';
import '../../features/courses/presentation/course_list_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/notifications/presentation/notification_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/syllabus/presentation/syllabus_review_screen.dart';
import '../../features/syllabus/presentation/syllabus_upload_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authenticationControllerProvider);
  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final path = state.uri.path;
      if (auth.isLoading) return path == '/splash' ? null : '/splash';
      final signedIn = auth.value != null;
      if (!signedIn) return path == '/sign-in' ? null : '/sign-in';
      if (path == '/sign-in' || path == '/splash') return '/home';
      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => const SignInScreen(),
      ),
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
                path: '/ask',
                builder: (context, state) => const AiChatScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/settings',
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
        path: '/notifications',
        builder: (context, state) => const NotificationScreen(),
      ),
      GoRoute(
        path: '/syllabus-imports/:importId/review',
        builder: (context, state) =>
            SyllabusReviewScreen(importId: state.pathParameters['importId']!),
      ),
    ],
  );
});
