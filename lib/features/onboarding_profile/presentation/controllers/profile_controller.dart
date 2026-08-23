import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/health_profile.dart';

/// Owns the active [UserProfile]. This is the single source of truth that the
/// entire app watches to adapt its recipes. A [Notifier] keeps mutations
/// explicit and the state immutable.
class ProfileController extends Notifier<UserProfile> {
  @override
  UserProfile build() => const UserProfile();

  void selectType(ProfileType type) {
    // Clear conditions when leaving the patient archetype.
    state = state.copyWith(
      type: type,
      conditions: type == ProfileType.patient ? state.conditions : {},
    );
  }

  void toggleCondition(HealthCondition condition) {
    final next = Set<HealthCondition>.from(state.conditions);
    if (!next.add(condition)) next.remove(condition);
    state = state.copyWith(conditions: next);
  }

  void reset() => state = const UserProfile();
}

final profileControllerProvider =
    NotifierProvider<ProfileController, UserProfile>(ProfileController.new);

/// Tracks whether the user has walked the onboarding flow to its end.
///
/// This is deliberately separate from [UserProfile.isComplete]: the profile
/// becomes valid as soon as a condition is ticked, but the user should stay on
/// step two until they explicitly confirm.
class OnboardingController extends Notifier<bool> {
  @override
  bool build() => false;

  void finish() => state = true;

  void restart() => state = false;
}

final onboardingCompletedProvider =
    NotifierProvider<OnboardingController, bool>(OnboardingController.new);

/// Router gate for access to the main app shell.
final hasCompletedOnboardingProvider = Provider<bool>(
  (ref) => ref.watch(onboardingCompletedProvider),
);
