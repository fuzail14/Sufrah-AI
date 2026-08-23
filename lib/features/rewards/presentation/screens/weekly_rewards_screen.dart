import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/services/app_share.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../onboarding_profile/domain/health_profile.dart';
import '../../domain/weekly_board.dart';
import '../controllers/rewards_controller.dart';
import '../widgets/victory_card_sheet.dart';
import '../widgets/winner_portrait.dart';

class WeeklyRewardsScreen extends ConsumerWidget {
  const WeeklyRewardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final palette = context.palette;
    final standing = ref.watch(weeklyStandingProvider);
    final category = ref.watch(boardCategoryControllerProvider);

    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        backgroundColor: palette.background,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          tooltip: s.back,
          onPressed: () => context.pop(),
          icon: Transform.flip(
            flipX: Directionality.of(context) == TextDirection.rtl,
            child: Icon(Symbols.arrow_back, color: palette.ink),
          ),
        ),
        title: Text(
          s.weeklyTop3,
          style: AppTypography.titleMd.copyWith(color: palette.ink),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.marginMobile,
          AppSpacing.sm,
          AppSpacing.marginMobile,
          AppSpacing.stackXl,
        ),
        children: [
          Text(
            s.weeklyTop3Hint,
            style: AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final type in kBoardCategories)
                ChoiceChip(
                  label: Text(type.label(s.isAr)),
                  selected: category == type,
                  onSelected: (_) => ref
                      .read(boardCategoryControllerProvider.notifier)
                      .select(type),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.stackLg),
          _Podium(standing: standing, s: s),
          const SizedBox(height: AppSpacing.stackLg),
          _YouCard(standing: standing, s: s),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => showVictoryCardSheet(
                context,
                standing: standing,
              ),
              child: Text(
                standing.onPodium ? s.openYourCard : s.peekYourCard,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => _share(context, ref, s, standing),
              child: Text(s.shareRank),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            s.rivalsPreview,
            textAlign: TextAlign.center,
            style: AppTypography.labelSm.copyWith(color: palette.inkSecondary),
          ),
        ],
      ),
    );
  }

  Future<void> _share(
    BuildContext context,
    WidgetRef ref,
    AppStrings s,
    WeeklyStanding standing,
  ) async {
    final category = standing.category.label(s.isAr);
    final text = standing.onPodium
        ? s.sharePodiumText(standing.rank, category, standing.you.score)
        : s.shareClimbText(standing.rank, category, standing.you.score);
    try {
      await ref.read(shareProvider).share(text);
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: text));
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(s.shareCopied)),
      );
    }
  }
}

class _Podium extends StatelessWidget {
  const _Podium({required this.standing, required this.s});

  final WeeklyStanding standing;
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final seats = List<LeaderEntry?>.generate(
      3,
      (i) => i < standing.podium.length ? standing.podium[i] : null,
    );

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.stackLg,
        AppSpacing.md,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.card,
        border: Border.fromBorderSide(palette.hairline),
        boxShadow: AppShadows.cardOf(palette),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(child: _Seat(entry: seats[1], place: 2, height: 88, s: s)),
          Expanded(child: _Seat(entry: seats[0], place: 1, height: 120, s: s)),
          Expanded(child: _Seat(entry: seats[2], place: 3, height: 72, s: s)),
        ],
      ),
    );
  }
}

class _Seat extends StatelessWidget {
  const _Seat({
    required this.entry,
    required this.place,
    required this.height,
    required this.s,
  });

  final LeaderEntry? entry;
  final int place;
  final double height;
  final AppStrings s;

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
          size: place == 1 ? 68 : 54,
          ring: ring,
          glow: place == 1,
        ),
        const SizedBox(height: 8),
        Text(
          entry == null
              ? '—'
              : entry!.isYou
                  ? s.youLabel
                  : entry!.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: AppTypography.bodyMd.copyWith(
            color: entry?.isYou == true ? palette.primary : palette.ink,
          ),
        ),
        Text(
          entry == null ? '' : s.daysAccepted(entry!.score),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: AppTypography.labelSm.copyWith(color: palette.inkSecondary),
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          height: height,
          alignment: Alignment.topCenter,
          padding: const EdgeInsets.only(top: AppSpacing.sm),
          decoration: BoxDecoration(
            color: place == 1 ? palette.primaryTint : palette.surfaceLow,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.md),
            ),
          ),
          child: Text(
            '#$place',
            style: AppTypography.labelBold.copyWith(
              color: place == 1 ? palette.primary : palette.inkSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

class _YouCard extends StatelessWidget {
  const _YouCard({required this.standing, required this.s});

  final WeeklyStanding standing;
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.fromBorderSide(palette.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            standing.onPodium ? s.onThePodium : s.yourRank(standing.rank),
            style: AppTypography.bodyLg.copyWith(color: palette.ink),
          ),
          const SizedBox(height: 4),
          Text(
            s.daysAccepted(standing.you.score),
            style: AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
          ),
          if (!standing.onPodium && standing.daysToPodium > 0) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              s.daysToPodium(standing.daysToPodium),
              style: AppTypography.bodyMd.copyWith(color: palette.primary),
            ),
          ],
        ],
      ),
    );
  }
}
