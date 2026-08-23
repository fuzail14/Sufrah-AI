import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/domain/entities/ingredient.dart';
import '../../../../core/providers/repository_providers.dart';
import '../../../recipe_details/presentation/controllers/checklist_controller.dart';
import '../../domain/basket_line.dart';

/// Holds which recipes have been thrown into the basket. Kept as ids so the
/// basket stays in sync if the underlying recipe data ever changes.
class BasketController extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void addRecipe(String recipeId) {
    state = {...state, recipeId};
  }

  void addAll(Iterable<String> recipeIds) {
    state = {...state, ...recipeIds};
  }

  void removeRecipe(String recipeId) {
    state = {...state}..remove(recipeId);
  }

  void clear() => state = {};
}

final basketControllerProvider =
    NotifierProvider<BasketController, Set<String>>(BasketController.new);

/// Aggregates every basket recipe's *missing* ingredients (i.e. not checked
/// as "have at home") into merged, aisle-grouped [BasketLine]s.
final basketLinesProvider = Provider<List<BasketLine>>((ref) {
  final recipeIds = ref.watch(basketControllerProvider);
  final repo = ref.watch(recipeRepositoryProvider);

  final merged = <String, ({Ingredient ing, double qty, int count})>{};

  for (final id in recipeIds) {
    final recipe = repo.byId(id);
    final stocked = ref.watch(checklistProvider(id));
    for (final ing in recipe.ingredients) {
      if (stocked.contains(ing.id)) continue; // already at home
      final existing = merged[ing.id];
      merged[ing.id] = existing == null
          ? (ing: ing, qty: ing.quantity, count: 1)
          : (ing: ing, qty: existing.qty + ing.quantity, count: existing.count + 1);
    }
  }

  final lines = merged.values
      .map((e) => BasketLine(
            ingredient: e.ing,
            totalQuantity: e.qty,
            recipeCount: e.count,
          ))
      .toList();

  // Stable order by aisle for a tidy, shop-able list.
  lines.sort((a, b) => a.aisle.index.compareTo(b.aisle.index));
  return lines;
});

/// Ingredients the shopper has already picked up, ticked off while walking
/// the aisles. Purely a display state — ticked lines still export.
class BasketTickController extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void toggle(String ingredientId) {
    final next = Set<String>.from(state);
    if (!next.add(ingredientId)) next.remove(ingredientId);
    state = next;
  }

  void clear() => state = {};
}

final basketTicksProvider =
    NotifierProvider<BasketTickController, Set<String>>(
  BasketTickController.new,
);

/// Distinct grocery aisles present in the current basket, in enum order.
final basketAislesProvider = Provider<List<GroceryAisle>>((ref) {
  final lines = ref.watch(basketLinesProvider);
  final aisles = <GroceryAisle>{for (final l in lines) l.aisle};
  final sorted = aisles.toList()..sort((a, b) => a.index.compareTo(b.index));
  return sorted;
});
