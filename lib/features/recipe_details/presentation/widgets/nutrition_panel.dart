import 'package:flutter/material.dart';

import '../../../../core/domain/entities/macro_set.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/ltr_text.dart';
import 'macro_ring.dart';

/// The "Nutrition Facts" card: energy ring on one side, a colour-keyed macro
/// legend on the other. Per serving.
class NutritionPanel extends StatelessWidget {
  const NutritionPanel({
    super.key,
    required this.macros,
    required this.s,
  });

  final MacroSet macros;
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: palette.isDark ? palette.surfaceContainer : palette.surface,
        borderRadius: AppRadius.card,
        border: Border.fromBorderSide(palette.hairline),
        boxShadow: AppShadows.cardOf(palette),
      ),
      child: Row(
        children: [
          MacroRing(macros: macros, kcalLabel: s.kcal),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              children: [
                _MacroLegendRow(
                  label: s.protein,
                  grams: macros.proteinG,
                  color: palette.protein,
                ),
                const SizedBox(height: AppSpacing.sm),
                _MacroLegendRow(
                  label: s.carbs,
                  grams: macros.carbsG,
                  color: palette.carbs,
                ),
                const SizedBox(height: AppSpacing.sm),
                _MacroLegendRow(
                  label: s.fat,
                  grams: macros.fatsG,
                  color: palette.fat,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MacroLegendRow extends StatelessWidget {
  const _MacroLegendRow({
    required this.label,
    required this.grams,
    required this.color,
  });

  final String label;
  final double grams;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            label,
            style:
                AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
          ),
        ),
        LtrText(
          '${grams.round()}g',
          style: AppTypography.labelBold.copyWith(color: palette.ink),
        ),
      ],
    );
  }
}
