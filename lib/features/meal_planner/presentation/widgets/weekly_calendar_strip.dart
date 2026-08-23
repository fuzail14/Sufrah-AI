import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// The Saudi week (Saturday first) as a single card of seven day cells.
///
/// The whole week is always visible rather than scrollable, so the user can
/// see the shape of their plan at a glance.
class WeeklyCalendarStrip extends StatelessWidget {
  const WeeklyCalendarStrip({
    super.key,
    required this.days,
    required this.selectedIndex,
    required this.isAr,
    required this.onSelect,
    this.today,
  });

  final List<DateTime> days;
  final int selectedIndex;
  final bool isAr;
  final ValueChanged<int> onSelect;
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final now = today ?? DateTime.now();
    final todayDate = DateTime(now.year, now.month, now.day);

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
        boxShadow: AppShadows.cardOf(palette),
      ),
      child: Row(
        children: [
          for (var i = 0; i < days.length; i++)
            Expanded(
              child: _DayCell(
                date: days[i],
                isAr: isAr,
                selected: i == selectedIndex,
                isToday: DateTime(
                      days[i].year,
                      days[i].month,
                      days[i].day,
                    ) ==
                    todayDate,
                onTap: () => onSelect(i),
              ),
            ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.date,
    required this.isAr,
    required this.selected,
    required this.isToday,
    required this.onTap,
  });

  final DateTime date;
  final bool isAr;
  final bool selected;
  final bool isToday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final weekday = _weekdayLabel(date, isAr);
    final foreground = selected ? palette.onPrimary : palette.inkSecondary;

    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
              decoration: BoxDecoration(
                color:
                    selected ? palette.primaryContainer : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    weekday,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.forLocale(
                      AppTypography.labelSm,
                      isAr: isAr,
                    ).copyWith(
                      color: foreground,
                      letterSpacing: isAr ? 0 : 0.6,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      DateFormat('d').format(date),
                      style: AppTypography.bodyLg.copyWith(
                        color: foreground,
                        fontWeight:
                            selected ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxs),
            // Saffron pip marks the real calendar day, independent of which
            // day is being previewed.
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isToday ? palette.saffron : Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Seven equal cells cannot fit `السبت`. Single Arabic letters keep the
  /// Saudi week (Saturday first) readable once the row mirrors in RTL.
  static String _weekdayLabel(DateTime date, bool isAr) {
    if (!isAr) {
      return DateFormat('EEE', 'en').format(date).toUpperCase();
    }
    return switch (date.weekday) {
      DateTime.saturday => 'س',
      DateTime.sunday => 'ح',
      DateTime.monday => 'ن',
      DateTime.tuesday => 'ث',
      DateTime.wednesday => 'ر',
      DateTime.thursday => 'خ',
      DateTime.friday => 'ج',
      _ => '',
    };
  }
}
