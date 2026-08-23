import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/health_profile.dart';

/// Multi-select tile for a medical condition. Selected tiles drop their
/// shadow and sit on a tonal fill, so the chosen set reads as one recessed
/// group rather than a row of competing cards.
class ConditionTile extends StatelessWidget {
  const ConditionTile({
    super.key,
    required this.condition,
    required this.isAr,
    required this.selected,
    required this.onTap,
  });

  final HealthCondition condition;
  final bool isAr;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: selected ? palette.surfaceContainer : palette.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: selected
                  ? palette.primary.withOpacity(0.45)
                  : (palette.isDark
                      ? palette.outlineVariant
                      : palette.surfaceHigh),
            ),
            boxShadow: selected ? null : AppShadows.cardOf(palette),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected
                      ? palette.primary.withOpacity(0.1)
                      : palette.surfaceContainer,
                ),
                child: Icon(
                  condition.icon,
                  size: 28,
                  weight: 300,
                  color: selected ? palette.primary : palette.outline,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      condition.label(isAr),
                      style: AppTypography.labelBold.copyWith(
                        color: selected ? palette.primary : palette.ink,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      condition.description(isAr),
                      style: AppTypography.labelBold.copyWith(
                        fontWeight: FontWeight.w400,
                        height: 1.35,
                        color: palette.inkSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              _Checkbox(selected: selected),
            ],
          ),
        ),
      ),
    );
  }
}

class _Checkbox extends StatelessWidget {
  const _Checkbox({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? palette.primary : Colors.transparent,
        border: selected
            ? null
            : Border.all(color: palette.outlineVariant, width: 2),
      ),
      child: selected
          ? Icon(Symbols.check, size: 16, fill: 1, color: palette.onPrimary)
          : null,
    );
  }
}
