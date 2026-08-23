import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/domain/entities/recipe.dart';
import '../../../../core/providers/repository_providers.dart';
import '../../../onboarding_profile/presentation/controllers/profile_controller.dart';
import '../../domain/discover_filter.dart';

/// Free-text search over dish names and ingredients.
class DiscoverQueryController extends Notifier<String> {
  @override
  String build() => '';

  void set(String value) => state = value;

  void clear() => state = '';
}

final discoverQueryProvider =
    NotifierProvider<DiscoverQueryController, String>(
  DiscoverQueryController.new,
);

class DiscoverFilterController extends Notifier<DiscoverFilter> {
  @override
  DiscoverFilter build() => DiscoverFilter.all;

  void select(DiscoverFilter filter) => state = filter;
}

final discoverFilterProvider =
    NotifierProvider<DiscoverFilterController, DiscoverFilter>(
  DiscoverFilterController.new,
);

/// Saved dishes, keyed by recipe id.
class FavoritesController extends Notifier<Set<String>> {
  @override
  Set<String> build() => const {};

  void toggle(String recipeId) {
    final next = Set<String>.from(state);
    if (!next.add(recipeId)) next.remove(recipeId);
    state = next;
  }
}

final favoritesProvider =
    NotifierProvider<FavoritesController, Set<String>>(
  FavoritesController.new,
);

/// Everything the active profile allows, narrowed by the chip and the search
/// box. Profile filtering runs first so a search can never surface a dish the
/// user's condition rules out.
final discoverResultsProvider = Provider<List<Recipe>>((ref) {
  final profile = ref.watch(profileControllerProvider);
  final repo = ref.watch(recipeRepositoryProvider);
  final filter = ref.watch(discoverFilterProvider);
  final query = ref.watch(discoverQueryProvider).trim().toLowerCase();

  return repo
      .forProfile(profile: profile)
      .where(filter.matches)
      .where((r) => query.isEmpty || _matchesQuery(r, query))
      .toList();
});

bool _matchesQuery(Recipe recipe, String query) {
  if (recipe.nameEn.toLowerCase().contains(query)) return true;
  if (recipe.nameAr.contains(query)) return true;
  return recipe.ingredients.any(
    (i) => i.nameEn.toLowerCase().contains(query) || i.nameAr.contains(query),
  );
}
