import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/presentation/red_hawks_brand.dart';
import '../application/authentication_controller.dart';

class SignInScreen extends ConsumerWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authenticationControllerProvider);
    final busy = auth.isLoading;
    ref.listen(authenticationControllerProvider, (previous, next) {
      if (next.hasError && !next.isLoading) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sign-in could not be completed. Please try again.'),
          ),
        );
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const Align(child: RedHawksBrand()),
                  const SizedBox(height: 48),
                  Text(
                    'Your semester, organized.',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Track courses, assignments, exams, and ask questions grounded in your syllabus.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  FilledButton.icon(
                    onPressed: busy
                        ? null
                        : () => ref
                              .read(authenticationControllerProvider.notifier)
                              .signIn(preferGoogle: false),
                    icon: const Icon(Icons.school_outlined),
                    label: const Text('Continue with college account'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: busy
                        ? null
                        : () => ref
                              .read(authenticationControllerProvider.notifier)
                              .signIn(preferGoogle: true),
                    icon: const Icon(Icons.account_circle_outlined),
                    label: const Text('Continue with Google'),
                  ),
                  if (busy) ...<Widget>[
                    const SizedBox(height: 24),
                    const LinearProgressIndicator(),
                  ],
                  const SizedBox(height: 32),
                  Text(
                    'By continuing, you agree to the university acceptable-use and privacy policies. Red Hawks never includes grades or course content in push notifications.',
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
