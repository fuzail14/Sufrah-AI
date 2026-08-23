import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../meal_planner/presentation/controllers/meal_plan_controller.dart';
import '../../../onboarding_profile/domain/health_profile.dart';
import '../../../onboarding_profile/presentation/controllers/profile_controller.dart';
import '../../domain/weekly_board.dart';

/// Which archetype's board is in focus. Defaults to the shopper's profile.
class BoardCategoryController extends Notifier<ProfileType> {
  @override
  ProfileType build() =>
      ref.read(profileControllerProvider).type ?? ProfileType.normal;

  void select(ProfileType type) => state = type;
}

final boardCategoryControllerProvider =
    NotifierProvider<BoardCategoryController, ProfileType>(
  BoardCategoryController.new,
);

final weeklyStandingProvider = Provider<WeeklyStanding>((ref) {
  final profile = ref.watch(profileControllerProvider);
  final week = ref.watch(mealPlanControllerProvider);
  final category = ref.watch(boardCategoryControllerProvider);
  return standingFor(
    category: category,
    userName: profile.name,
    acceptedDays: week.days.where((d) => d.accepted).length,
  );
});

final homeStandingProvider = Provider<WeeklyStanding>((ref) {
  final profile = ref.watch(profileControllerProvider);
  final week = ref.watch(mealPlanControllerProvider);
  return standingFor(
    category: profile.type ?? ProfileType.normal,
    userName: profile.name,
    acceptedDays: week.days.where((d) => d.accepted).length,
  );
});
