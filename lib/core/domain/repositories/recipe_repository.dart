import '../../../features/onboarding_profile/domain/health_profile.dart';
import '../entities/meal_slot.dart';
import '../entities/recipe.dart';

/// Contract for recipe access. The presentation layer only ever depends on
/// this abstraction, so swapping the mock source for a real API/DB later is
/// a one-line binding change in the providers.
abstract interface class RecipeRepository {
  List<Recipe> all();

  Recipe byId(String id);

  /// Returns recipes matching the given profile + slot, honoring medical
  /// conditions for the patient archetype.
  List<Recipe> forProfile({
    required UserProfile profile,
    MealSlot? slot,
  });
}
