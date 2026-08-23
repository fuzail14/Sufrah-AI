import '../../features/onboarding_profile/domain/health_profile.dart';
import '../domain/entities/meal_slot.dart';
import '../domain/entities/recipe.dart';
import '../domain/repositories/recipe_repository.dart';
import 'mock_recipes.dart';

/// In-memory implementation backed by [MockRecipes]. Swap this binding for a
/// remote/DB implementation later without touching any presentation code.
class MockRecipeRepository implements RecipeRepository {
  const MockRecipeRepository();

  @override
  List<Recipe> all() => MockRecipes.data;

  @override
  Recipe byId(String id) =>
      MockRecipes.data.firstWhere((r) => r.id == id);

  @override
  List<Recipe> forProfile({required UserProfile profile, MealSlot? slot}) {
    final type = profile.type ?? ProfileType.normal;

    bool matchesSlot(Recipe r) => slot == null || r.servesSlot(slot);

    bool matchesProfile(Recipe r) => r.suitableFor.contains(type);

    bool matchesConditions(Recipe r) {
      final condsOk = profile.conditions.every(r.respects);
      final customOk = profile.customAllergies
          .every((a) => !r.containsCustomAllergen(a));
      return condsOk && customOk;
    }

    final filtered = MockRecipes.data
        .where(matchesSlot)
        .where(matchesProfile)
        .where(matchesConditions)
        .toList();

    // If the archetype is too strict, relax type but keep diets/allergies.
    if (filtered.isEmpty) {
      return MockRecipes.data
          .where(matchesSlot)
          .where(matchesConditions)
          .toList();
    }
    return filtered;
  }
}
