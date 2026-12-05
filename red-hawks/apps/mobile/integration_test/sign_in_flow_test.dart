import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/features/authentication/application/authentication_controller.dart';
import 'package:red_hawks_mobile/features/authentication/application/hosted_auth.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/onboarding_keys.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/sign_in_screen.dart';
import 'package:red_hawks_mobile/shared/domain/models.dart';

final _requestedProviders = <bool>[];

class TestAuthenticationController extends AuthenticationController {
  @override
  FutureOr<AuthSession?> build() => null;

  @override
  Future<HostedAuthOutcome> signIn({
    required bool preferGoogle,
    String? loginHint,
  }) async {
    _requestedProviders.add(preferGoogle);
    return HostedAuthOutcome.cancelled;
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('student can choose institutional or Google sign-in', (
    tester,
  ) async {
    _requestedProviders.clear();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authenticationControllerProvider.overrideWith(
            TestAuthenticationController.new,
          ),
        ],
        child: const MaterialApp(home: SignInScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Continue with college account'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Use your LaGuardia student email.'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);

    await tester.tap(find.byKey(OnboardingKeys.signInCollege));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(OnboardingKeys.signInGoogle));
    await tester.pumpAndSettle();

    expect(_requestedProviders, <bool>[false, true]);
    expect(
      find.text('Sign-in was cancelled. You can try again.'),
      findsOneWidget,
    );
  });
}
