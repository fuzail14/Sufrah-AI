import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/app_shell.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/skeleton.dart';

/// Discover silhouette: title, search, chips, staggered photo cards.
class DiscoverSkeleton extends StatelessWidget {
  const DiscoverSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomGap = kNavBarContentHeight +
        MediaQuery.viewPaddingOf(context).bottom +
        AppSpacing.xl;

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
            SkeletonBox(height: 32, width: 140),
            SizedBox(height: AppSpacing.xs),
            SkeletonBox(height: 18, width: 220),
            SizedBox(height: AppSpacing.xl),
            SkeletonBox(
              height: 48,
              width: double.infinity,
              radius: BorderRadius.all(Radius.circular(999)),
            ),
            SizedBox(height: AppSpacing.md),
            _Chips(),
            SizedBox(height: AppSpacing.xl),
            _Grid(),
          ],
        ),
      ),
    );
  }
}

class _Chips extends StatelessWidget {
  const _Chips();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        SkeletonBox(
          height: 36,
          width: 56,
          radius: BorderRadius.all(Radius.circular(999)),
        ),
        SizedBox(width: AppSpacing.xs),
        SkeletonBox(
          height: 36,
          width: 88,
          radius: BorderRadius.all(Radius.circular(999)),
        ),
        SizedBox(width: AppSpacing.xs),
        SkeletonBox(
          height: 36,
          width: 72,
          radius: BorderRadius.all(Radius.circular(999)),
        ),
        SizedBox(width: AppSpacing.xs),
        SkeletonBox(
          height: 36,
          width: 80,
          radius: BorderRadius.all(Radius.circular(999)),
        ),
      ],
    );
  }
}

class _Grid extends StatelessWidget {
  const _Grid();

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _Card(photoHeight: 200)),
        SizedBox(width: AppSpacing.md),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: AppSpacing.xl),
            child: _Card(photoHeight: 168),
          ),
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.photoHeight});

  final double photoHeight;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadius.image),
        border: Border.fromBorderSide(palette.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonBox(
            height: photoHeight,
            width: double.infinity,
            radius: BorderRadius.zero,
          ),
          const Padding(
            padding: EdgeInsets.all(AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(height: 18, width: 120),
                SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    SkeletonBox(
                      height: 18,
                      width: 64,
                      radius: BorderRadius.all(Radius.circular(999)),
                    ),
                    SizedBox(width: 6),
                    SkeletonBox(
                      height: 18,
                      width: 48,
                      radius: BorderRadius.all(Radius.circular(999)),
                    ),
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
