import 'dart:async';

import 'package:dio/dio.dart';

import '../core/network/api_client.dart';
import '../features/authentication/data/authentication_repository.dart';
import '../features/notifications/data/notification_repository.dart';
import '../features/syllabus/data/syllabus_repository.dart';
import '../shared/domain/models.dart';

class DemoEnvironment {
  DemoEnvironment()
    : api = DemoApiClient(),
      authentication = DemoAuthenticationRepository(),
      notifications = DemoNotificationRepository(),
      syllabus = DemoSyllabusRepository();

  final DemoApiClient api;
  final DemoAuthenticationRepository authentication;
  final DemoNotificationRepository notifications;
  final DemoSyllabusRepository syllabus;
}

class DemoAuthenticationRepository implements AuthenticationRepository {
  bool _signedIn = false;

  AuthSession get _session => AuthSession(
    user: const AppUser(
      id: '00000000-0000-0000-0000-000000000101',
      tenantId: '00000000-0000-0000-0000-000000000001',
      displayName: 'Demo Student',
      email: 'demo.student@example.invalid',
      preferredLocale: 'en',
      timeZone: 'America/New_York',
      roles: <String>['student'],
    ),
    accessTokenExpiresAt: DateTime.now().toUtc().add(const Duration(hours: 8)),
  );

  @override
  Future<AuthSession?> restore() async => _signedIn ? _session : null;

  @override
  Future<AuthSession> signIn({required bool preferGoogle}) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _signedIn = true;
    return _session;
  }

  @override
  Future<void> signOut() async => _signedIn = false;
}

class DemoApiClient implements ApiClient {
  DemoApiClient() {
    final now = DateTime.now();
    _assignments = <Assignment>[
      Assignment(
        id: '00000000-0000-0000-0000-000000000301',
        courseId: cscId,
        courseCode: 'CSC 101',
        title: 'Practice Arrays',
        dueTimeKind: AcademicTimeKind.dateTime,
        dueAt: now.add(const Duration(days: 2, hours: 5)),
        estimatedMinutes: 60,
        priority: 'important',
      ),
      Assignment(
        id: '00000000-0000-0000-0000-000000000302',
        courseId: matId,
        courseCode: 'MAT 201',
        title: 'Homework 6',
        dueTimeKind: AcademicTimeKind.dateTime,
        dueAt: now.add(const Duration(days: 4, hours: 8)),
        estimatedMinutes: 90,
      ),
    ];
    _events = <CalendarEvent>[
      CalendarEvent(
        id: '00000000-0000-0000-0000-000000000401',
        title: 'CSC 101 Exam 2',
        eventType: 'exam',
        timeKind: AcademicTimeKind.timeTbd,
        startsOn: DateTime(now.year, now.month, now.day + 3),
        courseId: cscId,
        courseCode: 'CSC 101',
        location: 'Room B-123',
      ),
      CalendarEvent(
        id: '00000000-0000-0000-0000-000000000402',
        title: 'Homework 6 due',
        eventType: 'assignment',
        timeKind: AcademicTimeKind.dateTime,
        startsAt: now.add(const Duration(days: 4, hours: 8)),
        courseId: matId,
        courseCode: 'MAT 201',
      ),
    ];
  }

  static const cscId = '00000000-0000-0000-0000-000000000201';
  static const matId = '00000000-0000-0000-0000-000000000202';

  late List<Assignment> _assignments;
  late List<CalendarEvent> _events;
  UserPreferences _preferences = const UserPreferences(
    preferredLocale: 'en',
    timeZone: 'America/New_York',
    notifications: NotificationPreferences(),
  );
  var _sequence = 0;

  List<CourseSummary> get _courses {
    final now = DateTime.now();
    return <CourseSummary>[
      CourseSummary(
        id: cscId,
        code: 'CSC 101',
        section: 'A1',
        title: 'Introduction to Computer Science',
        termName: 'Fall 2026',
        status: 'active',
        instructorName: 'Prof. Smith',
        nextItemTitle: 'Exam 2',
        nextItemDate: now.add(const Duration(days: 3)),
        nextItemTimeKind: AcademicTimeKind.timeTbd,
      ),
      CourseSummary(
        id: matId,
        code: 'MAT 201',
        section: 'B3',
        title: 'Calculus I',
        termName: 'Fall 2026',
        status: 'active',
        instructorName: 'Prof. Johnson',
        nextItemTitle: 'Homework 6',
        nextItemAt: now.add(const Duration(days: 4, hours: 8)),
      ),
    ];
  }

  @override
  Future<Map<String, Object?>> getJson(
    String path, {
    Map<String, Object?>? query,
    Options? options,
  }) async {
    await _latency();
    if (path == 'dashboard') return _dashboard().toJson();
    if (path == 'courses') {
      return <String, Object?>{
        'items': _courses.map((item) => item.toJson()).toList(),
      };
    }
    if (path == 'assignments') return _assignmentPage();
    if (path.startsWith('courses/') && path.endsWith('/assignments')) {
      return _assignmentPage(path.split('/')[1]);
    }
    if (path.startsWith('courses/')) {
      return _courseDetail(path.split('/')[1]).toJson();
    }
    if (path == 'calendar/events') {
      return <String, Object?>{
        'items': _events.map((item) => item.toJson()).toList(),
      };
    }
    if (path == 'me/preferences') return _preferences.toJson();
    throw StateError('Unsupported demo GET path: $path');
  }

  @override
  Future<Map<String, Object?>> postJson(
    String path, {
    Object? body,
    Map<String, Object?>? query,
    Options? options,
  }) async {
    await _latency();
    if (path == 'calendar/events') {
      final command = Map<String, Object?>.from(body! as Map);
      final date = DateTime.parse(command['startsOn']! as String);
      final event = CalendarEvent(
        id: 'demo-event-${++_sequence}',
        title: command['title']! as String,
        eventType: command['eventType']! as String,
        timeKind: AcademicTimeKind.dateOnly,
        startsOn: date,
        endsOn: date,
      );
      _events = <CalendarEvent>[..._events, event];
      return event.toJson();
    }
    if (path.endsWith('/chat-sessions')) {
      return ChatSession(
        id: 'demo-session-${++_sequence}',
        courseId: path.split('/')[1],
        title: 'Demo syllabus questions',
        createdAt: DateTime.now().toUtc(),
      ).toJson();
    }
    if (path.contains('/messages')) {
      return <String, Object?>{'messageId': 'demo-message-${++_sequence}'};
    }
    if (path == 'me/deletion-requests') return <String, Object?>{};
    throw StateError('Unsupported demo POST path: $path');
  }

  @override
  Future<Map<String, Object?>> putJson(
    String path, {
    Object? body,
    Options? options,
  }) async {
    await _latency();
    if (path == 'me/preferences') {
      _preferences = UserPreferences.fromJson(
        Map<String, Object?>.from(body! as Map),
      );
      return _preferences.toJson();
    }
    throw StateError('Unsupported demo PUT path: $path');
  }

  @override
  Future<Map<String, Object?>> patchJson(
    String path, {
    Object? body,
    Options? options,
  }) => throw StateError('Unsupported demo PATCH path: $path');

  @override
  Future<void> putEmpty(String path, {Object? body, Options? options}) async {
    await _latency();
    if (path.startsWith('assignments/') && path.endsWith('/completion')) {
      final id = path.split('/')[1];
      final completed = (body! as Map)['completed']! as bool;
      _assignments = _assignments
          .map(
            (item) =>
                item.id == id ? item.copyWith(completed: completed) : item,
          )
          .toList(growable: false);
      return;
    }
    throw StateError('Unsupported demo PUT-empty path: $path');
  }

  @override
  Stream<SseEvent> stream(String path, {Map<String, Object?>? query}) async* {
    if (!path.endsWith('/stream')) {
      throw StateError('Unsupported demo stream path: $path');
    }
    yield const SseEvent(
      event: 'status',
      id: '1',
      data: '{"value":"Searching the demo syllabus"}',
    );
    await Future<void>.delayed(const Duration(milliseconds: 250));
    yield const SseEvent(
      event: 'delta',
      id: '2',
      data:
          '{"text":"Demo answer: Exam 2 is listed for Tuesday at 10:00 AM. This response uses an isolated sample syllabus, not live university data."}',
    );
    yield const SseEvent(
      event: 'citation',
      id: '3',
      data:
          '{"citationId":"demo-citation","documentId":"demo-syllabus","page":4,"label":"Demo syllabus · page 4"}',
    );
    yield const SseEvent(
      event: 'done',
      id: '4',
      data: '{"messageId":"demo-answer","groundingStatus":"grounded"}',
    );
  }

  DashboardData _dashboard() {
    final now = DateTime.now();
    return DashboardData(
      termName: 'Fall 2026',
      weekNumber: 12,
      totalWeeks: 15,
      rangeStart: now,
      rangeEnd: now.add(const Duration(days: 7)),
      upcoming: <DashboardItem>[
        DashboardItem(
          id: 'demo-upcoming-exam',
          kind: DashboardItemKind.exam,
          title: 'Exam 2',
          courseCode: 'CSC 101',
          timeKind: AcademicTimeKind.timeTbd,
          date: now.add(const Duration(days: 3)),
          route: '/courses/$cscId',
        ),
        DashboardItem(
          id: 'demo-upcoming-homework',
          kind: DashboardItemKind.assignment,
          title: 'Homework 6',
          courseCode: 'MAT 201',
          timeKind: AcademicTimeKind.dateTime,
          startsAt: now.add(const Duration(days: 4, hours: 8)),
          route: '/assignments?courseId=$matId',
        ),
      ],
      weeklyPlan: <DashboardItem>[
        DashboardItem(
          id: 'demo-study-block',
          kind: DashboardItemKind.studyBlock,
          title: 'Review array functions',
          courseCode: 'CSC 101',
          timeKind: AcademicTimeKind.dateTime,
          startsAt: now.add(const Duration(days: 1, hours: 3)),
          subtitle: '1 hour study block',
        ),
      ],
    );
  }

  Map<String, Object?> _assignmentPage([String? courseId]) => <String, Object?>{
    'items': _assignments
        .where((item) => courseId == null || item.courseId == courseId)
        .map((item) => item.toJson())
        .toList(),
  };

  CourseDetail _courseDetail(String id) {
    final course = _courses.firstWhere((item) => item.id == id);
    final now = DateTime.now();
    return CourseDetail(
      course: course,
      description: id == cscId
          ? 'Programming fundamentals, arrays, functions, and problem solving.'
          : 'Limits, derivatives, applications, and mathematical modeling.',
      officeHoursSummary: id == cscId
          ? 'Tue & Thu after class · Room B-123'
          : 'Wednesday 2:00–4:00 PM · Room E-210',
      meetingSummary: 'Tue & Thu · 2:00–3:30 PM',
      currentSyllabusId: 'demo-syllabus-$id',
      assignments: _assignments.where((item) => item.courseId == id).toList(),
      exams: id == cscId
          ? <Exam>[
              Exam(
                id: '00000000-0000-0000-0000-000000000501',
                courseId: id,
                courseCode: 'CSC 101',
                title: 'Exam 2',
                examType: 'midterm',
                scheduleKind: AcademicTimeKind.timeTbd,
                examDate: now.add(const Duration(days: 3)),
                sourceCitationLabel: 'Demo syllabus · page 4',
              ),
            ]
          : const <Exam>[],
    );
  }

  Future<void> _latency() =>
      Future<void>.delayed(const Duration(milliseconds: 180));
}

class DemoNotificationRepository implements NotificationRepository {
  final List<NotificationItem> _items = <NotificationItem>[
    NotificationItem(
      id: 'demo-notification-1',
      category: 'exam',
      title: 'CSC 101 Exam 2',
      body: 'A course deadline is coming up.',
      createdAt: DateTime.now().toUtc(),
      deepLinkPath: '/courses/${DemoApiClient.cscId}',
    ),
    NotificationItem(
      id: 'demo-notification-2',
      category: 'assignment',
      title: 'MAT 201 Homework 6',
      body: 'An assignment reminder is ready.',
      createdAt: DateTime.now().toUtc().subtract(const Duration(hours: 3)),
    ),
  ];

  @override
  Future<List<NotificationItem>> list() async => List.unmodifiable(_items);

  @override
  Future<int> unreadCount() async =>
      _items.where((item) => item.readAt == null).length;

  @override
  Future<void> markRead(String id, bool read) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _items[index] = _items[index].copyWith(
        readAt: read ? DateTime.now().toUtc() : null,
      );
    }
  }

  @override
  Future<bool> enablePush(String locale) async => true;

  @override
  Future<void> unregisterDevice() async {}
}

class DemoSyllabusRepository implements SyllabusRepository {
  @override
  Future<StartedImport> upload({
    required String courseId,
    required SyllabusFile file,
  }) async {
    if (!file.name.toLowerCase().endsWith('.pdf')) {
      throw const FormatException('Only PDF syllabi are supported.');
    }
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const StartedImport(
      importId: 'demo-import',
      sha256Hex: 'demo-mode-no-live-document-hash',
    );
  }

  @override
  Future<SyllabusImportStatus> status(String importId) async =>
      const SyllabusImportStatus(
        importId: 'demo-import',
        state: ImportState.awaitingReview,
        progressPercent: 100,
        safeMessage: 'Demo extraction is ready for review.',
      );

  @override
  Future<List<ReviewFact>> review(String importId) async => const <ReviewFact>[
    ReviewFact(
      id: 'demo-fact-exam',
      factType: 'exam',
      label: 'Exam 2 · Tuesday at 10:00 AM',
      value: <String, Object?>{'date': '2026-11-10', 'time': '10:00 AM'},
      confidence: 0.97,
      sourcePageStart: 4,
      sourcePageEnd: 4,
      reviewStatus: 'pending',
    ),
    ReviewFact(
      id: 'demo-fact-office-hours',
      factType: 'office_hours',
      label: 'Office hours · Tue & Thu after class',
      value: <String, Object?>{'location': 'Room B-123'},
      confidence: 0.93,
      sourcePageStart: 1,
      sourcePageEnd: 1,
      reviewStatus: 'pending',
    ),
  ];

  @override
  Future<void> confirm(
    String importId,
    Iterable<String> selectedFactIds,
  ) async {}
}
