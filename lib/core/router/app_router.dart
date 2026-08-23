import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/checkout_bridge/presentation/screens/basket_screen.dart';
import '../../features/meal_planner/presentation/screens/discover_screen.dart';
import '../../features/meal_planner/presentation/screens/meal_planner_screen.dart';
import '../../features/onboarding_profile/presentation/controllers/profile_controller.dart';
import '../../features/onboarding_profile/presentation/screens/account_screen.dart';
import '../../features/onboarding_profile/presentation/screens/health_conditions_screen.dart';
import '../../features/onboarding_profile/presentation/screens/onboarding_profile_screen.dart';
import '../../features/recipe_details/presentation/screens/recipe_details_screen.dart';
import '../../features/rewards/presentation/screens/weekly_rewards_screen.dart';
import '../../features/subscription/presentation/screens/subscription_screen.dart';
import '../../features/cook_from_clip/presentation/screens/cook_from_clip_screen.dart';
import 'app_routes.dart';
import 'app_shell.dart';

/// The app's GoRouter, exposed as a provider so it can react to Riverpod state
/// (onboarding gate) and be overridden in tests.
final routerProvider = Provider<GoRouter>((ref) {
  // Bridges Riverpod -> Listenable so GoRouter re-evaluates redirects when the
  // onboarding status changes.
  final refresh = ValueNotifier<bool>(false);
  ref.listen(hasCompletedOnboardingProvider, (_, next) => refresh.value = next);
  ref.onDispose(refresh.dispose);

  final rootKey = GlobalKey<NavigatorState>();
  final shellKey = GlobalKey<NavigatorState>();

  return GoRouter(
    navigatorKey: rootKey,
    initialLocation: AppRoutes.planner,
    refreshListenable: refresh,
    redirect: (context, state) {
      final done = ref.read(hasCompletedOnboardingProvider);
      // Both onboarding steps live under the same path prefix.
      final onOnboarding =
          state.matchedLocation.startsWith(AppRoutes.onboarding);
      if (!done && !onOnboarding) return AppRoutes.onboarding;
      if (done && onOnboarding) return AppRoutes.planner;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        name: AppRoutes.nOnboarding,
        builder: (context, state) => const OnboardingProfileScreen(),
        routes: [
          GoRoute(
            path: 'conditions',
            name: AppRoutes.nConditions,
            builder: (context, state) => const HealthConditionsScreen(),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.recipe,
        name: AppRoutes.nRecipe,
        parentNavigatorKey: rootKey,
        builder: (context, state) => RecipeDetailsScreen(
          recipeId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.rewards,
        name: AppRoutes.nRewards,
        parentNavigatorKey: rootKey,
        builder: (context, state) => const WeeklyRewardsScreen(),
      ),
      GoRoute(
        path: AppRoutes.subscription,
        name: AppRoutes.nSubscription,
        parentNavigatorKey: rootKey,
        builder: (context, state) => const SubscriptionScreen(),
      ),
      GoRoute(
        path: AppRoutes.cookFromClip,
        name: AppRoutes.nCookFromClip,
        parentNavigatorKey: rootKey,
        builder: (context, state) => const CookFromClipScreen(),
      ),
      // Persistent bottom-nav shell with an IndexedStack per branch.
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            navigatorKey: shellKey,
            routes: [
              GoRoute(
                path: AppRoutes.planner,
                name: AppRoutes.nPlanner,
                builder: (context, state) => const MealPlannerScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.discover,
                name: AppRoutes.nDiscover,
                builder: (context, state) => const DiscoverScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.basket,
                name: AppRoutes.nBasket,
                builder: (context, state) => const BasketScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.account,
                name: AppRoutes.nAccount,
                builder: (context, state) => const AccountScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
