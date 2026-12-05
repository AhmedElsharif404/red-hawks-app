import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../shared/domain/models.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>(
  (ref) => ApiDashboardRepository(ref.watch(apiClientProvider)),
);

final dashboardProvider = FutureProvider.autoDispose<DashboardData>((ref) {
  final now = DateTime.now();
  final start = DateTime(now.year, now.month, now.day);
  return ref
      .watch(dashboardRepositoryProvider)
      .load(from: start, to: start.add(const Duration(days: 14)));
});

abstract interface class DashboardRepository {
  Future<DashboardData> load({required DateTime from, required DateTime to});
}

class ApiDashboardRepository implements DashboardRepository {
  ApiDashboardRepository(this._api);
  final ApiClient _api;

  @override
  Future<DashboardData> load({
    required DateTime from,
    required DateTime to,
  }) async => DashboardData.fromJson(
    await _api.getJson(
      'dashboard',
      query: <String, Object?>{
        'from': from.toIso8601String(),
        'to': to.toIso8601String(),
      },
    ),
  );
}
