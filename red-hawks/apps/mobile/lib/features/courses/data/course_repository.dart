import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../shared/domain/models.dart';

final courseRepositoryProvider = Provider<CourseRepository>(
  (ref) => ApiCourseRepository(ref.watch(apiClientProvider)),
);

final coursesProvider = FutureProvider.autoDispose<List<CourseSummary>>((ref) {
  return ref.watch(courseRepositoryProvider).list();
});

final courseDetailProvider = FutureProvider.autoDispose
    .family<CourseDetail, String>(
      (ref, courseId) => ref.watch(courseRepositoryProvider).get(courseId),
    );

abstract interface class CourseRepository {
  Future<List<CourseSummary>> list();
  Future<CourseDetail> get(String courseId);
}

class ApiCourseRepository implements CourseRepository {
  ApiCourseRepository(this._api);
  final ApiClient _api;

  @override
  Future<List<CourseSummary>> list() async {
    final json = await _api.getJson('courses');
    return (json['items'] as List<Object?>? ?? const <Object?>[])
        .map((item) => CourseSummary.fromJson(item! as Map<String, Object?>))
        .toList(growable: false);
  }

  @override
  Future<CourseDetail> get(String courseId) async => CourseDetail.fromJson(
    await _api.getJson('courses/${Uri.encodeComponent(courseId)}'),
  );
}
