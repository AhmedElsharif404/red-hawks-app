import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';
part 'models.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum DashboardItemKind { assignment, exam, event, studyBlock, announcement }

@JsonEnum(fieldRename: FieldRename.snake)
enum AcademicTimeKind { dateTime, dateOnly, timeTbd, unscheduled }

@JsonEnum(fieldRename: FieldRename.snake)
enum ImportState {
  pendingUpload,
  uploaded,
  scanning,
  extracting,
  structuring,
  indexing,
  awaitingReview,
  importing,
  completed,
  failed,
  cancelled,
}

@JsonEnum(fieldRename: FieldRename.snake)
enum ChatMessageRole { user, assistant }

@JsonEnum(fieldRename: FieldRename.snake)
enum ChatMessageStatus {
  pending,
  streaming,
  complete,
  refused,
  failed,
  cancelled,
}

@JsonEnum(fieldRename: FieldRename.snake)
enum GroundingStatus {
  grounded,
  insufficientEvidence,
  conflictingEvidence,
  notApplicable,
}

@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String id,
    required String tenantId,
    required String displayName,
    required String email,
    required String preferredLocale,
    required String timeZone,
    @Default(<String>[]) List<String> roles,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, Object?> json) =>
      _$AppUserFromJson(json);
}

@freezed
abstract class AuthSession with _$AuthSession {
  const factory AuthSession({
    required AppUser user,
    required DateTime accessTokenExpiresAt,
  }) = _AuthSession;

  factory AuthSession.fromJson(Map<String, Object?> json) =>
      _$AuthSessionFromJson(json);
}

@freezed
abstract class BootstrapData with _$BootstrapData {
  const factory BootstrapData({
    required AppUser user,
    @Default(<String, bool>{}) Map<String, bool> featureFlags,
    @Default(0) int unreadNotificationCount,
    String? minimumSupportedVersion,
  }) = _BootstrapData;

  factory BootstrapData.fromJson(Map<String, Object?> json) =>
      _$BootstrapDataFromJson(json);
}

@freezed
abstract class DashboardItem with _$DashboardItem {
  const factory DashboardItem({
    required String id,
    required DashboardItemKind kind,
    required String title,
    required String courseCode,
    required AcademicTimeKind timeKind,
    DateTime? startsAt,
    DateTime? date,
    String? subtitle,
    String? route,
    @Default(false) bool completed,
  }) = _DashboardItem;

  factory DashboardItem.fromJson(Map<String, Object?> json) =>
      _$DashboardItemFromJson(json);
}

@freezed
abstract class DashboardData with _$DashboardData {
  const factory DashboardData({
    required String termName,
    required int weekNumber,
    required int totalWeeks,
    required DateTime rangeStart,
    required DateTime rangeEnd,
    @Default(<DashboardItem>[]) List<DashboardItem> upcoming,
    @Default(<DashboardItem>[]) List<DashboardItem> weeklyPlan,
  }) = _DashboardData;

  factory DashboardData.fromJson(Map<String, Object?> json) =>
      _$DashboardDataFromJson(json);
}

@freezed
abstract class CourseSummary with _$CourseSummary {
  const factory CourseSummary({
    required String id,
    required String code,
    required String section,
    required String title,
    required String termName,
    required String status,
    String? instructorName,
    String? nextItemTitle,
    DateTime? nextItemAt,
    DateTime? nextItemDate,
    AcademicTimeKind? nextItemTimeKind,
  }) = _CourseSummary;

  factory CourseSummary.fromJson(Map<String, Object?> json) =>
      _$CourseSummaryFromJson(json);
}

@freezed
abstract class CourseDetail with _$CourseDetail {
  const factory CourseDetail({
    required CourseSummary course,
    String? description,
    String? officeHoursSummary,
    String? meetingSummary,
    String? currentSyllabusId,
    @Default(<Assignment>[]) List<Assignment> assignments,
    @Default(<Exam>[]) List<Exam> exams,
  }) = _CourseDetail;

  factory CourseDetail.fromJson(Map<String, Object?> json) =>
      _$CourseDetailFromJson(json);
}

@freezed
abstract class Assignment with _$Assignment {
  const factory Assignment({
    required String id,
    required String courseId,
    required String courseCode,
    required String title,
    required AcademicTimeKind dueTimeKind,
    DateTime? dueAt,
    DateTime? dueDate,
    String? description,
    int? estimatedMinutes,
    @Default('normal') String priority,
    @Default(false) bool completed,
    String? etag,
  }) = _Assignment;

  factory Assignment.fromJson(Map<String, Object?> json) =>
      _$AssignmentFromJson(json);
}

@freezed
abstract class Exam with _$Exam {
  const factory Exam({
    required String id,
    required String courseId,
    required String courseCode,
    required String title,
    required String examType,
    required AcademicTimeKind scheduleKind,
    DateTime? startsAt,
    DateTime? examDate,
    String? location,
    String? sourceCitationLabel,
  }) = _Exam;

  factory Exam.fromJson(Map<String, Object?> json) => _$ExamFromJson(json);
}

@freezed
abstract class CalendarEvent with _$CalendarEvent {
  const factory CalendarEvent({
    required String id,
    required String title,
    required String eventType,
    required AcademicTimeKind timeKind,
    DateTime? startsAt,
    DateTime? endsAt,
    DateTime? startsOn,
    DateTime? endsOn,
    String? courseId,
    String? courseCode,
    String? description,
    String? location,
    String? etag,
  }) = _CalendarEvent;

  factory CalendarEvent.fromJson(Map<String, Object?> json) =>
      _$CalendarEventFromJson(json);
}

@freezed
abstract class UploadGrant with _$UploadGrant {
  const factory UploadGrant({
    required String uploadId,
    required String uploadUrl,
    required DateTime expiresAt,
    required int maxBytes,
    @Default(<String, String>{}) Map<String, String> requiredHeaders,
  }) = _UploadGrant;

  factory UploadGrant.fromJson(Map<String, Object?> json) =>
      _$UploadGrantFromJson(json);
}

@freezed
abstract class SyllabusImportStatus with _$SyllabusImportStatus {
  const factory SyllabusImportStatus({
    required String importId,
    required ImportState state,
    required double progressPercent,
    String? safeMessage,
    String? failureCode,
    DateTime? updatedAt,
  }) = _SyllabusImportStatus;

  factory SyllabusImportStatus.fromJson(Map<String, Object?> json) =>
      _$SyllabusImportStatusFromJson(json);
}

@freezed
abstract class ReviewFact with _$ReviewFact {
  const factory ReviewFact({
    required String id,
    required String factType,
    required String label,
    required Map<String, Object?> value,
    required double confidence,
    required int sourcePageStart,
    required int sourcePageEnd,
    required String reviewStatus,
    String? etag,
  }) = _ReviewFact;

  factory ReviewFact.fromJson(Map<String, Object?> json) =>
      _$ReviewFactFromJson(json);
}

@freezed
abstract class ChatSession with _$ChatSession {
  const factory ChatSession({
    required String id,
    required String courseId,
    String? title,
    required DateTime createdAt,
  }) = _ChatSession;

  factory ChatSession.fromJson(Map<String, Object?> json) =>
      _$ChatSessionFromJson(json);
}

@freezed
abstract class Citation with _$Citation {
  const factory Citation({
    required String citationId,
    required String documentId,
    required int page,
    required String label,
  }) = _Citation;

  factory Citation.fromJson(Map<String, Object?> json) =>
      _$CitationFromJson(json);
}

@freezed
abstract class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required String id,
    required ChatMessageRole role,
    required String content,
    required ChatMessageStatus status,
    required DateTime createdAt,
    GroundingStatus? groundingStatus,
    @Default(<Citation>[]) List<Citation> citations,
    String? safeFailureMessage,
  }) = _ChatMessage;

  factory ChatMessage.fromJson(Map<String, Object?> json) =>
      _$ChatMessageFromJson(json);
}

@freezed
sealed class ChatStreamEvent with _$ChatStreamEvent {
  const factory ChatStreamEvent.status({required String value}) =
      ChatStatusEvent;
  const factory ChatStreamEvent.delta({required String text}) = ChatDeltaEvent;
  const factory ChatStreamEvent.citation({required Citation citation}) =
      ChatCitationEvent;
  const factory ChatStreamEvent.done({
    required String messageId,
    required GroundingStatus groundingStatus,
  }) = ChatDoneEvent;
  const factory ChatStreamEvent.failure({required String safeMessage}) =
      ChatFailureEvent;
}

@freezed
abstract class NotificationItem with _$NotificationItem {
  const factory NotificationItem({
    required String id,
    required String category,
    required String title,
    required String body,
    required DateTime createdAt,
    DateTime? readAt,
    String? deepLinkPath,
  }) = _NotificationItem;

  factory NotificationItem.fromJson(Map<String, Object?> json) =>
      _$NotificationItemFromJson(json);
}

@freezed
abstract class NotificationPreferences with _$NotificationPreferences {
  const factory NotificationPreferences({
    @Default(true) bool pushEnabled,
    @Default(false) bool emailEnabled,
    @Default(true) bool studyRemindersEnabled,
    @Default(true) bool assignmentRemindersEnabled,
    @Default(true) bool examRemindersEnabled,
  }) = _NotificationPreferences;

  factory NotificationPreferences.fromJson(Map<String, Object?> json) =>
      _$NotificationPreferencesFromJson(json);
}

@freezed
abstract class UserPreferences with _$UserPreferences {
  const factory UserPreferences({
    required String preferredLocale,
    required String timeZone,
    @Default(false) bool analyticsConsent,
    @Default(false) bool studyBuddyDiscoverability,
    @Default(false) bool publicProfile,
    required NotificationPreferences notifications,
    String? etag,
  }) = _UserPreferences;

  factory UserPreferences.fromJson(Map<String, Object?> json) =>
      _$UserPreferencesFromJson(json);
}

@freezed
abstract class CursorPage<T> with _$CursorPage<T> {
  const factory CursorPage({required List<T> items, String? nextCursor}) =
      _CursorPage<T>;
}
