import 'package:flutter/material.dart';

import '../domain/entities/diet_tag.dart';
import '../domain/entities/recipe.dart';
import 'pill_tag.dart';
import '../theme/app_colors.dart';

/// The compact "🔥 450 kcal · 💪 35g" badge row used on planner cards.
class MacroBadges extends StatelessWidget {
  const MacroBadges({
    super.key,
    required this.recipe,
    required this.isAr,
    this.dense = true,
    this.showTopTag = true,
  });

  final Recipe recipe;
  final bool isAr;
  final bool dense;
  final bool showTopTag;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        PillTag(
          emoji: '🔥',
          label: '${recipe.macros.calories} ${isAr ? 'سعرة' : 'kcal'}',
          color: AppColors.calories,
          dense: dense,
        ),
        PillTag(
          emoji: '💪',
          label: '${recipe.macros.proteinG.round()}${isAr ? 'جم' : 'g'}',
          color: AppColors.protein,
          dense: dense,
        ),
        if (showTopTag && recipe.tags.isNotEmpty)
          PillTag(
            emoji: recipe.tags.first.emoji,
            label: recipe.tags.first.label(isAr),
            color: recipe.tags.first.color,
            dense: dense,
          ),
      ],
    );
  }
}
