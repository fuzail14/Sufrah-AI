import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/app_shell.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/skeleton.dart';

/// Planner silhouette: greeting, week strip, targets ring, one meal card.
class PlannerSkeleton extends StatelessWidget {
  const PlannerSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomGap = kNavBarContentHeight +
        MediaQuery.viewPaddingOf(context).bottom +
        AppSpacing.md +
        72;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            AppSpacing.xl,
            AppSpacing.marginMobile,
            bottomGap,
          ),
          children: const [
            _Greeting(),
            SizedBox(height: AppSpacing.xl),
            _WeekStrip(),
            SizedBox(height: AppSpacing.xxl),
            _Targets(),
            SizedBox(height: AppSpacing.xxl),
            _MealCard(),
          ],
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SkeletonBox(height: 18, width: 180),
              SizedBox(height: AppSpacing.xs),
              SkeletonBox(height: 34, width: 160),
            ],
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        SkeletonBox(width: 48, height: 48, shape: BoxShape.circle),
      ],
    );
  }
}

class _WeekStrip extends StatelessWidget {
  const _WeekStrip();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xs,
        AppSpacing.xs,
        AppSpacing.xs,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.fromBorderSide(palette.hairline),
      ),
      child: Row(
        children: [
          for (var i = 0; i < 7; i++)
            const Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Column(
                  children: [
                    SkeletonBox(height: 12, width: 18),
                    SizedBox(height: AppSpacing.xs),
                    SkeletonBox(height: 20, width: 22),
                    SizedBox(height: AppSpacing.xs),
                    SkeletonBox(width: 6, height: 6, shape: BoxShape.circle),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Targets extends StatelessWidget {
  const _Targets();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.card,
        border: Border.fromBorderSide(palette.hairline),
      ),
      child: const Column(
        children: [
          Row(
            children: [
              SkeletonBox(height: 18, width: 140),
              Spacer(),
              SkeletonBox(
                height: 28,
                width: 96,
                radius: BorderRadius.all(Radius.circular(999)),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xl),
          SkeletonBox(width: 128, height: 128, shape: BoxShape.circle),
          SizedBox(height: AppSpacing.xxl),
          _Bar(),
          SizedBox(height: AppSpacing.md),
          _Bar(labelWidth: 72),
          SizedBox(height: AppSpacing.md),
          _Bar(labelWidth: 48),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({this.labelWidth = 64});

  final double labelWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SkeletonBox(height: 12, width: labelWidth),
            const Spacer(),
            const SkeletonBox(height: 14, width: 36),
          ],
        ),
        const SizedBox(height: 6),
        const SkeletonBox(
          height: 6,
          width: double.infinity,
          radius: BorderRadius.all(Radius.circular(4)),
        ),
      ],
    );
  }
}

class _MealCard extends StatelessWidget {
  const _MealCard();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.card,
        border: Border.fromBorderSide(palette.hairline),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonBox(
            height: 192,
            width: double.infinity,
            radius: BorderRadius.zero,
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(height: 22, width: 220),
                SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    SkeletonBox(height: 14, width: 56),
                    SizedBox(width: AppSpacing.sm),
                    SkeletonBox(height: 14, width: 72),
                    SizedBox(width: AppSpacing.sm),
                    SkeletonBox(height: 14, width: 64),
                  ],
                ),
                SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(child: SkeletonBox(height: 40)),
                    SizedBox(width: AppSpacing.sm),
                    Expanded(child: SkeletonBox(height: 40)),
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
