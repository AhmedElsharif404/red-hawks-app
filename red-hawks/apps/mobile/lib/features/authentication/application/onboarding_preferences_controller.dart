import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/preferences.dart';
import '../../../core/theme/theme_controller.dart';
import '../../settings/data/settings_repository.dart';
import 'onboarding_flow_controller.dart';

enum PreferencesSaveStatus { idle, saving, serverFailed, saved }

@immutable
class OnboardingPreferencesState {
  const OnboardingPreferencesState({
    this.studyReminders = false,
    this.personalizedTips = false,
    this.status = PreferencesSaveStatus.idle,
  });

  final bool studyReminders;
  final bool personalizedTips;
  final PreferencesSaveStatus status;

  bool get saving => status == PreferencesSaveStatus.saving;

  OnboardingPreferencesState copyWith({
    bool? studyReminders,
    bool? personalizedTips,
    PreferencesSaveStatus? status,
  }) => OnboardingPreferencesState(
    studyReminders: studyReminders ?? this.studyReminders,
    personalizedTips: personalizedTips ?? this.personalizedTips,
    status: status ?? this.status,
  );
}

final onboardingPreferencesControllerProvider =
    NotifierProvider.autoDispose<
      OnboardingPreferencesController,
      OnboardingPreferencesState
    >(OnboardingPreferencesController.new);

/// Tips stay on the device; reminders and language go to the settings API.
class OnboardingPreferencesController
    extends Notifier<OnboardingPreferencesState> {
  static const personalizedTipsKey = 'onboarding.personalized_tips';

  @override
  OnboardingPreferencesState build() => const OnboardingPreferencesState();

  void setStudyReminders(bool value) {
    if (!state.saving) state = state.copyWith(studyReminders: value);
  }

  void setPersonalizedTips(bool value) {
    if (!state.saving) state = state.copyWith(personalizedTips: value);
  }

  Future<bool> save() async {
    if (state.saving) return false;
    state = state.copyWith(status: PreferencesSaveStatus.saving);
    final choices = state;
    await ref
        .read(sharedPreferencesProvider)
        .setBool(personalizedTipsKey, choices.personalizedTips);
    try {
      final repository = ref.read(settingsRepositoryProvider);
      final current = await repository.load();
      await repository.save(
        current.copyWith(
          preferredLocale: ref.read(localeProvider).languageCode,
          notifications: current.notifications.copyWith(
            studyRemindersEnabled: choices.studyReminders,
          ),
        ),
      );
    } on Object {
      if (ref.mounted) {
        state = state.copyWith(status: PreferencesSaveStatus.serverFailed);
      }
      return false;
    }
    if (!ref.mounted) return true;
    ref.invalidate(userPreferencesProvider);
    ref.read(onboardingFlowProvider.notifier).completePreferences();
    state = state.copyWith(status: PreferencesSaveStatus.saved);
    return true;
  }

  void skip() {
    if (state.saving) return;
    ref.read(onboardingFlowProvider.notifier).completePreferences();
  }
}
