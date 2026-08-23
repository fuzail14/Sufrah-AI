import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/recipe.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/router/app_shell.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/first_load_gate.dart';
import '../../domain/discover_filter.dart';
import '../controllers/discover_controller.dart';
import '../widgets/discover_recipe_card.dart';
import '../widgets/discover_skeleton.dart';

/// Browse every dish that fits the active profile. Proves the same
/// profile-driven filtering that powers the planner.
class DiscoverScreen extends ConsumerWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final isAr = s.isAr;
    final palette = context.palette;
    final recipes = ref.watch(discoverResultsProvider);
    final favorites = ref.watch(favoritesProvider);
    final filter = ref.watch(discoverFilterProvider);

    final bottomGap =
        kNavBarContentHeight + MediaQuery.viewPaddingOf(context).bottom + AppSpacing.xl;

    return FirstLoadGate(
      skeleton: const DiscoverSkeleton(),
      child: Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                AppSpacing.xl,
                AppSpacing.marginMobile,
                0,
              ),
              sliver: SliverList.list(
                children: [
                  Text(
                    s.navDiscover,
                    style: AppTypography.forLocale(
                      AppTypography.displayMd,
                      isAr: isAr,
                    ).copyWith(color: palette.primary),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    s.recipesMatched(recipes.length),
                    style: AppTypography.bodyMd
                        .copyWith(color: palette.inkSecondary),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const _SearchField(),
                  const SizedBox(height: AppSpacing.md),
                  const _CookFromClipCard(),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: _FilterChips(
                selected: filter,
                isAr: isAr,
                onSelect:
                    ref.read(discoverFilterProvider.notifier).select,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                0,
                AppSpacing.marginMobile,
                bottomGap,
              ),
              sliver: recipes.isEmpty
                  ? SliverToBoxAdapter(
                      child: _NoResults(
                        title: s.noRecipesTitle,
                        subtitle: s.noRecipesSubtitle,
                      ),
                    )
                  : SliverToBoxAdapter(
                      child: _StaggeredGrid(
                        recipes: recipes,
                        isAr: isAr,
                        favorites: favorites,
                        minLabel: s.min,
                        kcalLabel: s.kcal,
                        onOpen: (r) =>
                            context.push(AppRoutes.recipePath(r.id)),
                        onToggleSave: (r) => ref
                            .read(favoritesProvider.notifier)
                            .toggle(r.id),
                      ),
                    ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

class _SearchField extends ConsumerStatefulWidget {
  const _SearchField();

  @override
  ConsumerState<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends ConsumerState<_SearchField> {
  late final TextEditingController _controller =
      TextEditingController(text: ref.read(discoverQueryProvider));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final s = ref.watch(stringsProvider);
    final hasText = ref.watch(discoverQueryProvider).isNotEmpty;

    return TextField(
      controller: _controller,
      onChanged: ref.read(discoverQueryProvider.notifier).set,
      textInputAction: TextInputAction.search,
      textAlign: TextAlign.start,
      style: AppTypography.bodyMd.copyWith(color: palette.ink),
      decoration: InputDecoration(
        hintText: s.searchHint,
        hintStyle:
            AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
        filled: true,
        fillColor: palette.isDark ? palette.primaryTint : palette.surfaceHigh,
        prefixIcon:
            Icon(Symbols.search, weight: 300, color: palette.outline),
        suffixIcon: hasText
            ? IconButton(
                icon: Icon(Symbols.close, weight: 300, color: palette.outline),
                onPressed: () {
                  _controller.clear();
                  ref.read(discoverQueryProvider.notifier).clear();
                },
              )
            : null,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          borderSide: BorderSide(color: palette.primary.withOpacity(0.4)),
        ),
      ),
    );
  }
}

class _CookFromClipCard extends ConsumerWidget {
  const _CookFromClipCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final palette = context.palette;

    return Material(
      color: palette.primaryTint,
      borderRadius: AppRadius.card,
      child: InkWell(
        onTap: () => context.push(AppRoutes.cookFromClip),
        borderRadius: AppRadius.card,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Icon(
                Symbols.movie,
                color: palette.primary,
                weight: 300,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.cookFromClipCard,
                      style: AppTypography.bodyLg.copyWith(color: palette.ink),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      s.cookFromClipCardBody,
                      style: AppTypography.bodyMd
                          .copyWith(color: palette.inkSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChips extends StatelessWidget {
  const _FilterChips({
    required this.selected,
    required this.isAr,
    required this.onSelect,
  });

  final DiscoverFilter selected;
  final bool isAr;
  final ValueChanged<DiscoverFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.marginMobile,
        ),
        itemCount: DiscoverFilter.values.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.xs),
        itemBuilder: (context, i) {
          final filter = DiscoverFilter.values[i];
          final isSelected = filter == selected;

          return Semantics(
            button: true,
            selected: isSelected,
            child: Material(
              color: isSelected
                  ? palette.primaryContainer
                  : (palette.isDark ? palette.primaryTint : palette.surface),
              shape: const StadiumBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => onSelect(filter),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  child: Center(
                    child: Text(
                      filter.label(isAr),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.labelBold.copyWith(
                        color: isSelected ? palette.onPrimary : palette.ink,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Two columns with the second dropped by a card's shoulder, so the grid reads
/// as an editorial spread instead of a rigid table.
class _StaggeredGrid extends StatelessWidget {
  const _StaggeredGrid({
    required this.recipes,
    required this.isAr,
    required this.favorites,
    required this.minLabel,
    required this.kcalLabel,
    required this.onOpen,
    required this.onToggleSave,
  });

  final List<Recipe> recipes;
  final bool isAr;
  final Set<String> favorites;
  final String minLabel;
  final String kcalLabel;
  final ValueChanged<Recipe> onOpen;
  final ValueChanged<Recipe> onToggleSave;

  @override
  Widget build(BuildContext context) {
    final left = <Recipe>[];
    final right = <Recipe>[];
    for (var i = 0; i < recipes.length; i++) {
      (i.isEven ? left : right).add(recipes[i]);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _Column(recipes: left, builder: _card)),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xl),
            child: _Column(recipes: right, builder: _card),
          ),
        ),
      ],
    );
  }

  Widget _card(Recipe recipe) => DiscoverRecipeCard(
        recipe: recipe,
        isAr: isAr,
        saved: favorites.contains(recipe.id),
        minLabel: minLabel,
        kcalLabel: kcalLabel,
        onTap: () => onOpen(recipe),
        onToggleSave: () => onToggleSave(recipe),
      );
}

class _Column extends StatelessWidget {
  const _Column({required this.recipes, required this.builder});

  final List<Recipe> recipes;
  final Widget Function(Recipe) builder;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < recipes.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacing.md),
          builder(recipes[i]),
        ],
      ],
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxxl),
      child: Column(
        children: [
          Icon(Symbols.search_off,
              size: 48, weight: 200, color: palette.outlineVariant),
          const SizedBox(height: AppSpacing.md),
          Text(
            title,
            style: AppTypography.bodyLg.copyWith(color: palette.ink),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style:
                AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
          ),
        ],
      ),
    );
  }
}
