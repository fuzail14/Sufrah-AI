import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/diet_tag.dart';
import '../../../../core/domain/entities/recipe.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/providers/repository_providers.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/recipe_photo.dart';
import '../../../checkout_bridge/presentation/controllers/basket_controller.dart';
import '../../../meal_planner/presentation/controllers/discover_controller.dart';
import '../controllers/checklist_controller.dart';
import '../widgets/cooking_step_tile.dart';
import '../widgets/ingredient_checklist.dart';
import '../widgets/nutrition_panel.dart';
import '../widgets/recipe_detail_skeleton.dart';

/// Full-bleed photograph with the recipe rising over it on a rounded sheet.
class RecipeDetailsScreen extends ConsumerStatefulWidget {
  const RecipeDetailsScreen({super.key, required this.recipeId});

  final String recipeId;

  @override
  ConsumerState<RecipeDetailsScreen> createState() =>
      _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends ConsumerState<RecipeDetailsScreen> {
  final _scroll = ScrollController();
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    // Local catalog is instant; the skeleton holds the silhouette for a
    // beat so the photograph and sheet don't pop in together.
    Future<void>.delayed(const Duration(milliseconds: 650), () {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) return const RecipeDetailSkeleton();
    final recipeId = widget.recipeId;
    final s = ref.watch(stringsProvider);
    final isAr = s.isAr;
    final palette = context.palette;
    final recipe = ref.watch(recipeRepositoryProvider).byId(recipeId);
    final stocked = ref.watch(checklistProvider(recipeId));
    final saved = ref.watch(favoritesProvider).contains(recipeId);
    final missing =
        recipe.ingredients.where((i) => !stocked.contains(i.id)).length;

    final heroHeight =
        (MediaQuery.sizeOf(context).height * 0.45).clamp(280.0, 500.0);
    final topInset = MediaQuery.viewPaddingOf(context).top;

    return Scaffold(
      backgroundColor: palette.surface,
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scroll,
            slivers: [
              // Photo and sheet share one sliver so the sheet paints over the
              // photo — across two slivers the photo would win and swallow
              // the rounded overlap.
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(
                      height: heroHeight,
                      child: RecipePhoto(
                        recipe: recipe,
                        hero: true,
                        scrim: true,
                        scrimStop: 0.45,
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -AppSpacing.xxl),
                      child: _ContentSheet(recipe: recipe, s: s, isAr: isAr),
                    ),
                  ],
                ),
              ),
            ],
          ),
          AnimatedBuilder(
            animation: _scroll,
            builder: (context, _) {
              // 0 while the photo is in view, 1 once the sheet has taken over
              // behind the chrome.
              final travel = heroHeight - topInset - 64;
              final t = !_scroll.hasClients
                  ? 0.0
                  : (_scroll.offset / travel).clamp(0.0, 1.0);
              return Stack(
                children: [
                  // Keeps the white chrome readable over pale, brightly lit
                  // dishes.
                  IgnorePointer(
                    child: Opacity(
                      opacity: 1 - t,
                      child: Container(
                        height: topInset + 72,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.28),
                              Colors.black.withOpacity(0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  _FloatingActions(
                    saved: saved,
                    onSurface: t,
                    onBack: () => context.pop(),
                    onToggleSave: () =>
                        ref.read(favoritesProvider.notifier).toggle(recipeId),
                  ),
                ],
              );
            },
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _AddToBasketBar(
              label: missing == 0
                  ? s.allItemsStocked
                  : s.addMissingItems(missing),
              onPressed: missing == 0
                  ? null
                  : () {
                      ref
                          .read(basketControllerProvider.notifier)
                          .addRecipe(recipe.id);
                      context.go(AppRoutes.basket);
                    },
            ),
          ),
        ],
      ),
    );
  }
}

class _ContentSheet extends StatelessWidget {
  const _ContentSheet({
    required this.recipe,
    required this.s,
    required this.isAr,
  });

  final Recipe recipe;
  final AppStrings s;
  final bool isAr;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.xxl,
        AppSpacing.marginMobile,
        // Clears the pinned basket bar.
        140,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.sheet,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            recipe.name(isAr),
            style: AppTypography.displayMd.copyWith(color: palette.ink),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            recipe.description(isAr),
            style: AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
          ),
          const SizedBox(height: AppSpacing.stackLg),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final tag in recipe.tags) _TagPill(label: tag.label(isAr)),
            ],
          ),
          const SizedBox(height: AppSpacing.stackLg),
          _QuickFacts(recipe: recipe, s: s),
          const SizedBox(height: AppSpacing.stackLg),
          _SectionHeader(title: s.nutritionFacts, trailing: s.perServing),
          const SizedBox(height: AppSpacing.md),
          NutritionPanel(macros: recipe.macros, s: s),
          const SizedBox(height: AppSpacing.stackLg),
          _SectionHeader(
            title: s.ingredients,
            trailing: s.itemCount(recipe.ingredients.length),
          ),
          const SizedBox(height: AppSpacing.xs),
          IngredientChecklist(recipe: recipe),
          const SizedBox(height: AppSpacing.stackLg),
          _SectionHeader(title: s.steps),
          const SizedBox(height: AppSpacing.md),
          for (var i = 0; i < recipe.steps.length; i++)
            CookingStepTile(
              step: recipe.steps[i],
              isAr: isAr,
              minLabel: s.min,
              isLast: i == recipe.steps.length - 1,
            ),
        ],
      ),
    );
  }
}

class _TagPill extends StatelessWidget {
  const _TagPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: palette.outlineVariant),
      ),
      child: Text(
        label,
        style: AppTypography.labelSm.copyWith(color: palette.inkSecondary),
      ),
    );
  }
}

class _QuickFacts extends StatelessWidget {
  const _QuickFacts({required this.recipe, required this.s});

  final Recipe recipe;
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final rule = BorderSide(color: palette.outlineVariant.withOpacity(0.3));

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: BoxDecoration(
        border: Border(top: rule, bottom: rule),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            _Fact(icon: Symbols.schedule, label: s.prepMin(recipe.prepMinutes)),
            _FactDivider(color: palette.outlineVariant.withOpacity(0.3)),
            _Fact(icon: Symbols.skillet, label: s.cookMin(recipe.cookMinutes)),
            _FactDivider(color: palette.outlineVariant.withOpacity(0.3)),
            _Fact(icon: Symbols.group, label: s.serves(recipe.servings)),
          ],
        ),
      ),
    );
  }
}

class _FactDivider extends StatelessWidget {
  const _FactDivider({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 32, color: color);
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 24, weight: 300, color: palette.outline),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            label,
            textAlign: TextAlign.center,
            style:
                AppTypography.labelSm.copyWith(color: palette.inkSecondary),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.trailing});

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodyLg.copyWith(color: palette.ink),
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: AppSpacing.xs),
          Text(
            trailing!,
            style:
                AppTypography.labelSm.copyWith(color: palette.inkSecondary),
          ),
        ],
      ],
    );
  }
}

/// Back and save, floated over the photograph on frosted discs. They stay
/// pinned as the page scrolls, so [onSurface] fades them from white-on-photo
/// to ink-on-surface as the sheet slides up behind them.
class _FloatingActions extends StatelessWidget {
  const _FloatingActions({
    required this.saved,
    required this.onSurface,
    required this.onBack,
    required this.onToggleSave,
  });

  final bool saved;
  final double onSurface;
  final VoidCallback onBack;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.viewPaddingOf(context).top + AppSpacing.xs,
      left: AppSpacing.marginMobile,
      right: AppSpacing.marginMobile,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _GlassButton(
            icon: Symbols.arrow_back,
            onSurface: onSurface,
            onTap: onBack,
            semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
          ),
          _GlassButton(
            icon: Symbols.favorite,
            onSurface: onSurface,
            filled: saved,
            onTap: onToggleSave,
          ),
        ],
      ),
    );
  }
}

class _GlassButton extends StatelessWidget {
  const _GlassButton({
    required this.icon,
    required this.onSurface,
    required this.onTap,
    this.filled = false,
    this.semanticLabel,
  });

  final IconData icon;
  final double onSurface;
  final VoidCallback onTap;
  final bool filled;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Semantics(
      button: true,
      label: semanticLabel,
      child: GestureDetector(
        onTap: onTap,
        child: ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              width: 40,
              height: 40,
              color: Color.lerp(
                Colors.white.withOpacity(0.2),
                palette.surfaceLow,
                onSurface,
              ),
              child: Transform.flip(
                flipX: icon == Symbols.arrow_back &&
                    Directionality.of(context) == TextDirection.rtl,
                child: Icon(
                  icon,
                  size: 22,
                  weight: 300,
                  fill: filled ? 1 : 0,
                  color: Color.lerp(Colors.white, palette.ink, onSurface),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AddToBasketBar extends StatelessWidget {
  const _AddToBasketBar({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            AppSpacing.md,
            AppSpacing.marginMobile,
            bottomInset > 0 ? bottomInset : AppSpacing.lg,
          ),
          decoration: BoxDecoration(
            color: palette.surface.withOpacity(0.9),
            border: Border(
              top: BorderSide(color: palette.outlineVariant.withOpacity(0.2)),
            ),
          ),
          child: ElevatedButton(
            onPressed: onPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Symbols.shopping_basket, size: 20, weight: 300),
                const SizedBox(width: AppSpacing.xs),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
