import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../shared/domain/models.dart';

final assignmentRepositoryProvider = Provider<AssignmentRepository>(
  (ref) => ApiAssignmentRepository(ref.watch(apiClientProvider)),
);

final assignmentsProvider = FutureProvider.autoDispose
    .family<List<Assignment>, String?>(
      (ref, courseId) =>
          ref.watch(assignmentRepositoryProvider).list(courseId: courseId),
    );

abstract interface class AssignmentRepository {
  Future<List<Assignment>> list({String? courseId});
  Future<void> setCompleted(Assignment assignment, bool completed);
}

class ApiAssignmentRepository implements AssignmentRepository {
  ApiAssignmentRepository(this._api);
  final ApiClient _api;

  @override
  Future<List<Assignment>> list({String? courseId}) async {
    final path = courseId == null
        ? 'assignments'
        : 'courses/${Uri.encodeComponent(courseId)}/assignments';
    final json = await _api.getJson(path);
    return (json['items'] as List<Object?>? ?? const <Object?>[])
        .map((item) => Assignment.fromJson(item! as Map<String, Object?>))
        .toList(growable: false);
  }

  @override
  Future<void> setCompleted(Assignment assignment, bool completed) =>
      _api.putEmpty(
        'assignments/${Uri.encodeComponent(assignment.id)}/completion',
        body: <String, Object?>{'completed': completed},
        options: Options(
          headers: assignment.etag == null
              ? null
              : <String, String>{'If-Match': assignment.etag!},
        ),
      );
}
