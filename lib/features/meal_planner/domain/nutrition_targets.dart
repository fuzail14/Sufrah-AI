import '../../onboarding_profile/domain/health_profile.dart';

/// Daily energy and macro goals the planner measures the day against.
///
/// Macros are split by share of energy rather than stored as loose numbers, so
/// the three bars always reconcile with the calorie ring.
class NutritionTargets {
  const NutritionTargets({
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatsG,
  });

  final int calories;
  final double proteinG;
  final double carbsG;
  final double fatsG;

  static const double _proteinShare = 0.30;
  static const double _carbsShare = 0.45;
  static const double _fatsShare = 0.25;

  static const int minCalories = 1200;
  static const int maxCalories = 3500;
  static const int calorieStep = 50;

  static int defaultCaloriesFor(ProfileType? type) => switch (type) {
        ProfileType.gym => 2400,
        ProfileType.patient => 1900,
        // A sensible default before onboarding has run.
        ProfileType.normal || null => 2100,
      };

  factory NutritionTargets.fromCalories(int calories) {
    final clamped = calories.clamp(minCalories, maxCalories);
    return NutritionTargets(
      calories: clamped,
      proteinG: clamped * _proteinShare / 4,
      carbsG: clamped * _carbsShare / 4,
      fatsG: clamped * _fatsShare / 9,
    );
  }

  factory NutritionTargets.forProfile(
    UserProfile profile, {
    int? calorieOverride,
  }) {
    return NutritionTargets.fromCalories(
      calorieOverride ?? defaultCaloriesFor(profile.type),
    );
  }
}
