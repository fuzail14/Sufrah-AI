import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../controllers/in_app_notices.dart';
import '../controllers/notification_prefs_controller.dart';
import 'settings_sheet.dart';

Future<void> showNotificationPrefsSheet(BuildContext context) {
  return showSettingsSheet(
    context: context,
    child: const NotificationPrefsSheet(),
  );
}

Future<void> showNotificationInboxSheet(BuildContext context) {
  final host = context;
  return showSettingsSheet(
    context: context,
    child: NotificationInboxSheet(hostContext: host),
  );
}

class NotificationPrefsSheet extends ConsumerWidget {
  const NotificationPrefsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final prefs = ref.watch(notificationPrefsControllerProvider);
    final controller = ref.read(notificationPrefsControllerProvider.notifier);

    return SettingsSheetScaffold(
      title: s.notifications,
      subtitle: s.notificationsDisclaimer,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              s.mealReminders,
              style: AppTypography.labelBold.copyWith(
                color: context.palette.inkSecondary,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          _ToggleRow(
            title: s.breakfast,
            value: prefs.breakfast,
            onChanged: (_) => controller.toggleBreakfast(),
          ),
          _ToggleRow(
            title: s.lunch,
            value: prefs.lunch,
            onChanged: (_) => controller.toggleLunch(),
          ),
          _ToggleRow(
            title: s.dinner,
            value: prefs.dinner,
            onChanged: (_) => controller.toggleDinner(),
          ),
          _ToggleRow(
            title: s.planReminder,
            subtitle: s.planReminderSubtitle,
            value: prefs.planReady,
            showDivider: false,
            onChanged: (_) => controller.togglePlanReady(),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(s.done),
            ),
          ),
        ],
      ),
    );
  }
}

class NotificationInboxSheet extends ConsumerWidget {
  const NotificationInboxSheet({super.key, required this.hostContext});

  /// Profile screen context — the sheet's own context dies when we pop.
  final BuildContext hostContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final prefs = ref.watch(notificationPrefsControllerProvider);
    final notices = ref.watch(inAppNoticesProvider);
    final palette = context.palette;

    return SettingsSheetScaffold(
      title: s.notifications,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (notices.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
              child: Column(
                children: [
                  Icon(
                    Symbols.notifications_off,
                    size: 36,
                    weight: 300,
                    color: palette.outline,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    prefs.anyOn ? s.caughtUp : s.remindersOffTitle,
                    textAlign: TextAlign.center,
                    style: AppTypography.bodyLg.copyWith(color: palette.ink),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    prefs.anyOn ? s.notificationsDisclaimer : s.remindersOffBody,
                    textAlign: TextAlign.center,
                    style: AppTypography.bodyMd
                        .copyWith(color: palette.inkSecondary),
                  ),
                ],
              ),
            )
          else
            for (var i = 0; i < notices.length; i++) ...[
              if (i > 0)
                Divider(
                  height: 1,
                  color: palette.outlineVariant.withOpacity(0.3),
                ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      notices[i].icon,
                      size: 22,
                      weight: 300,
                      color: palette.primary,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notices[i].title,
                            style: AppTypography.bodyLg
                                .copyWith(color: palette.ink),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            notices[i].body,
                            style: AppTypography.bodyMd
                                .copyWith(color: palette.inkSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (hostContext.mounted) {
                    showNotificationPrefsSheet(hostContext);
                  }
                });
              },
              child: Text(s.manageReminders),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(s.done),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.showDivider = true,
  });

  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.bodyLg.copyWith(color: palette.ink),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: AppTypography.bodyMd
                            .copyWith(color: palette.inkSecondary),
                      ),
                    ],
                  ],
                ),
              ),
              Switch(
                value: value,
                onChanged: onChanged,
                activeColor: palette.primaryContainer,
              ),
            ],
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            color: palette.outlineVariant.withOpacity(0.3),
          ),
      ],
    );
  }
}
