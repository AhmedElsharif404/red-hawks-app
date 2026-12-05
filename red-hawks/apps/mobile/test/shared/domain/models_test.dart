import 'package:flutter_test/flutter_test.dart';
import 'package:red_hawks_mobile/shared/domain/models.dart';

void main() {
  test('assignment preserves date semantics during JSON round-trip', () {
    final assignment = Assignment(
      id: 'assignment-1',
      courseId: 'course-1',
      courseCode: 'MAT 201',
      title: 'Problem set 4',
      dueTimeKind: AcademicTimeKind.dateOnly,
      dueDate: DateTime.utc(2027, 2, 18),
      etag: '"version-1"',
    );

    final restored = Assignment.fromJson(assignment.toJson());

    expect(restored, assignment);
    expect(restored.dueTimeKind, AcademicTimeKind.dateOnly);
  });

  test('bootstrap defaults optional server collections safely', () {
    final bootstrap = BootstrapData.fromJson(<String, Object?>{
      'user': <String, Object?>{
        'id': 'user-1',
        'tenantId': 'tenant-1',
        'displayName': 'Alex Student',
        'email': 'alex@example.edu',
        'preferredLocale': 'en',
        'timeZone': 'America/New_York',
      },
    });

    expect(bootstrap.featureFlags, isEmpty);
    expect(bootstrap.unreadNotificationCount, 0);
    expect(bootstrap.user.roles, isEmpty);
  });
}
