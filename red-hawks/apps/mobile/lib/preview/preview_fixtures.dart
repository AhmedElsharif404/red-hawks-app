import 'package:dio/dio.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/auth/token_store.dart';
import '../core/config/app_config.dart';
import '../core/network/api_client.dart';
import '../core/network/api_exception.dart';
import '../core/routing/app_router.dart';
import '../core/storage/preferences.dart';
import '../features/authentication/data/authentication_repository.dart';
import '../features/authentication/data/hosted_identity_service.dart';
import '../features/notifications/data/notification_repository.dart';
import '../shared/domain/models.dart';
import 'preview_index_screen.dart';

// Preview-only synthetic data. The production entry point never imports this.

const previewEmail = 'student@example.edu';
const previewIndexPath = '/preview';

const previewUser = AppUser(
  id: 'preview-student',
  tenantId: 'preview-tenant',
  displayName: 'Alex Rivera',
  email: previewEmail,
  preferredLocale: 'en',
  timeZone: 'America/New_York',
);

AuthSession previewSession() => AuthSession(
  user: previewUser,
  accessTokenExpiresAt: DateTime.now().add(const Duration(hours: 1)),
);

final previewConfig = AppConfig(
  environment: AppEnvironment.development,
  apiBaseUri: Uri.parse('https://api.example.test/api/v1'),
  entraIssuer: 'https://login.example.test/preview/v2.0',
  entraClientId: 'preview-client',
  redirectUri: 'edu.example.preview:/oauth2redirect',
  postLogoutRedirectUri: 'edu.example.preview:/logout',
  apiScope: 'api://preview/access',
  firebaseProjectId: 'preview',
  firebaseMessagingSenderId: 'preview',
  firebaseStorageBucket: 'preview',
  firebaseAndroidAppId: 'preview',
  firebaseIosAppId: 'preview',
  firebaseAndroidApiKey: 'preview',
  firebaseIosApiKey: 'preview',
  firebaseIosBundleId: 'preview',
);

/// What the simulated hosted sign-in page does when a provider flow starts.
enum PreviewSignInOutcome {
  success,
  cancel,
  failure;

  static PreviewSignInOutcome parse(String? value) => values.firstWhere(
    (outcome) => outcome.name == value,
    orElse: () => success,
  );
}

/// Simulates the hosted Entra page; no identity provider is contacted.
class PreviewAuthenticationRepository implements AuthenticationRepository {
  PreviewAuthenticationRepository({
    this.signedIn = false,
    this.delay = const Duration(milliseconds: 600),
    this.outcome = PreviewSignInOutcome.success,
  });

  bool signedIn;
  Duration delay;
  PreviewSignInOutcome outcome;

  @override
  Future<AuthSession?> restore() async => signedIn ? previewSession() : null;

  @override
  Future<AuthSession> signIn({
    required bool preferGoogle,
    HostedIdentityPrompt prompt = HostedIdentityPrompt.selectAccount,
    String? loginHint,
  }) async {
    await Future<void>.delayed(delay);
    switch (outcome) {
      case PreviewSignInOutcome.cancel:
        throw const HostedFlowCancelledException();
      case PreviewSignInOutcome.failure:
        throw StateError('Simulated provider failure');
      case PreviewSignInOutcome.success:
        signedIn = true;
        return previewSession();
    }
  }

  @override
  Future<void> signOut() async => signedIn = false;
}

class PreviewHostedIdentityService implements HostedIdentityService {
  @override
  Future<IdentityCapabilities> capabilities() async =>
      const IdentityCapabilities(
        hostedRegistration: true,
        verificationResend: true,
      );

  @override
  Future<void> resendVerification(String email) async {}

  @override
  Future<void> changePendingEmail(String email) =>
      Future<void>.error(const HostedActionUnsupportedException());
}

class PreviewTokenStore implements TokenStore {
  TokenBundle? _bundle;

  @override
  Future<TokenBundle?> read() async => _bundle;

  @override
  Future<void> write(TokenBundle value) async => _bundle = value;

  @override
  Future<void> clear() async => _bundle = null;
}

class PreviewNotificationRepository implements NotificationRepository {
  PreviewNotificationRepository(this._api);

  final PreviewApiClient _api;

  @override
  Future<List<NotificationItem>> list() async => _api
      ._notifications()
      .map(NotificationItem.fromJson)
      .toList(growable: false);

  @override
  Future<int> unreadCount() async => _api._notifications().length;

  @override
  Future<void> markRead(String id, bool read) async {}

  @override
  Future<bool> enablePush(String locale) async => false;

  @override
  Future<void> unregisterDevice() async {}
}

/// Answers the app's API paths with synthetic, clearly fictional records.
class PreviewApiClient implements ApiClient {
  PreviewApiClient({DateTime? now}) : _now = now ?? DateTime.now();

  final DateTime _now;
  Map<String, Object?>? _preferences;

  DateTime _day(int offset, [int hour = 0, int minute = 0]) =>
      DateTime(_now.year, _now.month, _now.day + offset, hour, minute);
  String _at(int offset, int hour, [int minute = 0]) =>
      _day(offset, hour, minute).toUtc().toIso8601String();
  String _date(int offset) => _day(offset).toIso8601String().substring(0, 10);

  Map<String, Object?> _course(
    String id,
    String code,
    String title,
    String next,
    int offset,
  ) => <String, Object?>{
    'id': id,
    'code': code,
    'section': '01',
    'title': title,
    'termName': 'Fall 2026',
    'status': 'active',
    'instructorName': 'Prof. Example',
    'nextItemTitle': next,
    'nextItemAt': _at(offset, 23, 59),
    'nextItemTimeKind': 'date_time',
  };

  List<Map<String, Object?>> _courses() => <Map<String, Object?>>[
    _course(
      'csc-101',
      'CSC 101',
      'Principles of Computer Science',
      'Midterm',
      2,
    ),
    _course('mat-201', 'MAT 201', 'Calculus I', 'Homework 6', 4),
    _course('eng-101', 'ENG 101', 'Composition I', 'Essay draft', 6),
  ];

  Map<String, Object?> _assignment(String id, String courseId, int offset) {
    final course = _courses().firstWhere((c) => c['id'] == courseId);
    return <String, Object?>{
      'id': id,
      'courseId': courseId,
      'courseCode': course['code'],
      'title': course['nextItemTitle'],
      'dueTimeKind': 'date_time',
      'dueAt': _at(offset, 23, 59),
      'estimatedMinutes': 60,
      'etag': '"1"',
    };
  }

  List<Map<String, Object?>> _assignments([String? courseId]) =>
      <Map<String, Object?>>[
        _assignment('assignment-mat-6', 'mat-201', 4),
        _assignment('assignment-eng-1', 'eng-101', 6),
      ].where((a) => courseId == null || a['courseId'] == courseId).toList();

  List<Map<String, Object?>> _notifications() => <Map<String, Object?>>[
    <String, Object?>{
      'id': 'notification-1',
      'category': 'deadline',
      'title': 'MAT 201 Homework 6 is due soon',
      'body': 'Synthetic preview notification.',
      'createdAt': _at(0, 9),
      'deepLinkPath': '/courses/mat-201',
    },
    <String, Object?>{
      'id': 'notification-2',
      'category': 'exam',
      'title': 'CSC 101 midterm time is still TBD',
      'body': 'Synthetic preview notification.',
      'createdAt': _at(-1, 16),
      'deepLinkPath': '/courses/csc-101',
    },
  ];

  Map<String, Object?> _dashboard() => <String, Object?>{
    'termName': 'Fall 2026',
    'weekNumber': 12,
    'totalWeeks': 15,
    'rangeStart': _at(0, 0),
    'rangeEnd': _at(6, 23, 59),
    'upcoming': <Map<String, Object?>>[
      <String, Object?>{
        'id': 'upcoming-1',
        'kind': 'exam',
        'title': 'CSC 101 midterm',
        'courseCode': 'CSC 101',
        'timeKind': 'time_tbd',
        'date': _date(2),
        'route': '/courses/csc-101',
      },
      <String, Object?>{
        'id': 'upcoming-2',
        'kind': 'assignment',
        'title': 'MAT 201 Homework 6',
        'courseCode': 'MAT 201',
        'timeKind': 'date_time',
        'startsAt': _at(4, 23, 59),
        'route': '/courses/mat-201',
      },
    ],
    'weeklyPlan': <Map<String, Object?>>[
      <String, Object?>{
        'id': 'plan-1',
        'kind': 'study_block',
        'title': 'Review derivatives',
        'courseCode': 'MAT 201',
        'timeKind': 'date_time',
        'startsAt': _at(1, 15),
        'subtitle': 'Study block · 1 hour',
      },
    ],
  };

  Map<String, Object?> _courseDetail(String id) {
    final course = _courses().firstWhere(
      (c) => c['id'] == id,
      orElse: () => throw _missing('courses/$id'),
    );
    return <String, Object?>{
      'course': course,
      'description': 'Synthetic course used only by the preview.',
      'officeHoursSummary': 'Tuesdays 2:00–3:00 PM',
      'meetingSummary': 'Mondays and Wednesdays 10:00 AM',
      'currentSyllabusId': 'syllabus-$id',
      'assignments': _assignments(id),
      'exams': <Map<String, Object?>>[
        if (id == 'csc-101')
          <String, Object?>{
            'id': 'exam-csc-mid',
            'courseId': id,
            'courseCode': course['code'],
            'title': 'Midterm',
            'examType': 'midterm',
            'scheduleKind': 'time_tbd',
            'examDate': _date(2),
            'location': 'Room TBD',
          },
      ],
    };
  }

  List<Map<String, Object?>> _events() => <Map<String, Object?>>[
    for (final (index, course) in _courses().indexed)
      <String, Object?>{
        'id': 'event-${course['id']}',
        'title': '${course['code']} class',
        'eventType': 'class',
        'timeKind': 'date_time',
        'startsAt': _at(index, 10 + index * 2),
        'endsAt': _at(index, 11 + index * 2, 15),
        'courseId': course['id'],
        'courseCode': course['code'],
        'location': 'Room B-10$index',
      },
  ];

  Map<String, Object?> _preferencesJson() =>
      _preferences ??
      <String, Object?>{
        'preferredLocale': 'en',
        'timeZone': 'America/New_York',
        'notifications': <String, Object?>{
          'pushEnabled': false,
          'studyRemindersEnabled': false,
        },
        'etag': '"1"',
      };

  ApiException _missing(String path) => ApiException(
    code: 'PREVIEW_UNAVAILABLE',
    message: 'The preview has no synthetic data for $path.',
    statusCode: 501,
  );

  @override
  Future<Map<String, Object?>> getJson(
    String path, {
    Map<String, Object?>? query,
    Options? options,
  }) async {
    final segments = path.split('/');
    return switch (segments) {
      ['dashboard'] => _dashboard(),
      ['courses'] => <String, Object?>{'items': _courses()},
      ['courses', final id] => _courseDetail(id),
      ['courses', final id, 'assignments'] => <String, Object?>{
        'items': _assignments(id),
      },
      ['assignments'] => <String, Object?>{'items': _assignments()},
      ['calendar', 'events'] => <String, Object?>{'items': _events()},
      ['notifications'] => <String, Object?>{
        'items': _notifications(),
        'total': _notifications().length,
      },
      ['me', 'preferences'] => _preferencesJson(),
      _ => throw _missing(path),
    };
  }

  @override
  Future<Map<String, Object?>> putJson(
    String path, {
    Object? body,
    Options? options,
  }) async {
    if (path == 'me/preferences' && body is Map<String, Object?>) {
      return _preferences = <String, Object?>{...body, 'etag': '"2"'};
    }
    throw _missing(path);
  }

  @override
  Future<Map<String, Object?>> postJson(
    String path, {
    Object? body,
    Map<String, Object?>? query,
    Options? options,
  }) => Future<Map<String, Object?>>.error(_missing(path));

  @override
  Future<Map<String, Object?>> patchJson(
    String path, {
    Object? body,
    Options? options,
  }) => Future<Map<String, Object?>>.error(_missing(path));

  @override
  Future<void> putEmpty(String path, {Object? body, Options? options}) async {}

  @override
  Stream<SseEvent> stream(String path, {Map<String, Object?>? query}) =>
      const Stream<SseEvent>.empty();
}

/// Provider overrides that swap every live service for the synthetic ones.
List<Override> previewOverrides({
  required SharedPreferences preferences,
  required PreviewAuthenticationRepository auth,
  String initialLocation = previewIndexPath,
  PreviewApiClient? api,
}) {
  final client = api ?? PreviewApiClient();
  return <Override>[
    sharedPreferencesProvider.overrideWithValue(preferences),
    appConfigProvider.overrideWithValue(previewConfig),
    tokenStoreProvider.overrideWithValue(PreviewTokenStore()),
    apiClientProvider.overrideWithValue(client),
    authenticationRepositoryProvider.overrideWithValue(auth),
    hostedIdentityServiceProvider.overrideWithValue(
      PreviewHostedIdentityService(),
    ),
    notificationRepositoryProvider.overrideWithValue(
      PreviewNotificationRepository(client),
    ),
    appRouterProvider.overrideWith(
      (ref) => buildAppRouter(
        ref,
        initialLocation: initialLocation,
        publicPaths: const <String>{previewIndexPath},
        extraRoutes: <RouteBase>[
          GoRoute(
            path: previewIndexPath,
            builder: (context, state) => const PreviewIndexScreen(),
          ),
        ],
      ),
    ),
  ];
}
