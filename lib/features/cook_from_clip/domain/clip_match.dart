import '../../../core/domain/entities/recipe.dart';

/// Where a pasted link came from. We can detect the host today; we cannot
/// watch the file. Instagram and TikTok block that without a partner API.
enum ClipPlatform { instagram, tiktok, youtube, other, none }

ClipPlatform detectClipPlatform(String raw) {
  final lower = raw.trim().toLowerCase();
  if (lower.isEmpty) return ClipPlatform.none;
  if (lower.contains('instagram.com') || lower.contains('instagr.am')) {
    return ClipPlatform.instagram;
  }
  if (lower.contains('tiktok.com')) return ClipPlatform.tiktok;
  if (lower.contains('youtube.com') || lower.contains('youtu.be')) {
    return ClipPlatform.youtube;
  }
  final uri = Uri.tryParse(lower);
  if (uri != null && (uri.hasScheme && (uri.host.isNotEmpty))) {
    return ClipPlatform.other;
  }
  return ClipPlatform.none;
}

/// Saudi / kitchen aliases so "كبسة" and "kabsa" hit the same dish.
const Map<String, List<String>> kDishAliases = {
  'kabsa': ['kabsa', 'كبسة'],
  'mandi': ['mandi', 'مندي'],
  'tawook': ['tawook', 'tawouk', 'shish', 'شيش', 'طاووق'],
  'foul': ['foul', 'ful', 'فول'],
  'jareesh': ['jareesh', 'جريش'],
  'saleeg': ['saleeg', 'سليق'],
  'adas': ['adas', 'lentil', 'عدس', 'شوربة'],
  'hammour': ['hammour', 'هامور'],
  'oats': ['oats', 'شوفان'],
  'quinoa': ['quinoa', 'كينوا'],
  'stew': ['stew', 'zucchini', 'كوسا'],
  'skewer': ['skewer', 'skewers', 'أسياخ'],
  'dates': ['date', 'dates', 'تمر'],
};

Set<String> clipTokens(String raw) {
  final parts = raw.toLowerCase().split(
        RegExp(r'[^\p{L}\p{N}]+', unicode: true),
      );
  final tokens = <String>{
    for (final p in parts)
      if (p.length >= 2) p,
  };
  for (final aliases in kDishAliases.values) {
    if (aliases.any(tokens.contains)) {
      tokens.addAll(aliases);
    }
  }
  return tokens;
}

int scoreRecipe(Recipe recipe, Set<String> tokens) {
  if (tokens.isEmpty) return 0;
  final hay = [
    recipe.id,
    recipe.nameEn,
    recipe.nameAr,
    recipe.descriptionEn,
    recipe.descriptionAr,
    for (final i in recipe.ingredients) ...[i.nameEn, i.nameAr],
  ].join(' ').toLowerCase();

  var score = 0;
  for (final token in tokens) {
    if (recipe.nameEn.toLowerCase().contains(token) ||
        recipe.nameAr.contains(token)) {
      score += 4;
    } else if (hay.contains(token)) {
      score += 1;
    }
  }
  return score;
}

List<Recipe> matchRecipes({
  required List<Recipe> catalog,
  required String url,
  required String caption,
  int limit = 3,
}) {
  final tokens = clipTokens('$caption $url');
  if (tokens.isEmpty) return const [];
  final ranked = [
    for (final recipe in catalog)
      (recipe: recipe, score: scoreRecipe(recipe, tokens)),
  ]..sort((a, b) => b.score.compareTo(a.score));
  return ranked
      .where((e) => e.score > 0)
      .take(limit)
      .map((e) => e.recipe)
      .toList(growable: false);
}
