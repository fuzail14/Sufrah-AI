/// Centralized, typed route definitions. Keeping paths + names in one place
/// avoids stringly-typed navigation scattered across the app.
class AppRoutes {
  const AppRoutes._();

  static const String onboarding = '/profile';

  /// Second onboarding step. Nested under [onboarding] so the router's
  /// gate can treat the whole flow as one section.
  static const String conditions = '/profile/conditions';

  static const String planner = '/planner';
  static const String discover = '/discover';
  static const String basket = '/basket';
  static const String account = '/account';

  // Recipe detail is pushed full-screen. `:id` binds to a recipe id.
  static const String recipe = '/recipe/:id';
  static String recipePath(String id) => '/recipe/$id';

  static const String rewards = '/rewards';
  static const String subscription = '/subscription';
  static const String cookFromClip = '/cook-from-clip';

  // Route names (for pushNamed / typed navigation).
  static const String nOnboarding = 'onboarding';
  static const String nConditions = 'conditions';
  static const String nPlanner = 'planner';
  static const String nDiscover = 'discover';
  static const String nBasket = 'basket';
  static const String nAccount = 'account';
  static const String nRecipe = 'recipe';
  static const String nRewards = 'rewards';
  static const String nSubscription = 'subscription';
  static const String nCookFromClip = 'cookFromClip';
}
