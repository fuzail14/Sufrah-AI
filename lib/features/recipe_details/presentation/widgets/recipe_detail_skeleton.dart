import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/skeleton.dart';

/// Placeholder that holds the recipe-detail silhouette while the photograph
/// and copy settle. Structure mirrors the loaded sheet so the swap is quiet.
class RecipeDetailSkeleton extends ConsumerWidget {
  const RecipeDetailSkeleton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = context.palette;
    final s = ref.watch(stringsProvider);
    final heroHeight =
        (MediaQuery.sizeOf(context).height * 0.45).clamp(280.0, 500.0);
    final topInset = MediaQuery.viewPaddingOf(context).top;

    return Scaffold(
      backgroundColor: palette.background,
      body: Stack(
        children: [
          CustomScrollView(
            physics: const NeverScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SkeletonBox(
                      height: heroHeight,
                      radius: BorderRadius.zero,
                    ),
                    Transform.translate(
                      offset: const Offset(0, -AppSpacing.xxl),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.marginMobile,
                          AppSpacing.xxl,
                          AppSpacing.marginMobile,
                          140,
                        ),
                        decoration: BoxDecoration(
                          color: palette.surface,
                          borderRadius: AppRadius.sheet,
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                SkeletonBox(height: 32, width: 80, radius: BorderRadius.all(Radius.circular(999))),
                                SizedBox(width: 8),
                                SkeletonBox(height: 32, width: 96, radius: BorderRadius.all(Radius.circular(999))),
                                SizedBox(width: 8),
                                SkeletonBox(height: 32, width: 64, radius: BorderRadius.all(Radius.circular(999))),
                              ],
                            ),
                            SizedBox(height: AppSpacing.md),
                            SkeletonBox(height: 34, width: 260),
                            SizedBox(height: AppSpacing.xs),
                            SkeletonBox(height: 22, width: 180),
                            SizedBox(height: AppSpacing.stackLg),
                            _MacroSkeleton(),
                            SizedBox(height: AppSpacing.stackLg),
                            SkeletonBox(height: 16, width: double.infinity, radius: BorderRadius.all(Radius.circular(4))),
                            SizedBox(height: 8),
                            SkeletonBox(height: 16, width: 280, radius: BorderRadius.all(Radius.circular(4))),
                            SizedBox(height: 8),
                            SkeletonBox(height: 16, width: 220, radius: BorderRadius.all(Radius.circular(4))),
                            SizedBox(height: AppSpacing.stackXl),
                            SkeletonBox(height: 22, width: 120),
                            SizedBox(height: AppSpacing.md),
                            _IngredientSkeleton(),
                            SizedBox(height: AppSpacing.xs),
                            _IngredientSkeleton(nameWidth: 140),
                            SizedBox(height: AppSpacing.xs),
                            _IngredientSkeleton(nameWidth: 88),
                            SizedBox(height: AppSpacing.stackXl),
                            SkeletonBox(height: 22, width: 90),
                            SizedBox(height: AppSpacing.md),
                            _StepSkeleton(),
                            SizedBox(height: AppSpacing.md),
                            _StepSkeleton(lines: 3),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: topInset + AppSpacing.xs,
            left: AppSpacing.marginMobile,
            right: AppSpacing.marginMobile,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const _ChromeDisc(icon: Symbols.arrow_back),
                Text(
                  s.appName,
                  style: AppTypography.displayMd.copyWith(
                    color: palette.primary,
                    fontSize: 22,
                    height: 28 / 22,
                  ),
                ),
                const _ChromeDisc(icon: Symbols.favorite),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChromeDisc extends StatelessWidget {
  const _ChromeDisc({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: palette.surfaceHigh,
      ),
      child: Transform.flip(
        flipX: icon == Symbols.arrow_back &&
            Directionality.of(context) == TextDirection.rtl,
        child: Icon(
          icon,
          size: 22,
          weight: 300,
          color: palette.inkSecondary,
        ),
      ),
    );
  }
}

class _MacroSkeleton extends StatelessWidget {
  const _MacroSkeleton();

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: palette.surfaceContainer,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _MacroCell(),
          _MacroCell(),
          _MacroCell(),
          _MacroCell(),
        ],
      ),
    );
  }
}

class _MacroCell extends StatelessWidget {
  const _MacroCell();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SkeletonBox(height: 28, width: 40),
        SizedBox(height: 6),
        SkeletonBox(height: 12, width: 36, radius: BorderRadius.all(Radius.circular(4))),
      ],
    );
  }
}

class _IngredientSkeleton extends StatelessWidget {
  const _IngredientSkeleton({this.nameWidth = 110});

  final double nameWidth;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SkeletonBox(width: 40, height: 40),
        const SizedBox(width: AppSpacing.sm),
        SkeletonBox(height: 18, width: nameWidth, radius: const BorderRadius.all(Radius.circular(4))),
        const Spacer(),
        const SkeletonBox(height: 18, width: 56, radius: BorderRadius.all(Radius.circular(4))),
      ],
    );
  }
}

class _StepSkeleton extends StatelessWidget {
  const _StepSkeleton({this.lines = 2});

  final int lines;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SkeletonBox(width: 32, height: 32, shape: BoxShape.circle),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < lines; i++) ...[
                if (i > 0) const SizedBox(height: 8),
                SkeletonBox(
                  height: 14,
                  width: i == lines - 1 ? 200 : double.infinity,
                  radius: const BorderRadius.all(Radius.circular(4)),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
