import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/repository_providers.dart';

/// Per-recipe "what I already have at home" state. Holds the set of ingredient
/// ids the user has checked off. Seeded with common pantry staples so the
/// checklist starts realistic.
///
/// Keyed by recipe id via a Notifier family, so each recipe keeps its own
/// checklist independently.
class ChecklistController extends FamilyNotifier<Set<String>, String> {
  @override
  Set<String> build(String arg) {
    final recipe = ref.read(recipeRepositoryProvider).byId(arg);
    return {
      for (final ing in recipe.ingredients)
        if (ing.commonlyStocked) ing.id,
    };
  }

  void toggle(String ingredientId) {
    final next = Set<String>.from(state);
    if (!next.add(ingredientId)) next.remove(ingredientId);
    state = next;
  }

  bool has(String ingredientId) => state.contains(ingredientId);
}

final checklistProvider =
    NotifierProvider.family<ChecklistController, Set<String>, String>(
  ChecklistController.new,
);
