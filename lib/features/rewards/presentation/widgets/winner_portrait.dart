import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/weekly_board.dart';

/// Circular winner photo with a place ring. Falls back to initials.
class WinnerPortrait extends StatelessWidget {
  const WinnerPortrait({
    super.key,
    required this.entry,
    required this.size,
    required this.ring,
    this.glow = false,
  });

  final LeaderEntry? entry;
  final double size;
  final Color ring;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final entry = this.entry;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: glow
            ? [
                BoxShadow(
                  color: ring.withOpacity(0.45),
                  blurRadius: 16,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: ring, width: size > 56 ? 3 : 2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: ClipOval(
            child: entry == null
                ? ColoredBox(
                    color: palette.surfaceLow,
                    child: Center(
                      child: Text(
                        '—',
                        style: AppTypography.labelBold
                            .copyWith(color: palette.inkSecondary),
                      ),
                    ),
                  )
                : Image.asset(
                    entry.photo,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => ColoredBox(
                      color: entry.isYou
                          ? palette.primaryTint
                          : palette.surfaceLow,
                      child: Center(
                        child: Text(
                          entry.initials,
                          style: AppTypography.labelBold.copyWith(
                            color: entry.isYou ? palette.primary : palette.ink,
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
