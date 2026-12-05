// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_AppUser', json, ($checkedConvert) {
      final val = _AppUser(
        id: $checkedConvert('id', (v) => v as String),
        tenantId: $checkedConvert('tenantId', (v) => v as String),
        displayName: $checkedConvert('displayName', (v) => v as String),
        email: $checkedConvert('email', (v) => v as String),
        preferredLocale: $checkedConvert('preferredLocale', (v) => v as String),
        timeZone: $checkedConvert('timeZone', (v) => v as String),
        roles: $checkedConvert(
          'roles',
          (v) =>
              (v as List<dynamic>?)?.map((e) => e as String).toList() ??
              const <String>[],
        ),
      );
      return val;
    });

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'id': instance.id,
  'tenantId': instance.tenantId,
  'displayName': instance.displayName,
  'email': instance.email,
  'preferredLocale': instance.preferredLocale,
  'timeZone': instance.timeZone,
  'roles': instance.roles,
};

_AuthSession _$AuthSessionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_AuthSession', json, ($checkedConvert) {
      final val = _AuthSession(
        user: $checkedConvert(
          'user',
          (v) => AppUser.fromJson(v as Map<String, dynamic>),
        ),
        accessTokenExpiresAt: $checkedConvert(
          'accessTokenExpiresAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AuthSessionToJson(_AuthSession instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'accessTokenExpiresAt': instance.accessTokenExpiresAt.toIso8601String(),
    };

_BootstrapData _$BootstrapDataFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_BootstrapData', json, ($checkedConvert) {
      final val = _BootstrapData(
        user: $checkedConvert(
          'user',
          (v) => AppUser.fromJson(v as Map<String, dynamic>),
        ),
        featureFlags: $checkedConvert(
          'featureFlags',
          (v) =>
              (v as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(k, e as bool),
              ) ??
              const <String, bool>{},
        ),
        unreadNotificationCount: $checkedConvert(
          'unreadNotificationCount',
          (v) => (v as num?)?.toInt() ?? 0,
        ),
        minimumSupportedVersion: $checkedConvert(
          'minimumSupportedVersion',
          (v) => v as String?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$BootstrapDataToJson(_BootstrapData instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'featureFlags': instance.featureFlags,
      'unreadNotificationCount': instance.unreadNotificationCount,
      'minimumSupportedVersion': instance.minimumSupportedVersion,
    };

_DashboardItem _$DashboardItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_DashboardItem', json, ($checkedConvert) {
      final val = _DashboardItem(
        id: $checkedConvert('id', (v) => v as String),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$DashboardItemKindEnumMap, v),
        ),
        title: $checkedConvert('title', (v) => v as String),
        courseCode: $checkedConvert('courseCode', (v) => v as String),
        timeKind: $checkedConvert(
          'timeKind',
          (v) => $enumDecode(_$AcademicTimeKindEnumMap, v),
        ),
        startsAt: $checkedConvert(
          'startsAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        date: $checkedConvert(
          'date',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        subtitle: $checkedConvert('subtitle', (v) => v as String?),
        route: $checkedConvert('route', (v) => v as String?),
        completed: $checkedConvert('completed', (v) => v as bool? ?? false),
      );
      return val;
    });

Map<String, dynamic> _$DashboardItemToJson(_DashboardItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': _$DashboardItemKindEnumMap[instance.kind]!,
      'title': instance.title,
      'courseCode': instance.courseCode,
      'timeKind': _$AcademicTimeKindEnumMap[instance.timeKind]!,
      'startsAt': instance.startsAt?.toIso8601String(),
      'date': instance.date?.toIso8601String(),
      'subtitle': instance.subtitle,
      'route': instance.route,
      'completed': instance.completed,
    };

const _$DashboardItemKindEnumMap = {
  DashboardItemKind.assignment: 'assignment',
  DashboardItemKind.exam: 'exam',
  DashboardItemKind.event: 'event',
  DashboardItemKind.studyBlock: 'study_block',
  DashboardItemKind.announcement: 'announcement',
};

const _$AcademicTimeKindEnumMap = {
  AcademicTimeKind.dateTime: 'date_time',
  AcademicTimeKind.dateOnly: 'date_only',
  AcademicTimeKind.timeTbd: 'time_tbd',
  AcademicTimeKind.unscheduled: 'unscheduled',
};

_DashboardData _$DashboardDataFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_DashboardData', json, ($checkedConvert) {
  final val = _DashboardData(
    termName: $checkedConvert('termName', (v) => v as String),
    weekNumber: $checkedConvert('weekNumber', (v) => (v as num).toInt()),
    totalWeeks: $checkedConvert('totalWeeks', (v) => (v as num).toInt()),
    rangeStart: $checkedConvert(
      'rangeStart',
      (v) => DateTime.parse(v as String),
    ),
    rangeEnd: $checkedConvert('rangeEnd', (v) => DateTime.parse(v as String)),
    upcoming: $checkedConvert(
      'upcoming',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => DashboardItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <DashboardItem>[],
    ),
    weeklyPlan: $checkedConvert(
      'weeklyPlan',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => DashboardItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <DashboardItem>[],
    ),
  );
  return val;
});

Map<String, dynamic> _$DashboardDataToJson(_DashboardData instance) =>
    <String, dynamic>{
      'termName': instance.termName,
      'weekNumber': instance.weekNumber,
      'totalWeeks': instance.totalWeeks,
      'rangeStart': instance.rangeStart.toIso8601String(),
      'rangeEnd': instance.rangeEnd.toIso8601String(),
      'upcoming': instance.upcoming.map((e) => e.toJson()).toList(),
      'weeklyPlan': instance.weeklyPlan.map((e) => e.toJson()).toList(),
    };

_CourseSummary _$CourseSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CourseSummary', json, ($checkedConvert) {
      final val = _CourseSummary(
        id: $checkedConvert('id', (v) => v as String),
        code: $checkedConvert('code', (v) => v as String),
        section: $checkedConvert('section', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        termName: $checkedConvert('termName', (v) => v as String),
        status: $checkedConvert('status', (v) => v as String),
        instructorName: $checkedConvert('instructorName', (v) => v as String?),
        nextItemTitle: $checkedConvert('nextItemTitle', (v) => v as String?),
        nextItemAt: $checkedConvert(
          'nextItemAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        nextItemDate: $checkedConvert(
          'nextItemDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        nextItemTimeKind: $checkedConvert(
          'nextItemTimeKind',
          (v) => $enumDecodeNullable(_$AcademicTimeKindEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CourseSummaryToJson(_CourseSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'section': instance.section,
      'title': instance.title,
      'termName': instance.termName,
      'status': instance.status,
      'instructorName': instance.instructorName,
      'nextItemTitle': instance.nextItemTitle,
      'nextItemAt': instance.nextItemAt?.toIso8601String(),
      'nextItemDate': instance.nextItemDate?.toIso8601String(),
      'nextItemTimeKind': _$AcademicTimeKindEnumMap[instance.nextItemTimeKind],
    };

_CourseDetail _$CourseDetailFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CourseDetail', json, ($checkedConvert) {
      final val = _CourseDetail(
        course: $checkedConvert(
          'course',
          (v) => CourseSummary.fromJson(v as Map<String, dynamic>),
        ),
        description: $checkedConvert('description', (v) => v as String?),
        officeHoursSummary: $checkedConvert(
          'officeHoursSummary',
          (v) => v as String?,
        ),
        meetingSummary: $checkedConvert('meetingSummary', (v) => v as String?),
        currentSyllabusId: $checkedConvert(
          'currentSyllabusId',
          (v) => v as String?,
        ),
        assignments: $checkedConvert(
          'assignments',
          (v) =>
              (v as List<dynamic>?)
                  ?.map((e) => Assignment.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              const <Assignment>[],
        ),
        exams: $checkedConvert(
          'exams',
          (v) =>
              (v as List<dynamic>?)
                  ?.map((e) => Exam.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              const <Exam>[],
        ),
      );
      return val;
    });

Map<String, dynamic> _$CourseDetailToJson(_CourseDetail instance) =>
    <String, dynamic>{
      'course': instance.course.toJson(),
      'description': instance.description,
      'officeHoursSummary': instance.officeHoursSummary,
      'meetingSummary': instance.meetingSummary,
      'currentSyllabusId': instance.currentSyllabusId,
      'assignments': instance.assignments.map((e) => e.toJson()).toList(),
      'exams': instance.exams.map((e) => e.toJson()).toList(),
    };

_Assignment _$AssignmentFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Assignment', json, ($checkedConvert) {
      final val = _Assignment(
        id: $checkedConvert('id', (v) => v as String),
        courseId: $checkedConvert('courseId', (v) => v as String),
        courseCode: $checkedConvert('courseCode', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        dueTimeKind: $checkedConvert(
          'dueTimeKind',
          (v) => $enumDecode(_$AcademicTimeKindEnumMap, v),
        ),
        dueAt: $checkedConvert(
          'dueAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        dueDate: $checkedConvert(
          'dueDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        description: $checkedConvert('description', (v) => v as String?),
        estimatedMinutes: $checkedConvert(
          'estimatedMinutes',
          (v) => (v as num?)?.toInt(),
        ),
        priority: $checkedConvert('priority', (v) => v as String? ?? 'normal'),
        completed: $checkedConvert('completed', (v) => v as bool? ?? false),
        etag: $checkedConvert('etag', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$AssignmentToJson(_Assignment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'courseId': instance.courseId,
      'courseCode': instance.courseCode,
      'title': instance.title,
      'dueTimeKind': _$AcademicTimeKindEnumMap[instance.dueTimeKind]!,
      'dueAt': instance.dueAt?.toIso8601String(),
      'dueDate': instance.dueDate?.toIso8601String(),
      'description': instance.description,
      'estimatedMinutes': instance.estimatedMinutes,
      'priority': instance.priority,
      'completed': instance.completed,
      'etag': instance.etag,
    };

_Exam _$ExamFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Exam', json, ($checkedConvert) {
      final val = _Exam(
        id: $checkedConvert('id', (v) => v as String),
        courseId: $checkedConvert('courseId', (v) => v as String),
        courseCode: $checkedConvert('courseCode', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        examType: $checkedConvert('examType', (v) => v as String),
        scheduleKind: $checkedConvert(
          'scheduleKind',
          (v) => $enumDecode(_$AcademicTimeKindEnumMap, v),
        ),
        startsAt: $checkedConvert(
          'startsAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        examDate: $checkedConvert(
          'examDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        location: $checkedConvert('location', (v) => v as String?),
        sourceCitationLabel: $checkedConvert(
          'sourceCitationLabel',
          (v) => v as String?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$ExamToJson(_Exam instance) => <String, dynamic>{
  'id': instance.id,
  'courseId': instance.courseId,
  'courseCode': instance.courseCode,
  'title': instance.title,
  'examType': instance.examType,
  'scheduleKind': _$AcademicTimeKindEnumMap[instance.scheduleKind]!,
  'startsAt': instance.startsAt?.toIso8601String(),
  'examDate': instance.examDate?.toIso8601String(),
  'location': instance.location,
  'sourceCitationLabel': instance.sourceCitationLabel,
};

_CalendarEvent _$CalendarEventFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CalendarEvent', json, ($checkedConvert) {
      final val = _CalendarEvent(
        id: $checkedConvert('id', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        eventType: $checkedConvert('eventType', (v) => v as String),
        timeKind: $checkedConvert(
          'timeKind',
          (v) => $enumDecode(_$AcademicTimeKindEnumMap, v),
        ),
        startsAt: $checkedConvert(
          'startsAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        endsAt: $checkedConvert(
          'endsAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        startsOn: $checkedConvert(
          'startsOn',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        endsOn: $checkedConvert(
          'endsOn',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        courseId: $checkedConvert('courseId', (v) => v as String?),
        courseCode: $checkedConvert('courseCode', (v) => v as String?),
        description: $checkedConvert('description', (v) => v as String?),
        location: $checkedConvert('location', (v) => v as String?),
        etag: $checkedConvert('etag', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$CalendarEventToJson(_CalendarEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'eventType': instance.eventType,
      'timeKind': _$AcademicTimeKindEnumMap[instance.timeKind]!,
      'startsAt': instance.startsAt?.toIso8601String(),
      'endsAt': instance.endsAt?.toIso8601String(),
      'startsOn': instance.startsOn?.toIso8601String(),
      'endsOn': instance.endsOn?.toIso8601String(),
      'courseId': instance.courseId,
      'courseCode': instance.courseCode,
      'description': instance.description,
      'location': instance.location,
      'etag': instance.etag,
    };

_UploadGrant _$UploadGrantFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_UploadGrant', json, ($checkedConvert) {
      final val = _UploadGrant(
        uploadId: $checkedConvert('uploadId', (v) => v as String),
        uploadUrl: $checkedConvert('uploadUrl', (v) => v as String),
        expiresAt: $checkedConvert(
          'expiresAt',
          (v) => DateTime.parse(v as String),
        ),
        maxBytes: $checkedConvert('maxBytes', (v) => (v as num).toInt()),
        requiredHeaders: $checkedConvert(
          'requiredHeaders',
          (v) =>
              (v as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(k, e as String),
              ) ??
              const <String, String>{},
        ),
      );
      return val;
    });

Map<String, dynamic> _$UploadGrantToJson(_UploadGrant instance) =>
    <String, dynamic>{
      'uploadId': instance.uploadId,
      'uploadUrl': instance.uploadUrl,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'maxBytes': instance.maxBytes,
      'requiredHeaders': instance.requiredHeaders,
    };

_SyllabusImportStatus _$SyllabusImportStatusFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_SyllabusImportStatus', json, ($checkedConvert) {
  final val = _SyllabusImportStatus(
    importId: $checkedConvert('importId', (v) => v as String),
    state: $checkedConvert(
      'state',
      (v) => $enumDecode(_$ImportStateEnumMap, v),
    ),
    progressPercent: $checkedConvert(
      'progressPercent',
      (v) => (v as num).toDouble(),
    ),
    safeMessage: $checkedConvert('safeMessage', (v) => v as String?),
    failureCode: $checkedConvert('failureCode', (v) => v as String?),
    updatedAt: $checkedConvert(
      'updatedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$SyllabusImportStatusToJson(
  _SyllabusImportStatus instance,
) => <String, dynamic>{
  'importId': instance.importId,
  'state': _$ImportStateEnumMap[instance.state]!,
  'progressPercent': instance.progressPercent,
  'safeMessage': instance.safeMessage,
  'failureCode': instance.failureCode,
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

const _$ImportStateEnumMap = {
  ImportState.pendingUpload: 'pending_upload',
  ImportState.uploaded: 'uploaded',
  ImportState.scanning: 'scanning',
  ImportState.extracting: 'extracting',
  ImportState.structuring: 'structuring',
  ImportState.indexing: 'indexing',
  ImportState.awaitingReview: 'awaiting_review',
  ImportState.importing: 'importing',
  ImportState.completed: 'completed',
  ImportState.failed: 'failed',
  ImportState.cancelled: 'cancelled',
};

_ReviewFact _$ReviewFactFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ReviewFact', json, ($checkedConvert) {
      final val = _ReviewFact(
        id: $checkedConvert('id', (v) => v as String),
        factType: $checkedConvert('factType', (v) => v as String),
        label: $checkedConvert('label', (v) => v as String),
        value: $checkedConvert('value', (v) => v as Map<String, dynamic>),
        confidence: $checkedConvert('confidence', (v) => (v as num).toDouble()),
        sourcePageStart: $checkedConvert(
          'sourcePageStart',
          (v) => (v as num).toInt(),
        ),
        sourcePageEnd: $checkedConvert(
          'sourcePageEnd',
          (v) => (v as num).toInt(),
        ),
        reviewStatus: $checkedConvert('reviewStatus', (v) => v as String),
        etag: $checkedConvert('etag', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$ReviewFactToJson(_ReviewFact instance) =>
    <String, dynamic>{
      'id': instance.id,
      'factType': instance.factType,
      'label': instance.label,
      'value': instance.value,
      'confidence': instance.confidence,
      'sourcePageStart': instance.sourcePageStart,
      'sourcePageEnd': instance.sourcePageEnd,
      'reviewStatus': instance.reviewStatus,
      'etag': instance.etag,
    };

_ChatSession _$ChatSessionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ChatSession', json, ($checkedConvert) {
      final val = _ChatSession(
        id: $checkedConvert('id', (v) => v as String),
        courseId: $checkedConvert('courseId', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ChatSessionToJson(_ChatSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'courseId': instance.courseId,
      'title': instance.title,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_Citation _$CitationFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Citation', json, ($checkedConvert) {
      final val = _Citation(
        citationId: $checkedConvert('citationId', (v) => v as String),
        documentId: $checkedConvert('documentId', (v) => v as String),
        page: $checkedConvert('page', (v) => (v as num).toInt()),
        label: $checkedConvert('label', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$CitationToJson(_Citation instance) => <String, dynamic>{
  'citationId': instance.citationId,
  'documentId': instance.documentId,
  'page': instance.page,
  'label': instance.label,
};

_ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ChatMessage', json, ($checkedConvert) {
      final val = _ChatMessage(
        id: $checkedConvert('id', (v) => v as String),
        role: $checkedConvert(
          'role',
          (v) => $enumDecode(_$ChatMessageRoleEnumMap, v),
        ),
        content: $checkedConvert('content', (v) => v as String),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$ChatMessageStatusEnumMap, v),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => DateTime.parse(v as String),
        ),
        groundingStatus: $checkedConvert(
          'groundingStatus',
          (v) => $enumDecodeNullable(_$GroundingStatusEnumMap, v),
        ),
        citations: $checkedConvert(
          'citations',
          (v) =>
              (v as List<dynamic>?)
                  ?.map((e) => Citation.fromJson(e as Map<String, dynamic>))
                  .toList() ??
              const <Citation>[],
        ),
        safeFailureMessage: $checkedConvert(
          'safeFailureMessage',
          (v) => v as String?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$ChatMessageToJson(_ChatMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': _$ChatMessageRoleEnumMap[instance.role]!,
      'content': instance.content,
      'status': _$ChatMessageStatusEnumMap[instance.status]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'groundingStatus': _$GroundingStatusEnumMap[instance.groundingStatus],
      'citations': instance.citations.map((e) => e.toJson()).toList(),
      'safeFailureMessage': instance.safeFailureMessage,
    };

const _$ChatMessageRoleEnumMap = {
  ChatMessageRole.user: 'user',
  ChatMessageRole.assistant: 'assistant',
};

const _$ChatMessageStatusEnumMap = {
  ChatMessageStatus.pending: 'pending',
  ChatMessageStatus.streaming: 'streaming',
  ChatMessageStatus.complete: 'complete',
  ChatMessageStatus.refused: 'refused',
  ChatMessageStatus.failed: 'failed',
  ChatMessageStatus.cancelled: 'cancelled',
};

const _$GroundingStatusEnumMap = {
  GroundingStatus.grounded: 'grounded',
  GroundingStatus.insufficientEvidence: 'insufficient_evidence',
  GroundingStatus.conflictingEvidence: 'conflicting_evidence',
  GroundingStatus.notApplicable: 'not_applicable',
};

_NotificationItem _$NotificationItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_NotificationItem', json, ($checkedConvert) {
      final val = _NotificationItem(
        id: $checkedConvert('id', (v) => v as String),
        category: $checkedConvert('category', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        body: $checkedConvert('body', (v) => v as String),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => DateTime.parse(v as String),
        ),
        readAt: $checkedConvert(
          'readAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        deepLinkPath: $checkedConvert('deepLinkPath', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$NotificationItemToJson(_NotificationItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'title': instance.title,
      'body': instance.body,
      'createdAt': instance.createdAt.toIso8601String(),
      'readAt': instance.readAt?.toIso8601String(),
      'deepLinkPath': instance.deepLinkPath,
    };

_NotificationPreferences _$NotificationPreferencesFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_NotificationPreferences', json, ($checkedConvert) {
  final val = _NotificationPreferences(
    pushEnabled: $checkedConvert('pushEnabled', (v) => v as bool? ?? true),
    emailEnabled: $checkedConvert('emailEnabled', (v) => v as bool? ?? false),
    studyRemindersEnabled: $checkedConvert(
      'studyRemindersEnabled',
      (v) => v as bool? ?? true,
    ),
    assignmentRemindersEnabled: $checkedConvert(
      'assignmentRemindersEnabled',
      (v) => v as bool? ?? true,
    ),
    examRemindersEnabled: $checkedConvert(
      'examRemindersEnabled',
      (v) => v as bool? ?? true,
    ),
  );
  return val;
});

Map<String, dynamic> _$NotificationPreferencesToJson(
  _NotificationPreferences instance,
) => <String, dynamic>{
  'pushEnabled': instance.pushEnabled,
  'emailEnabled': instance.emailEnabled,
  'studyRemindersEnabled': instance.studyRemindersEnabled,
  'assignmentRemindersEnabled': instance.assignmentRemindersEnabled,
  'examRemindersEnabled': instance.examRemindersEnabled,
};

_UserPreferences _$UserPreferencesFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_UserPreferences', json, ($checkedConvert) {
      final val = _UserPreferences(
        preferredLocale: $checkedConvert('preferredLocale', (v) => v as String),
        timeZone: $checkedConvert('timeZone', (v) => v as String),
        analyticsConsent: $checkedConvert(
          'analyticsConsent',
          (v) => v as bool? ?? false,
        ),
        studyBuddyDiscoverability: $checkedConvert(
          'studyBuddyDiscoverability',
          (v) => v as bool? ?? false,
        ),
        publicProfile: $checkedConvert(
          'publicProfile',
          (v) => v as bool? ?? false,
        ),
        notifications: $checkedConvert(
          'notifications',
          (v) => NotificationPreferences.fromJson(v as Map<String, dynamic>),
        ),
        etag: $checkedConvert('etag', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$UserPreferencesToJson(_UserPreferences instance) =>
    <String, dynamic>{
      'preferredLocale': instance.preferredLocale,
      'timeZone': instance.timeZone,
      'analyticsConsent': instance.analyticsConsent,
      'studyBuddyDiscoverability': instance.studyBuddyDiscoverability,
      'publicProfile': instance.publicProfile,
      'notifications': instance.notifications.toJson(),
      'etag': instance.etag,
    };
