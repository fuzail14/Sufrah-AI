import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/router/app_shell.dart';
import '../../../../core/theme/app_images.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../../../meal_planner/presentation/controllers/meal_plan_controller.dart';
import '../../domain/health_profile.dart';
import '../controllers/connected_stores_controller.dart';
import '../controllers/in_app_notices.dart';
import '../controllers/notification_prefs_controller.dart';
import '../controllers/profile_controller.dart';
import '../widgets/calorie_target_sheet.dart';
import '../widgets/connected_stores_sheet.dart';
import '../../../rewards/presentation/widgets/weekly_podium_card.dart';
import '../widgets/help_sheet.dart';
import '../widgets/notifications_sheet.dart';

/// Account home: hero card for the active archetype, a three-stat strip, and
/// the settings list. Language and appearance write back into Riverpod so the
/// rest of the tree flips with them.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final palette = context.palette;
    final profile = ref.watch(profileControllerProvider);
    final type = profile.type ?? ProfileType.normal;
    final week = ref.watch(mealPlanControllerProvider);
    final targets = ref.watch(nutritionTargetsProvider);
    final themeMode = ref.watch(themeModeControllerProvider);
    final isDark = themeMode == ThemeMode.dark;
    final reminderPrefs = ref.watch(notificationPrefsControllerProvider);
    final connectedStores = ref.watch(connectedStoresControllerProvider);
    final notices = ref.watch(inAppNoticesProvider);

    final acceptedDays = week.days.where((d) => d.accepted).length;
    final mealsCooked = week.days
        .where((d) => d.accepted)
        .fold<int>(0, (sum, d) => sum + d.meals.length);

    return Scaffold(
      backgroundColor: palette.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: palette.background.withOpacity(0.86),
            surfaceTintColor: Colors.transparent,
            toolbarHeight: 64,
            automaticallyImplyLeading: false,
            titleSpacing: AppSpacing.marginMobile,
            title: Row(
              children: [
                const _HeaderAvatar(path: AppImages.avatarUser),
                Expanded(
                  child: Text(
                    s.appName,
                    textAlign: TextAlign.center,
                    style: AppTypography.displayMd.copyWith(
                      color: palette.primary,
                      fontSize: 24,
                      height: 30 / 24,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: s.notifications,
                  onPressed: () => showNotificationInboxSheet(context),
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(
                        Symbols.notifications,
                        size: 28,
                        weight: 300,
                        color: palette.primary,
                      ),
                      if (notices.isNotEmpty)
                        PositionedDirectional(
                          top: 1,
                          end: 1,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: palette.primaryContainer,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: palette.background,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.marginMobile,
              AppSpacing.xs,
              AppSpacing.marginMobile,
              kNavBarContentHeight + 48,
            ),
            sliver: SliverList.list(
              children: [
                Text(
                  s.navProfile,
                  style: AppTypography.displayLg.copyWith(color: palette.ink),
                ),
                const SizedBox(height: AppSpacing.stackLg),
                _HeroCard(profile: profile, type: type, s: s),
                const SizedBox(height: AppSpacing.stackLg),
                Row(
                  children: [
                    _StatTile(
                      value: '$acceptedDays',
                      label: s.plansAccepted,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    _StatTile(
                      value: '$mealsCooked',
                      label: s.mealsCooked,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    _StatTile(
                      value: _formatKcal(targets.calories),
                      label: s.avgDailyKcal,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.stackLg),
                const WeeklyPodiumCard(),
                const SizedBox(height: AppSpacing.stackLg),
                _SettingsCard(
                  children: [
                    _SettingsRow(
                      icon: Symbols.language,
                      title: s.language,
                      trailing: s.isAr ? s.arabic : s.english,
                      onTap: () =>
                          ref.read(localeControllerProvider.notifier).toggle(),
                    ),
                    _SettingsRow(
                      icon: Symbols.monitor_heart,
                      title: s.editHealthProfile,
                      onTap: () {
                        ref.read(profileControllerProvider.notifier).reset();
                        ref
                            .read(onboardingCompletedProvider.notifier)
                            .restart();
                        context.go(AppRoutes.onboarding);
                      },
                    ),
                    _SettingsRow(
                      icon: Symbols.ads_click,
                      title: s.dailyCalorieTarget,
                      trailing: '${targets.calories} ${s.kcal}',
                      onTap: () => showCalorieTargetSheet(context),
                    ),
                    _SettingsRow(
                      icon: isDark ? Symbols.dark_mode : Symbols.light_mode,
                      title: s.appearance,
                      trailing: isDark ? s.darkMode : s.lightMode,
                      onTap: () =>
                          ref.read(themeModeControllerProvider.notifier).toggle(),
                    ),
                    _SettingsRow(
                      icon: Symbols.notifications_active,
                      title: s.notifications,
                      trailing: reminderPrefs.anyOn
                          ? s.remindersOn
                          : s.remindersOff,
                      onTap: () => showNotificationPrefsSheet(context),
                    ),
                    _SettingsRow(
                      icon: Symbols.storefront,
                      title: s.connectedStores,
                      trailing: s.storeCount(connectedStores.length),
                      onTap: () => showConnectedStoresSheet(context),
                    ),
                    _SettingsRow(
                      icon: Symbols.trophy,
                      title: s.weeklyTop3,
                      trailing: s.thisWeek,
                      onTap: () => context.push(AppRoutes.rewards),
                    ),
                    _SettingsRow(
                      icon: Symbols.workspace_premium,
                      title: s.sufrahPlus,
                      onTap: () => context.push(AppRoutes.subscription),
                    ),
                    _SettingsRow(
                      icon: Symbols.help,
                      title: s.helpSupport,
                      showDivider: false,
                      onTap: () => showHelpSheet(context),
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

  static String _formatKcal(int value) {
    final digits = value.toString();
    if (digits.length <= 3) return digits;
    return '${digits.substring(0, digits.length - 3)},${digits.substring(digits.length - 3)}';
  }
}

class _HeaderAvatar extends StatelessWidget {
  const _HeaderAvatar({required this.path});

  final String path;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: context.palette.outlineVariant.withOpacity(0.3),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(path, fit: BoxFit.cover),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.profile,
    required this.type,
    required this.s,
  });

  final UserProfile profile;
  final ProfileType type;
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.stackLg),
      decoration: BoxDecoration(
        borderRadius: AppRadius.card,
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [palette.primary, palette.primaryContainer],
        ),
        boxShadow: AppShadows.actionOf(palette),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          PositionedDirectional(
            end: -32,
            top: -32,
            child: IgnorePointer(
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
          ),
          Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity(0.2), width: 2),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(AppImages.avatarProfile, fit: BoxFit.cover),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.activeProfile.toUpperCase(),
                      style: AppTypography.labelSm.copyWith(
                        color: Colors.white.withOpacity(0.7),
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      type.label(s.isAr),
                      style: AppTypography.displayMd.copyWith(
                        color: Colors.white,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (profile.conditions.isNotEmpty ||
              profile.customAllergies.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                for (final c in profile.conditions)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(c.icon, size: 14, weight: 400, color: Colors.white),
                        const SizedBox(width: 6),
                        Text(
                          c.label(s.isAr),
                          style: AppTypography.labelBold
                              .copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                for (final allergy in profile.customAllergies)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Symbols.allergy,
                            size: 14, weight: 400, color: Colors.white),
                        const SizedBox(width: 6),
                        Text(
                          allergy,
                          style: AppTypography.labelBold
                              .copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ],
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.fromBorderSide(palette.hairline),
          boxShadow: AppShadows.cardOf(palette),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: AppTypography.numeralXl.copyWith(color: palette.primary),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style:
                  AppTypography.labelSm.copyWith(color: palette.inkSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.card,
        border: Border.fromBorderSide(palette.hairline),
        boxShadow: AppShadows.cardOf(palette),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailing,
    this.showDivider = true,
  });

  final IconData icon;
  final String title;
  final String? trailing;
  final VoidCallback onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Icon(icon, size: 24, weight: 300, color: palette.outline),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    title,
                    style: AppTypography.bodyLg.copyWith(color: palette.ink),
                  ),
                ),
                if (trailing != null) ...[
                  Text(
                    trailing!,
                    style: AppTypography.bodyMd
                        .copyWith(color: palette.inkSecondary),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                ],
                Transform.flip(
                  flipX: Directionality.of(context) == TextDirection.rtl,
                  child: Icon(
                    Symbols.chevron_right,
                    size: 20,
                    weight: 300,
                    color: palette.inkSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
            child: Divider(
              height: 1,
              thickness: 1,
              color: palette.outlineVariant.withOpacity(0.3),
            ),
          ),
      ],
    );
  }
}
