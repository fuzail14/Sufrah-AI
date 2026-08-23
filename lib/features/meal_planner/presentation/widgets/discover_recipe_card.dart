import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/recipe.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/ltr_text.dart';
import '../../../../core/widgets/recipe_photo.dart';

/// Grid tile for the Discover browse view: a tall 4:5 photograph carrying the
/// save action and cook time, with the dish and its macros below.
class DiscoverRecipeCard extends StatelessWidget {
  const DiscoverRecipeCard({
    super.key,
    required this.recipe,
    required this.isAr,
    required this.saved,
    required this.minLabel,
    required this.kcalLabel,
    required this.onTap,
    required this.onToggleSave,
  });

  final Recipe recipe;
  final bool isAr;
  final bool saved;
  final String minLabel;
  final String kcalLabel;
  final VoidCallback onTap;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(AppRadius.image),
          border: Border.fromBorderSide(palette.hairline),
          boxShadow: AppShadows.cardOf(palette),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 4 / 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  RecipePhoto(recipe: recipe, scrim: true),
                  PositionedDirectional(
                    top: AppSpacing.sm,
                    end: AppSpacing.sm,
                    child: _SaveButton(
                      saved: saved,
                      onTap: onToggleSave,
                    ),
                  ),
                  PositionedDirectional(
                    bottom: AppSpacing.sm,
                    start: AppSpacing.sm,
                    child: _TimeBadge(
                      label: '${recipe.totalMinutes} $minLabel',
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name(isAr),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.forLocale(
                      AppTypography.bodyLg,
                      isAr: isAr,
                    ).copyWith(
                      color: palette.ink,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _MacroChip(
                        label: '${recipe.macros.calories} $kcalLabel',
                        dot: palette.outlineVariant,
                        background: palette.surfaceLow,
                        foreground: palette.inkSecondary,
                      ),
                      _MacroChip(
                        label:
                            '${recipe.macros.proteinG.round()}g ${isAr ? 'ب' : 'P'}',
                        dot: palette.primary,
                        background: palette.primary.withOpacity(0.1),
                        foreground: palette.primary,
                      ),
                      _MacroChip(
                        label:
                            '${recipe.macros.carbsG.round()}g ${isAr ? 'ك' : 'C'}',
                        dot: palette.saffron,
                        background: palette.saffron.withOpacity(0.15),
                        foreground: palette.isDark
                            ? palette.saffron
                            : palette.onSaffronContainer,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SaveButton extends StatelessWidget {
  const _SaveButton({required this.saved, required this.onTap});

  final bool saved;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Semantics(
      button: true,
      toggled: saved,
      child: GestureDetector(
        onTap: onTap,
        child: ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              width: 32,
              height: 32,
              color: palette.surface.withOpacity(0.8),
              child: Icon(
                Symbols.favorite,
                size: 18,
                weight: 400,
                fill: saved ? 1 : 0,
                color: saved ? palette.error : palette.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TimeBadge extends StatelessWidget {
  const _TimeBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          color: palette.surface.withOpacity(0.8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Symbols.schedule,
                  size: 12, weight: 400, color: palette.inkSecondary),
              const SizedBox(width: 4),
              Text(
                label,
                style: AppTypography.labelSm.copyWith(color: palette.ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MacroChip extends StatelessWidget {
  const _MacroChip({
    required this.label,
    required this.dot,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color dot;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(shape: BoxShape.circle, color: dot),
          ),
          const SizedBox(width: 4),
          LtrText(
            label,
            style: AppTypography.labelXs.copyWith(
              color: foreground,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }
}
