import 'package:flutter/material.dart';

import '../domain/entities/recipe.dart';
import '../theme/app_spacing.dart';

/// Emoji-on-gradient "photo" stand-in. Keeps the UI rich and colorful without
/// bundling image assets, and gives each dish a distinct identity via its
/// accent color.
class RecipeHero extends StatelessWidget {
  const RecipeHero({
    super.key,
    required this.recipe,
    this.size = 64,
    this.radius = AppRadius.md,
    this.emojiScale = 0.5,
  });

  final Recipe recipe;
  final double size;
  final double radius;
  final double emojiScale;

  @override
  Widget build(BuildContext context) {
    final accent = Color(recipe.accentHex);
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [accent.withOpacity(0.9), accent.withOpacity(0.55)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(radius),
      ),
      alignment: Alignment.center,
      child: Text(
        recipe.emoji,
        style: TextStyle(fontSize: size * emojiScale),
      ),
    );
  }
}
