import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/meal_slot.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/router/app_shell.dart';
import '../../../../core/theme/app_images.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/first_load_gate.dart';
import '../../../onboarding_profile/presentation/controllers/profile_controller.dart';
import '../controllers/meal_plan_controller.dart';
import '../widgets/daily_targets_card.dart';
import '../widgets/meal_suggestion_card.dart';
import '../widgets/planner_skeleton.dart';
import '../widgets/weekly_calendar_strip.dart';

class MealPlannerScreen extends ConsumerWidget {
  const MealPlannerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final isAr = s.isAr;
    final week = ref.watch(mealPlanControllerProvider);
    final profile = ref.watch(profileControllerProvider);
    final targets = ref.watch(nutritionTargetsProvider);
    final controller = ref.read(mealPlanControllerProvider.notifier);
    final day = week.selectedDay;

    final navHeight =
        kNavBarContentHeight + MediaQuery.viewPaddingOf(context).bottom;
    // The accept action floats clear of the nav sheet, so the scroll extent
    // has to clear both.
    final acceptOffset = navHeight + AppSpacing.md;
    final bottomGap = acceptOffset + 72;

    return FirstLoadGate(
      skeleton: const PlannerSkeleton(),
      child: Scaffold(
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            ListView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                AppSpacing.xl,
                AppSpacing.marginMobile,
                bottomGap,
              ),
              children: [
                _GreetingHeader(
                  greeting: s.greeting(DateTime.now().hour, profile.name),
                  title: s.weeklyPlan,
                ),
                const SizedBox(height: AppSpacing.xl),
                WeeklyCalendarStrip(
                  days: week.days.map((d) => d.date).toList(),
                  selectedIndex: week.selectedIndex,
                  isAr: isAr,
                  onSelect: controller.selectDay,
                ),
                const SizedBox(height: AppSpacing.xxl),
                DailyTargetsCard(
                  title: s.todaysTargets,
                  actual: day.dailyMacros,
                  targets: targets,
                  regenerateLabel: s.regenerateDay,
                  onRegenerate: controller.regenerateSelectedDay,
                  proteinLabel: s.protein,
                  carbsLabel: s.carbs,
                  fatLabel: s.fat,
                  kcalLabel: s.kcal,
                ),
                const SizedBox(height: AppSpacing.xxl),
                for (final slot in MealSlot.values)
                  if (day.mealFor(slot) case final recipe?) ...[
                    MealSuggestionCard(
                      slot: slot,
                      recipe: recipe,
                      isAr: isAr,
                      swapLabel: s.swap,
                      detailsLabel: s.details,
                      minLabel: s.min,
                      kcalLabel: s.kcal,
                      proteinShortLabel: s.proteinShort,
                      onTap: () =>
                          context.push(AppRoutes.recipePath(recipe.id)),
                      onSwap: () => controller.swapMeal(slot),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                  ],
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: acceptOffset,
              child: Center(
                heightFactor: 1,
                child: _AcceptPlanButton(
                  accepted: day.accepted,
                  label: day.accepted ? s.planAccepted : s.acceptPlan,
                  onPressed: controller.acceptSelectedDay,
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

class _GreetingHeader extends StatelessWidget {
  const _GreetingHeader({required this.greeting, required this.title});

  final String greeting;
  final String title;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                style:
                    AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                title,
                style: AppTypography.forLocale(
                  AppTypography.displayLg,
                  isAr: Directionality.of(context) == TextDirection.rtl,
                ).copyWith(color: palette.ink),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Container(
          width: 48,
          height: 48,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: palette.surfaceContainer,
            border: Border.all(color: palette.surfaceHigh),
            boxShadow: AppShadows.cardOf(palette),
          ),
          child: Image.asset(
            AppImages.avatarUser,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                Icon(Symbols.person, color: palette.outline),
          ),
        ),
      ],
    );
  }
}

/// Commits the day's plan. Once accepted it settles into a quiet confirmed
/// state rather than disappearing, so the action stays reversible-looking.
class _AcceptPlanButton extends StatelessWidget {
  const _AcceptPlanButton({
    required this.accepted,
    required this.label,
    required this.onPressed,
  });

  final bool accepted;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final background = accepted ? palette.success : palette.primaryContainer;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        boxShadow: AppShadows.actionOf(palette),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xxl,
              vertical: AppSpacing.md,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Symbols.check_circle,
                  size: 20,
                  fill: accepted ? 1 : 0,
                  color: palette.onPrimary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  label,
                  style:
                      AppTypography.bodyLg.copyWith(color: palette.onPrimary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
