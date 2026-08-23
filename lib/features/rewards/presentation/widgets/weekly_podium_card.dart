import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/weekly_board.dart';
import '../controllers/rewards_controller.dart';
import 'victory_card_sheet.dart';
import 'winner_portrait.dart';

/// Compact public board on Profile. A win opens the share card; otherwise
/// the full weekly board.
class WeeklyPodiumCard extends ConsumerWidget {
  const WeeklyPodiumCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final standing = ref.watch(homeStandingProvider);
    final palette = context.palette;

    return Material(
      color: palette.surface,
      borderRadius: AppRadius.card,
      child: InkWell(
        onTap: () {
          if (standing.onPodium) {
            showVictoryCardSheet(context, standing: standing);
          } else {
            context.push(AppRoutes.rewards);
          }
        },
        borderRadius: AppRadius.card,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: AppRadius.card,
            border: Border.fromBorderSide(palette.hairline),
            boxShadow: standing.onPodium
                ? [
                    BoxShadow(
                      color: palette.saffron.withOpacity(0.22),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : AppShadows.cardOf(palette),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        s.weeklyTop3,
                        style: AppTypography.bodyLg.copyWith(color: palette.ink),
                      ),
                    ),
                    Text(
                      standing.onPodium
                          ? s.onThePodium
                          : s.yourRank(standing.rank),
                      style: AppTypography.labelSm.copyWith(
                        color: standing.onPodium
                            ? palette.saffron
                            : palette.inkSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < 3; i++)
                      Expanded(
                        child: _MiniSeat(
                          entry: i < standing.podium.length
                              ? standing.podium[i]
                              : null,
                          place: i + 1,
                          youLabel: s.youLabel,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniSeat extends StatelessWidget {
  const _MiniSeat({
    required this.entry,
    required this.place,
    required this.youLabel,
  });

  final LeaderEntry? entry;
  final int place;
  final String youLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final ring = switch (place) {
      1 => palette.saffron,
      2 => palette.outline,
      _ => palette.fat,
    };

    return Column(
      children: [
        WinnerPortrait(
          entry: entry,
          size: place == 1 ? 56 : 46,
          ring: ring,
          glow: place == 1,
        ),
        const SizedBox(height: 6),
        Text(
          entry == null
              ? '—'
              : entry!.isYou
                  ? youLabel
                  : entry!.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: AppTypography.labelSm.copyWith(
            color: entry?.isYou == true ? palette.primary : palette.ink,
          ),
        ),
      ],
    );
  }
}
