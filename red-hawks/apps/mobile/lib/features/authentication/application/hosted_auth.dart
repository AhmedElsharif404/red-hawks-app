import 'package:flutter_riverpod/flutter_riverpod.dart';

enum HostedAuthActivity {
  college,
  google,
  registration,
  verification,
  recovery,
}

enum HostedAuthOutcome {
  /// The provider returned tokens and the Red Hawks bootstrap succeeded.
  completed,
  cancelled,
  failed,

  /// The provider succeeded but the Red Hawks API could not load the account.
  serviceUnavailable,

  /// The installed identity provider does not offer this action.
  unavailable,
  alreadyInProgress,
}

final hostedAuthActivityProvider =
    NotifierProvider<HostedAuthActivityController, HostedAuthActivity?>(
      HostedAuthActivityController.new,
    );

/// Single-flight guard so repeated taps never open a second provider flow.
class HostedAuthActivityController extends Notifier<HostedAuthActivity?> {
  @override
  HostedAuthActivity? build() => null;

  bool tryStart(HostedAuthActivity activity) {
    if (state != null) return false;
    state = activity;
    return true;
  }

  void finish() => state = null;
}
