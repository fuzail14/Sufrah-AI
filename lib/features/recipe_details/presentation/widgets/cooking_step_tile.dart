import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/cooking_step.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// One instruction on the cooking timeline. The connector is drawn by the
/// tile itself so the rail stays continuous without a parent Stack.
class CookingStepTile extends StatelessWidget {
  const CookingStepTile({
    super.key,
    required this.step,
    required this.isAr,
    required this.minLabel,
    required this.isLast,
  });

  final CookingStep step;
  final bool isAr;
  final String minLabel;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 20,
            child: Column(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: palette.primaryContainer,
                  ),
                  child: Text(
                    '${step.order}',
                    style: AppTypography.labelXs.copyWith(
                      color: palette.onPrimary,
                      letterSpacing: 0,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: palette.outlineVariant.withOpacity(0.5),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.xl),
              child: Container(
                padding: palette.isDark
                    ? const EdgeInsets.all(AppSpacing.md)
                    : EdgeInsets.zero,
                decoration: palette.isDark
                    ? BoxDecoration(
                        color: palette.surfaceContainer,
                        borderRadius:
                            BorderRadius.circular(AppRadius.lg),
                        border: Border.fromBorderSide(palette.hairline),
                      )
                    : null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step.instruction(isAr),
                      style: AppTypography.bodyMd
                          .copyWith(color: palette.inkSecondary),
                    ),
                    if (step.hasTimer) ...[
                      const SizedBox(height: AppSpacing.xs),
                      _TimerChip(
                        label: '${step.timerMinutes} $minLabel',
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimerChip extends StatelessWidget {
  const _TimerChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs, vertical: 4),
      decoration: BoxDecoration(
        color: palette.surfaceLow,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Symbols.timer, size: 14, weight: 300, color: palette.primary),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTypography.labelSm.copyWith(color: palette.primary),
          ),
        ],
      ),
    );
  }
}
