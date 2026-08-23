import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../meal_planner/domain/nutrition_targets.dart';

/// Optional daily calorie override. `null` means “use the archetype default”.
class CalorieTargetController extends Notifier<int?> {
  @override
  int? build() => null;

  void setCalories(int value) {
    final stepped = (value / NutritionTargets.calorieStep).round() *
        NutritionTargets.calorieStep;
    state = stepped.clamp(
      NutritionTargets.minCalories,
      NutritionTargets.maxCalories,
    );
  }

  void reset() => state = null;
}

final calorieTargetControllerProvider =
    NotifierProvider<CalorieTargetController, int?>(
  CalorieTargetController.new,
);
