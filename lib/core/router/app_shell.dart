import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../extensions/context_extensions.dart';
import '../localization/app_strings.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

/// Hosts the four primary destinations behind a docked navigation bar that
/// reads as a sheet rising from the bottom edge: a 32px top radius, an upward
/// ambient shadow and no border. Tab state is preserved by the shell.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);

    final items = <_NavItem>[
      _NavItem(Symbols.calendar_month, s.navPlanner),
      _NavItem(Symbols.explore, s.navDiscover),
      _NavItem(Symbols.shopping_basket, s.navBasket),
      _NavItem(Symbols.person, s.navProfile),
    ];

    return Scaffold(
      // Photography scrolls beneath the translucent-feeling nav sheet.
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: _NavBar(
        items: items,
        currentIndex: navigationShell.currentIndex,
        onSelect: _goBranch,
      ),
    );
  }

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      // Tapping the active tab resets it to the branch root.
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}

/// Height of the docked navigation sheet, excluding the bottom safe area.
/// Screens use this to pad their scroll extents so content clears the bar.
const double kNavBarContentHeight = 84;

class _NavItem {
  const _NavItem(this.icon, this.label);
  final IconData icon;
  final String label;
}

class _NavBar extends StatelessWidget {
  const _NavBar({
    required this.items,
    required this.currentIndex,
    required this.onSelect,
  });

  final List<_NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.sheet,
        border: palette.isDark
            ? Border(
                top: BorderSide(color: palette.outlineVariant.withOpacity(0.25)),
              )
            : null,
        boxShadow: AppShadows.navOf(palette),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.marginMobile,
          right: AppSpacing.marginMobile,
          top: AppSpacing.md,
          // Fall back to the design's 32px when there is no home indicator.
          bottom: math.max(bottomInset, AppSpacing.xxl - AppSpacing.xs),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (var i = 0; i < items.length; i++)
              // Equal slots bound each label, so longer translations
              // ellipsize instead of overflowing the bar. heightFactor keeps
              // the alignment from expanding the sheet to full height.
              Expanded(
                child: Center(
                  heightFactor: 1,
                  child: _NavButton(
                    item: items[i],
                    selected: currentIndex == i,
                    onTap: () => onSelect(i),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final _NavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final foreground = selected ? palette.primary : palette.outline;

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        splashColor: palette.primaryTint,
        highlightColor: palette.primaryTint,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.symmetric(
            horizontal: Directionality.of(context) == TextDirection.rtl
                ? AppSpacing.sm
                : AppSpacing.lg,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: selected ? palette.primaryTint : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // The variable font fills on selection instead of swapping glyphs.
              Icon(
                item.icon,
                size: 24,
                weight: 300,
                fill: selected ? 1 : 0,
                color: foreground,
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.labelSm.copyWith(color: foreground),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
