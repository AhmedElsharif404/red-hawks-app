import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/authentication/application/authentication_controller.dart';
import '../features/authentication/application/onboarding_flow_controller.dart';
import '../features/authentication/data/authentication_repository.dart';
import 'preview_fixtures.dart';

typedef PreviewPrepare = Future<void> Function(ProviderContainer container);

enum PreviewGroup { onboarding, shell, compatibility }

/// Reference screens by PDF ID, each with the simulated state it needs.
enum PreviewDestination {
  welcome('0', 'Welcome', '/welcome', PreviewGroup.onboarding, _signedOut),
  signIn('0.1', 'Sign in', '/sign-in', PreviewGroup.onboarding, _signedOut),
  createAccount(
    '0.2',
    'Create account',
    '/create-account',
    PreviewGroup.onboarding,
    _signedOut,
  ),
  verifyEmail(
    '0.3',
    'Verify your email',
    '/verify-email',
    PreviewGroup.onboarding,
    _pendingEmail,
  ),
  verificationResent(
    '0.3.1',
    'Verification email resent',
    '/verify-email/resent',
    PreviewGroup.onboarding,
    _resent,
  ),
  changeEmail(
    '0.4',
    'Change email',
    '/verify-email/change',
    PreviewGroup.onboarding,
    _pendingEmail,
  ),
  resetPassword(
    '0.5',
    'Reset password',
    '/reset-password',
    PreviewGroup.onboarding,
    _signedOut,
  ),
  preferences(
    '0.6',
    'Optional preferences',
    '/onboarding/preferences',
    PreviewGroup.onboarding,
    _newAccount,
  ),
  chooseLanguage(
    '0.7',
    'Choose language',
    '/language?from=%2Fwelcome',
    PreviewGroup.onboarding,
    _signedOut,
  ),
  home('1', 'Home', '/home', PreviewGroup.shell, _signedIn),
  courses('2', 'Courses', '/courses', PreviewGroup.shell, _signedIn),
  calendar('3', 'Calendar', '/calendar', PreviewGroup.shell, _signedIn),
  connect(
    '4',
    'Connect (unavailable)',
    '/connect',
    PreviewGroup.shell,
    _signedIn,
  ),
  more('5', 'More', '/more', PreviewGroup.shell, _signedIn),
  courseDetail(
    'course',
    'Course detail',
    '/courses/csc-101',
    PreviewGroup.compatibility,
    _signedIn,
  ),
  ask(
    'ask',
    'Ask Your Syllabus (/ask)',
    '/ask?courseId=csc-101',
    PreviewGroup.compatibility,
    _signedIn,
  ),
  settings(
    'settings',
    'Settings (/settings)',
    '/settings',
    PreviewGroup.compatibility,
    _signedIn,
  ),
  notifications(
    'notifications',
    'Notifications',
    '/notifications',
    PreviewGroup.compatibility,
    _signedIn,
  );

  const PreviewDestination(
    this.id,
    this.label,
    this.path,
    this.group,
    this.prepare,
  );

  final String id;
  final String label;
  final String path;
  final PreviewGroup group;
  final PreviewPrepare prepare;

  static PreviewDestination? byId(String? id) {
    for (final destination in values) {
      if (destination.id == id) return destination;
    }
    return null;
  }
}

PreviewAuthenticationRepository _auth(ProviderContainer container) =>
    container.read(authenticationRepositoryProvider)
        as PreviewAuthenticationRepository;

Future<void> _signedOut(ProviderContainer container) async {
  _auth(container).signedIn = false;
  final controller = container.read(authenticationControllerProvider.notifier);
  final current = await container.read(authenticationControllerProvider.future);
  if (current != null) await controller.signOut();
  container.read(onboardingFlowProvider.notifier).reset();
}

Future<void> _signedIn(ProviderContainer container) async {
  container.read(onboardingFlowProvider.notifier).reset();
  final current = await container.read(authenticationControllerProvider.future);
  if (current != null) return;
  _auth(container).signedIn = true;
  container.invalidate(authenticationControllerProvider);
  await container.read(authenticationControllerProvider.future);
}

Future<void> _pendingEmail(ProviderContainer container) async {
  await _signedOut(container);
  container.read(onboardingFlowProvider.notifier).rememberEmail(previewEmail);
}

Future<void> _resent(ProviderContainer container) async {
  await _pendingEmail(container);
  await container.read(onboardingFlowProvider.notifier).resendVerification();
}

Future<void> _newAccount(ProviderContainer container) async {
  await _signedIn(container);
  container.read(onboardingFlowProvider.notifier).markAccountReady();
}
