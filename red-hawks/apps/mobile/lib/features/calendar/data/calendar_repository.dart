import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../shared/domain/models.dart';

final calendarRepositoryProvider = Provider<CalendarRepository>(
  (ref) => ApiCalendarRepository(ref.watch(apiClientProvider)),
);

typedef CalendarWindow = ({DateTime from, DateTime to});

final calendarEventsProvider = FutureProvider.autoDispose
    .family<List<CalendarEvent>, CalendarWindow>(
      (ref, window) => ref
          .watch(calendarRepositoryProvider)
          .list(from: window.from, to: window.to),
    );

abstract interface class CalendarRepository {
  Future<List<CalendarEvent>> list({
    required DateTime from,
    required DateTime to,
  });
  Future<CalendarEvent> create(Map<String, Object?> command);
}

class ApiCalendarRepository implements CalendarRepository {
  ApiCalendarRepository(this._api);
  final ApiClient _api;

  @override
  Future<List<CalendarEvent>> list({
    required DateTime from,
    required DateTime to,
  }) async {
    final json = await _api.getJson(
      'calendar/events',
      query: <String, Object?>{
        'from': from.toUtc().toIso8601String(),
        'to': to.toUtc().toIso8601String(),
      },
    );
    return (json['items'] as List<Object?>? ?? const <Object?>[])
        .map((item) => CalendarEvent.fromJson(item! as Map<String, Object?>))
        .toList(growable: false);
  }

  @override
  Future<CalendarEvent> create(Map<String, Object?> command) async =>
      CalendarEvent.fromJson(
        await _api.postJson('calendar/events', body: command),
      );
}
