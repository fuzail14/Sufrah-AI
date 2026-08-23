import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../onboarding_profile/domain/health_profile.dart';
import '../../domain/weekly_board.dart';
import 'winner_portrait.dart';

/// The 4:5 card people post. Unlocked only when [standing.onPodium].
class VictoryShareCard extends StatelessWidget {
  const VictoryShareCard({
    super.key,
    required this.standing,
    required this.s,
    this.locked = false,
  });

  final WeeklyStanding standing;
  final AppStrings s;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final you = standing.you;
    final rank = standing.rank;

    final card = AspectRatio(
      aspectRatio: 4 / 5,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.sheetRadius),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              palette.primary,
              palette.primaryContainer,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: palette.saffron.withOpacity(0.28),
              blurRadius: 32,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        child: Stack(
          children: [
            PositionedDirectional(
              top: -40,
              end: -30,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.06),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
              child: Column(
                children: [
                  Text(
                    s.appName.toUpperCase(),
                    style: AppTypography.forLocale(
                      AppTypography.labelSm,
                      isAr: s.isAr,
                    ).copyWith(
                      color: Colors.white.withOpacity(0.7),
                      letterSpacing: s.isAr ? 0 : 1.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    s.thisWeek,
                    style: AppTypography.labelBold.copyWith(
                      color: palette.saffronContainer,
                    ),
                  ),
                  const Spacer(),
                  WinnerPortrait(
                    entry: you,
                    size: 112,
                    ring: palette.saffronContainer,
                    glow: !locked,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '#$rank',
                    style: AppTypography.displayLg.copyWith(
                      color: Colors.white,
                      fontSize: 56,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    you.name,
                    textAlign: TextAlign.center,
                    style: AppTypography.displayMd.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    standing.onPodium
                        ? s.victoryHeadline
                        : s.almostYours,
                    textAlign: TextAlign.center,
                    style: AppTypography.bodyMd.copyWith(
                      color: Colors.white.withOpacity(0.84),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${s.daysAccepted(you.score)}  ·  ${standing.category.label(s.isAr)}',
                    textAlign: TextAlign.center,
                    style: AppTypography.labelSm.copyWith(
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    if (!locked) return card;

    return Stack(
      children: [
        ColorFiltered(
          colorFilter: const ColorFilter.mode(
            Color(0x66FFFFFF),
            BlendMode.saturation,
          ),
          child: card,
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.sheetRadius),
              color: Colors.black.withOpacity(0.28),
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.lock_outline,
                    color: Colors.white.withOpacity(0.92),
                    size: 28,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.cardLocked,
                    textAlign: TextAlign.center,
                    style: AppTypography.labelBold.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
