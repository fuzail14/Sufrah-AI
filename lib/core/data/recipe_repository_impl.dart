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
      if (type != ProfileType.patient || profile.conditions.isEmpty) {
        return true;
      }
      // Every selected condition must be satisfied by the recipe.
      return profile.conditions.every(r.conditionSafe.contains);
    }

    final filtered = MockRecipes.data
        .where(matchesSlot)
        .where(matchesProfile)
        .where(matchesConditions)
        .toList();

    // Graceful fallback so the UI is never empty for a strict combination.
    if (filtered.isEmpty) {
      return MockRecipes.data.where(matchesSlot).toList();
    }
    return filtered;
  }
}
