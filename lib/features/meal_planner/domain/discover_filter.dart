import '../../../core/domain/entities/diet_tag.dart';
import '../../../core/domain/entities/meal_slot.dart';
import '../../../core/domain/entities/recipe.dart';
import '../../onboarding_profile/domain/health_profile.dart';

/// The quick filters offered above the Discover grid.
///
/// Each case owns its own predicate so the screen stays a pure projection of
/// the selected filter and never grows a switch of its own.
enum DiscoverFilter {
  all,
  breakfast,
  lunch,
  dinner,
  highProtein,
  lowGi,
  glutenFree,
  traditional,
  keto,
  sugarFree,
  under30;

  String label(bool isAr) => switch (this) {
        DiscoverFilter.all => isAr ? 'الكل' : 'All',
        DiscoverFilter.breakfast => MealSlot.breakfast.label(isAr),
        DiscoverFilter.lunch => MealSlot.lunch.label(isAr),
        DiscoverFilter.dinner => MealSlot.dinner.label(isAr),
        DiscoverFilter.highProtein => DietTag.highProtein.label(isAr),
        DiscoverFilter.lowGi => DietTag.lowGi.label(isAr),
        DiscoverFilter.glutenFree => DietTag.glutenFree.label(isAr),
        DiscoverFilter.traditional => DietTag.traditional.label(isAr),
        DiscoverFilter.keto => DietTag.keto.label(isAr),
        DiscoverFilter.sugarFree => DietTag.sugarFree.label(isAr),
        DiscoverFilter.under30 => isAr ? 'أقل من ٣٠ دقيقة' : 'Under 30 min',
      };

  bool matches(Recipe recipe) => switch (this) {
        DiscoverFilter.all => true,
        DiscoverFilter.breakfast => recipe.servesSlot(MealSlot.breakfast),
        DiscoverFilter.lunch => recipe.servesSlot(MealSlot.lunch),
        DiscoverFilter.dinner => recipe.servesSlot(MealSlot.dinner),
        DiscoverFilter.highProtein =>
          recipe.tags.contains(DietTag.highProtein),
        DiscoverFilter.lowGi => recipe.tags.contains(DietTag.lowGi),
        DiscoverFilter.glutenFree => recipe.tags.contains(DietTag.glutenFree),
        DiscoverFilter.traditional =>
          recipe.tags.contains(DietTag.traditional),
        DiscoverFilter.keto => recipe.respects(HealthCondition.keto) ||
            recipe.tags.contains(DietTag.keto),
        DiscoverFilter.sugarFree => recipe.respects(HealthCondition.sugarFree),
        DiscoverFilter.under30 => recipe.totalMinutes < 30,
      };
}
