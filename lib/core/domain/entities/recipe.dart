import '../../../features/onboarding_profile/domain/health_profile.dart';
import 'cooking_step.dart';
import 'diet_tag.dart';
import 'ingredient.dart';
import 'macro_set.dart';
import 'meal_slot.dart';

/// A single dish. Everything the UI needs (planner card, detail sheet,
/// basket aggregation) is derived from this one entity.
class Recipe {
  const Recipe({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.emoji,
    required this.accentHex,
    required this.prepMinutes,
    required this.cookMinutes,
    required this.servings,
    required this.macros,
    required this.tags,
    required this.slots,
    required this.suitableFor,
    required this.conditionSafe,
    required this.ingredients,
    required this.steps,
    this.isSignature = false,
  });

  final String id;
  final String nameEn;
  final String nameAr;
  final String descriptionEn;
  final String descriptionAr;

  /// Fallback glyph RecipePhoto uses when a dish has no photograph.
  final String emoji;
  final int accentHex;

  final int prepMinutes;
  final int cookMinutes;
  final int servings;
  final MacroSet macros;
  final List<DietTag> tags;
  final Set<MealSlot> slots;
  final Set<ProfileType> suitableFor;

  /// Conditions this recipe is explicitly safe for (used to filter the
  /// patient archetype).
  final Set<HealthCondition> conditionSafe;

  final List<Ingredient> ingredients;
  final List<CookingStep> steps;
  final bool isSignature;

  int get totalMinutes => prepMinutes + cookMinutes;

  /// Stable editorial score so the detail chrome has a rating without a
  /// reviews backend. Stays in the 4.6–4.9 band the dark Stitch spec uses.
  double get rating {
    final hash = id.codeUnits.fold<int>(0, (a, b) => a + b);
    return 4.6 + (hash % 4) * 0.1;
  }

  String name(bool isAr) => isAr ? nameAr : nameEn;
  String description(bool isAr) => isAr ? descriptionAr : descriptionEn;

  bool servesSlot(MealSlot slot) => slots.contains(slot);

  /// Whether this dish is safe for one selected diet, condition or allergy.
  bool respects(HealthCondition condition) {
    switch (condition) {
      case HealthCondition.keto:
        return macros.carbsG <= 25;
      case HealthCondition.sugarFree:
        return !ingredients.any((i) => i.isSugary);
      case HealthCondition.peanutFree:
        return !ingredients.any((i) => i.hasPeanut);
      case HealthCondition.tahiniFree:
        return !ingredients.any((i) => i.hasSesame);
      case HealthCondition.diabetes:
      case HealthCondition.hypertension:
      case HealthCondition.celiac:
      case HealthCondition.highCholesterol:
        return conditionSafe.contains(condition);
    }
  }

  bool containsCustomAllergen(String query) =>
      ingredients.any((i) => i.matchesCustom(query));
}
