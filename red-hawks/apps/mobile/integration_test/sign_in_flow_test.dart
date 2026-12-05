import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:red_hawks_mobile/features/authentication/application/authentication_controller.dart';
import 'package:red_hawks_mobile/features/authentication/presentation/sign_in_screen.dart';
import 'package:red_hawks_mobile/shared/domain/models.dart';

class TestAuthenticationController extends AuthenticationController {
  @override
  FutureOr<AuthSession?> build() => null;

  @override
  Future<void> signIn({required bool preferGoogle}) async {}
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('student can choose institutional or Google sign-in', (
    tester,
  ) async {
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
    expect(find.text('Your semester, organized.'), findsOneWidget);
  });
}
