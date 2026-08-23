import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/skeleton.dart';

/// Basket silhouette: real title chrome, aisle cards, export sheet.
class BasketSkeleton extends StatelessWidget {
  const BasketSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final title = AppStrings(Localizations.localeOf(context)).smartBasket;

    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          title,
          style: AppTypography.displayMd.copyWith(color: palette.primary),
        ),
      ),
      body: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.marginMobile,
          AppSpacing.xs,
          AppSpacing.marginMobile,
          260,
        ),
        children: const [
          Center(child: SkeletonBox(height: 14, width: 200)),
          SizedBox(height: AppSpacing.sm),
          Center(child: SkeletonBox(height: 1, width: 48)),
          SizedBox(height: AppSpacing.stackLg),
          _Aisle(rows: 3, titleWidth: 120),
          SizedBox(height: AppSpacing.stackLg),
          _Aisle(rows: 2, titleWidth: 140),
        ],
      ),
      bottomSheet: const _Sheet(),
    );
  }
}

class _Aisle extends StatelessWidget {
  const _Aisle({required this.rows, required this.titleWidth});

  final int rows;
  final double titleWidth;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Column(
      children: [
        Row(
          children: [
            const SkeletonBox(width: 20, height: 20, shape: BoxShape.circle),
            const SizedBox(width: AppSpacing.xs),
            SkeletonBox(height: 18, width: titleWidth),
            const Spacer(),
            const SkeletonBox(
              height: 22,
              width: 28,
              radius: BorderRadius.all(Radius.circular(999)),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Container(
          decoration: BoxDecoration(
            color: palette.isDark ? palette.surfaceContainer : palette.surface,
            borderRadius: AppRadius.card,
            border: Border.fromBorderSide(palette.hairline),
          ),
          child: Column(
            children: [
              for (var i = 0; i < rows; i++) ...[
                if (i > 0)
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: palette.surfaceHighest,
                  ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      const SkeletonBox(
                        width: 20,
                        height: 20,
                        shape: BoxShape.circle,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: SkeletonBox(
                          height: 16,
                          width: 80.0 + (i * 24),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      const SkeletonBox(height: 16, width: 48),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Sheet extends StatelessWidget {
  const _Sheet();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.md,
        AppSpacing.marginMobile,
        AppSpacing.stackLg,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.sheet,
      ),
      child: const SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SkeletonBox(
              height: 6,
              width: 48,
              radius: BorderRadius.all(Radius.circular(999)),
            ),
            SizedBox(height: AppSpacing.md),
            Row(
              children: [
                SkeletonBox(height: 20, width: 140),
                Spacer(),
                SkeletonBox(height: 14, width: 56),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            SkeletonBox(height: 56, width: double.infinity),
            SizedBox(height: AppSpacing.xs),
            SkeletonBox(height: 56, width: double.infinity),
          ],
        ),
      ),
    );
  }
}
