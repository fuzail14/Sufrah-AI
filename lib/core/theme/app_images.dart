/// Bundled photography from the design system export.
///
/// The redesign is photography-led, so every recipe resolves to a real image
/// instead of the emoji-on-gradient placeholder the first build shipped with.
class AppImages {
  const AppImages._();

  static const String _food = 'assets/images/food';
  static const String _people = 'assets/images/people';
  static const String _profiles = 'assets/images/profiles';
  static const String _brand = 'assets/images/brand';

  // Onboarding archetypes
  static const String profileGym = '$_profiles/profile_gym.jpg';
  static const String profileMedical = '$_profiles/profile_medical.jpg';
  static const String profileEveryday = '$_profiles/profile_everyday.jpg';

  // People
  static const String avatarUser = '$_people/avatar_user.jpg';
  static const String avatarUserAlt = '$_people/avatar_user_alt.jpg';
  static const String avatarProfile = '$_people/avatar_profile.jpg';
  static const String avatarProfileAlt = '$_people/avatar_profile_alt.jpg';

  // Brand / partners
  static const String noonLogo = '$_brand/noon_logo.jpg';

  // Editorial fillers
  static const String emptyBasket = '$_food/empty_basket.jpg';
  static const String spicesMacro = '$_food/spices_macro.jpg';
  static const String ingredientsFlatlay = '$_food/ingredients_flatlay.jpg';

  /// Card/grid imagery keyed by recipe id.
  static const Map<String, String> _byRecipeId = {
    'foul-power-bowl': '$_food/foul_eggs_bowl.jpg',
    'oats-dates-labneh': '$_food/oats_dates_labneh.jpg',
    'quinoa-date-porridge': '$_food/quinoa_bowl.jpg',
    'healthy-kabsa': '$_food/chicken_kabsa.jpg',
    'gym-shish-tawook': '$_food/shish_tawook.jpg',
    'gf-jareesh': '$_food/jareesh.jpg',
    'low-sodium-saleeg': '$_food/saleeg.jpg',
    'shorbat-adas': '$_food/shorbat_adas.jpg',
    'grilled-hammour': '$_food/grilled_hammour.jpg',
    'veggie-chicken-skewers': '$_food/halloumi_salad.jpg',
    'chicken-mandi': '$_food/chicken_mandi.jpg',
    'zucchini-chicken-stew': '$_food/zucchini_chicken_stew.jpg',
  };

  /// Full-bleed detail header imagery, where a dedicated shot exists.
  static const Map<String, String> _heroByRecipeId = {
    'healthy-kabsa': '$_food/chicken_kabsa_hero.jpg',
    'chicken-mandi': '$_food/lamb_kabsa.jpg',
    'grilled-hammour': '$_food/salmon_fillet.jpg',
    'oats-dates-labneh': '$_food/avocado_toast.jpg',
  };

  static String forRecipe(String recipeId) =>
      _byRecipeId[recipeId] ?? ingredientsFlatlay;

  static String heroForRecipe(String recipeId) =>
      _heroByRecipeId[recipeId] ?? forRecipe(recipeId);
}
