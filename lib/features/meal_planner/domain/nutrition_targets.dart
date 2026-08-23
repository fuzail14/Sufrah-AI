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

  factory NutritionTargets.forProfile(UserProfile profile) {
    final calories = switch (profile.type) {
      ProfileType.gym => 2400,
      ProfileType.patient => 1900,
      // A sensible default before onboarding has run.
      ProfileType.normal || null => 2100,
    };

    return NutritionTargets(
      calories: calories,
      proteinG: calories * _proteinShare / 4,
      carbsG: calories * _carbsShare / 4,
      fatsG: calories * _fatsShare / 9,
    );
  }
}
