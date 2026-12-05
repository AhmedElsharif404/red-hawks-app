import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/token_manager.dart';
import '../../../shared/domain/models.dart';
import '../data/authentication_repository.dart';

final authenticationControllerProvider =
    AsyncNotifierProvider<AuthenticationController, AuthSession?>(
      AuthenticationController.new,
    );

class AuthenticationController extends AsyncNotifier<AuthSession?> {
  @override
  FutureOr<AuthSession?> build() {
    final manager = ref.watch(tokenManagerProvider);
    final subscription = manager.sessionChanges.listen((active) {
      if (!active) state = const AsyncData<AuthSession?>(null);
    });
    ref.onDispose(subscription.cancel);
    return ref.watch(authenticationRepositoryProvider).restore();
  }

  Future<void> signIn({required bool preferGoogle}) async {
    state = const AsyncLoading<AuthSession?>();
    state = await AsyncValue.guard(
      () => ref
          .read(authenticationRepositoryProvider)
          .signIn(preferGoogle: preferGoogle),
    );
  }

  Future<void> signOut() async {
    state = const AsyncLoading<AuthSession?>();
    try {
      await ref.read(authenticationRepositoryProvider).signOut();
      state = const AsyncData<AuthSession?>(null);
    } on Object catch (error, stackTrace) {
      state = AsyncError<AuthSession?>(error, stackTrace);
    }
  }
}
