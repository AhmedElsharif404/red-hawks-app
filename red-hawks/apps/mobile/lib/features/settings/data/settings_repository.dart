import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../shared/domain/models.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => ApiSettingsRepository(ref.watch(apiClientProvider)),
);

final userPreferencesProvider = FutureProvider.autoDispose<UserPreferences>(
  (ref) => ref.watch(settingsRepositoryProvider).load(),
);

abstract interface class SettingsRepository {
  Future<UserPreferences> load();
  Future<UserPreferences> save(UserPreferences value);
  Future<void> requestAccountDeletion();
}

class ApiSettingsRepository implements SettingsRepository {
  ApiSettingsRepository(this._api);
  final ApiClient _api;

  @override
  Future<UserPreferences> load() async =>
      UserPreferences.fromJson(await _api.getJson('me/preferences'));

  @override
  Future<UserPreferences> save(UserPreferences value) async =>
      UserPreferences.fromJson(
        await _api.putJson(
          'me/preferences',
          body: value.toJson(),
          options: Options(
            headers: value.etag == null
                ? null
                : <String, String>{'If-Match': value.etag!},
          ),
        ),
      );

  @override
  Future<void> requestAccountDeletion() async {
    await _api.postJson(
      'me/deletion-requests',
      body: const <String, Object?>{
        'reason': 'student_requested',
        'confirmation': true,
      },
    );
  }
}
