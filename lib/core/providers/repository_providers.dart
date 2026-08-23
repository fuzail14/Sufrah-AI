import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/recipe_repository_impl.dart';
import '../domain/repositories/recipe_repository.dart';

/// Single seam where the data source is bound. Overriding this provider in a
/// test or swapping to an API implementation is all that's needed later.
final recipeRepositoryProvider = Provider<RecipeRepository>(
  (ref) => const MockRecipeRepository(),
);
