import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/domain/entities/macro_set.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';

/// Calorie total inside a ring split by where those calories come from.
///
/// The arc lengths are energy shares (4/4/9 kcal per gram), not gram weights,
/// so the ring reads as an honest breakdown of the number in its middle.
class MacroRing extends StatelessWidget {
  const MacroRing({
    super.key,
    required this.macros,
    required this.kcalLabel,
    this.size = 96,
  });

  final MacroSet macros;
  final String kcalLabel;
  final double size;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeOutCubic,
        builder: (context, t, _) => CustomPaint(
          painter: _MacroRingPainter(
            progress: t,
            shares: [
              macros.proteinShare,
              macros.carbsShare,
              macros.fatsShare,
            ],
            colors: [palette.protein, palette.carbs, palette.fat],
            track: palette.surfaceContainer,
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${macros.calories}',
                  style:
                      AppTypography.numeralLg.copyWith(color: palette.ink),
                ),
                Text(
                  kcalLabel,
                  style: AppTypography.labelSm
                      .copyWith(color: palette.inkSecondary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MacroRingPainter extends CustomPainter {
  const _MacroRingPainter({
    required this.progress,
    required this.shares,
    required this.colors,
    required this.track,
  });

  final double progress;
  final List<double> shares;
  final List<Color> colors;
  final Color track;

  static const double _stroke = 8;
  // A hairline of background between segments keeps them legible.
  static const double _gap = 0.04;

  @override
  void paint(Canvas canvas, Size size) {
    final center = (Offset.zero & size).center;
    final radius = (math.min(size.width, size.height) - _stroke) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = track
        ..style = PaintingStyle.stroke
        ..strokeWidth = _stroke,
    );

    var start = -math.pi / 2;
    for (var i = 0; i < shares.length; i++) {
      final sweep = 2 * math.pi * shares[i] * progress;
      if (sweep <= _gap) {
        start += sweep;
        continue;
      }
      canvas.drawArc(
        rect,
        start + _gap / 2,
        sweep - _gap,
        false,
        Paint()
          ..color = colors[i]
          ..style = PaintingStyle.stroke
          ..strokeWidth = _stroke
          ..strokeCap = StrokeCap.round,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_MacroRingPainter old) =>
      old.progress != progress || old.shares != shares;
}
