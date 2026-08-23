import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/macro_set.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/ltr_text.dart';
import '../../domain/nutrition_targets.dart';

/// The day's energy against target as a ring, with the three macros as
/// linear meters underneath.
class DailyTargetsCard extends StatelessWidget {
  const DailyTargetsCard({
    super.key,
    required this.title,
    required this.actual,
    required this.targets,
    required this.regenerateLabel,
    required this.onRegenerate,
    required this.proteinLabel,
    required this.carbsLabel,
    required this.fatLabel,
    required this.kcalLabel,
  });

  final String title;
  final MacroSet actual;
  final NutritionTargets targets;
  final String regenerateLabel;
  final VoidCallback onRegenerate;
  final String proteinLabel;
  final String carbsLabel;
  final String fatLabel;
  final String kcalLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.card,
        border: Border.fromBorderSide(palette.hairline),
        boxShadow: AppShadows.cardOf(palette),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyLg.copyWith(color: palette.ink),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              _RegenerateButton(
                label: regenerateLabel,
                onTap: onRegenerate,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Center(
            child: _CalorieRing(
              calories: actual.calories,
              target: targets.calories,
              kcalLabel: kcalLabel,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          _MacroMeter(
            label: proteinLabel,
            grams: actual.proteinG,
            target: targets.proteinG,
            color: palette.protein,
          ),
          const SizedBox(height: AppSpacing.md),
          _MacroMeter(
            label: carbsLabel,
            grams: actual.carbsG,
            target: targets.carbsG,
            color: palette.carbs,
          ),
          const SizedBox(height: AppSpacing.md),
          _MacroMeter(
            label: fatLabel,
            grams: actual.fatsG,
            target: targets.fatsG,
            color: palette.fat,
          ),
        ],
      ),
    );
  }
}

class _RegenerateButton extends StatelessWidget {
  const _RegenerateButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Material(
      color: palette.surfaceLow,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: 6,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Symbols.auto_awesome,
                  size: 16, weight: 400, color: palette.primary),
              const SizedBox(width: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.labelSm.copyWith(color: palette.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CalorieRing extends StatelessWidget {
  const _CalorieRing({
    required this.calories,
    required this.target,
    required this.kcalLabel,
  });

  final int calories;
  final int target;
  final String kcalLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final progress = target == 0 ? 0.0 : (calories / target).clamp(0.0, 1.0);
    // Overshooting the target is a warning, not an achievement.
    final overTarget = calories > target;

    return SizedBox(
      width: 128,
      height: 128,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: progress),
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) => CustomPaint(
          painter: _RingPainter(
            progress: value,
            track: palette.isDark
                ? palette.primaryContainer.withOpacity(0.2)
                : palette.surfaceContainer,
            color: overTarget
                ? palette.saffron
                : (palette.isDark
                    ? palette.primary
                    : palette.primaryContainer),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LtrText(
                  _grouped(calories),
                  style: AppTypography.numeralXl.copyWith(color: palette.ink),
                ),
                const SizedBox(height: AppSpacing.xxs),
                LtrText(
                  '/ ${_grouped(target)} $kcalLabel',
                  style:
                      AppTypography.labelSm.copyWith(color: palette.outline),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _grouped(int value) {
    final digits = value.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.track,
    required this.color,
  });

  final double progress;
  final Color track;
  final Color color;

  static const double _stroke = 8;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = (math.min(size.width, size.height) - _stroke) / 2;

    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke;

    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);
    if (progress <= 0) return;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      // Start at twelve o'clock.
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.color != color || old.track != track;
}

class _MacroMeter extends StatelessWidget {
  const _MacroMeter({
    required this.label,
    required this.grams,
    required this.target,
    required this.color,
  });

  final String label;
  final double grams;
  final double target;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final progress = target == 0 ? 0.0 : (grams / target).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTypography.labelSm.copyWith(color: palette.outline),
              ),
            ),
            LtrText(
              '${grams.round()}g',
              style: AppTypography.numeralBody.copyWith(color: palette.ink),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xs),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => LinearProgressIndicator(
              value: value,
              minHeight: 6,
              backgroundColor:
                  color.withOpacity(palette.isDark ? 0.15 : 0.1),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ),
      ],
    );
  }
}
