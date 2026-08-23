import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/meal_slot.dart';
import '../../../../core/domain/entities/recipe.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/ltr_text.dart';
import '../../../../core/widgets/recipe_photo.dart';

/// A planned meal: full-bleed photograph, the dish, its three vital stats and
/// the two actions that matter — replace it, or read it.
class MealSuggestionCard extends StatelessWidget {
  const MealSuggestionCard({
    super.key,
    required this.slot,
    required this.recipe,
    required this.isAr,
    required this.swapLabel,
    required this.detailsLabel,
    required this.minLabel,
    required this.kcalLabel,
    required this.proteinShortLabel,
    required this.onTap,
    required this.onSwap,
  });

  final MealSlot slot;
  final Recipe recipe;
  final bool isAr;
  final String swapLabel;
  final String detailsLabel;
  final String minLabel;
  final String kcalLabel;
  final String proteinShortLabel;
  final VoidCallback onTap;
  final VoidCallback onSwap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.card,
        border: Border.fromBorderSide(palette.hairline),
        boxShadow: AppShadows.cardOf(palette),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onTap,
            child: SizedBox(
              height: 192,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  RecipePhoto(recipe: recipe, scrim: true, scrimOpacity: 0.6),
                  PositionedDirectional(
                    top: AppSpacing.md,
                    start: AppSpacing.md,
                    child: _SlotBadge(label: slot.label(isAr), isAr: isAr),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    recipe.name(isAr),
                    style: AppTypography.forLocale(
                      AppTypography.titleLg,
                      isAr: isAr,
                    ).copyWith(color: palette.ink),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                _StatRow(
                  items: [
                    (Symbols.schedule, '${recipe.totalMinutes} $minLabel'),
                    (
                      Symbols.local_fire_department,
                      '${recipe.macros.calories} $kcalLabel'
                    ),
                    (
                      Symbols.fitness_center,
                      '${recipe.macros.proteinG.round()}$proteinShortLabel'
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: _CardButton(
                        label: swapLabel,
                        onTap: onSwap,
                        filled: false,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _CardButton(
                        label: detailsLabel,
                        onTap: onTap,
                        filled: true,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SlotBadge extends StatelessWidget {
  const _SlotBadge({required this.label, required this.isAr});

  final String label;
  final bool isAr;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: 6,
          ),
          color: palette.surface.withOpacity(0.8),
          child: Text(
            isAr ? label : label.toUpperCase(),
            style: AppTypography.forLocale(
              AppTypography.labelXs,
              isAr: isAr,
            ).copyWith(color: palette.ink),
          ),
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({required this.items});

  final List<(IconData, String)> items;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) ...[
            const SizedBox(width: AppSpacing.sm),
            Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: palette.outlineVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
          Icon(items[i].$1, size: 18, weight: 300, color: palette.outline),
          const SizedBox(width: 6),
          Flexible(
            child: LtrText(
              items[i].$2,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelSm
                  .copyWith(color: palette.inkSecondary),
            ),
          ),
        ],
      ],
    );
  }
}

class _CardButton extends StatelessWidget {
  const _CardButton({
    required this.label,
    required this.onTap,
    required this.filled,
  });

  final String label;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Material(
      color: filled
          ? (palette.isDark ? palette.surfaceContainer : palette.surfaceLow)
          : Colors.transparent,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.button,
        side: filled
            ? BorderSide.none
            : BorderSide(color: palette.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.labelBold.copyWith(
              color: filled ? palette.primary : palette.ink,
            ),
          ),
        ),
      ),
    );
  }
}
