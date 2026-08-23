import 'package:flutter/material.dart';

import '../domain/entities/recipe.dart';
import '../extensions/context_extensions.dart';
import '../theme/app_images.dart';

/// Editorial photograph for a dish.
///
/// The redesign is photography-led, so this replaces the emoji-on-gradient
/// placeholder everywhere a dish is shown. A scrim can be laid over the lower
/// portion so white overlay chrome stays legible against bright food shots.
class RecipePhoto extends StatelessWidget {
  const RecipePhoto({
    super.key,
    required this.recipe,
    this.hero = false,
    this.scrim = false,
    this.scrimStop = 0.4,
    this.scrimOpacity = 0.5,
  });

  final Recipe recipe;

  /// Prefer the dedicated full-bleed shot where one exists.
  final bool hero;
  final bool scrim;

  /// Fraction of the height the scrim fades out over, measured from the
  /// bottom edge.
  final double scrimStop;
  final double scrimOpacity;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final path = hero
        ? AppImages.heroForRecipe(recipe.id)
        : AppImages.forRecipe(recipe.id);

    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          path,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => ColoredBox(
            color: palette.surfaceContainer,
            child: Center(
              child: Text(
                recipe.emoji,
                style: const TextStyle(fontSize: 40),
              ),
            ),
          ),
        ),
        if (scrim)
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  // Dark theme fades into the sheet colour so the overlap
                  // does not flash a hard black band.
                  (Theme.of(context).brightness == Brightness.dark
                          ? palette.background
                          : Colors.black)
                      .withOpacity(scrimOpacity),
                  Colors.black.withOpacity(0),
                ],
                stops: [0, scrimStop],
              ),
            ),
          ),
      ],
    );
  }
}
