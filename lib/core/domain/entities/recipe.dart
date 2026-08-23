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

  /// A representative emoji + accent color stands in for a hero photo so the
  /// UI looks polished without shipping image assets.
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

  String name(bool isAr) => isAr ? nameAr : nameEn;
  String description(bool isAr) => isAr ? descriptionAr : descriptionEn;

  bool servesSlot(MealSlot slot) => slots.contains(slot);
}
