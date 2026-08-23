import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import 'settings_sheet.dart';

Future<void> showHelpSheet(BuildContext context) {
  return showSettingsSheet(
    context: context,
    child: const HelpSheet(),
  );
}

class HelpSheet extends ConsumerWidget {
  const HelpSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final palette = context.palette;

    return SettingsSheetScaffold(
      title: s.helpSupport,
      scrollable: true,
      child: ListView(
        children: [
          Text(
            s.howSufrahWorks,
            style: AppTypography.bodyLg.copyWith(color: palette.ink),
          ),
          const SizedBox(height: AppSpacing.md),
          _HowStep(index: 1, title: s.helpStep1Title, body: s.helpStep1Body),
          _HowStep(index: 2, title: s.helpStep2Title, body: s.helpStep2Body),
          _HowStep(index: 3, title: s.helpStep3Title, body: s.helpStep3Body),
          const SizedBox(height: AppSpacing.lg),
          Text(
            s.faqTitle,
            style: AppTypography.bodyLg.copyWith(color: palette.ink),
          ),
          const SizedBox(height: AppSpacing.xs),
          _FaqTile(question: s.faqDietTitle, answer: s.faqDietBody),
          _FaqTile(question: s.faqCaloriesTitle, answer: s.faqCaloriesBody),
          _FaqTile(question: s.faqExportTitle, answer: s.faqExportBody),
          const SizedBox(height: AppSpacing.md),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: palette.surfaceLow,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.helpDisclaimerTitle,
                  style: AppTypography.labelBold.copyWith(color: palette.ink),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  s.medicalDisclaimer,
                  style: AppTypography.bodyMd
                      .copyWith(color: palette.inkSecondary),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  s.helpDemoNote,
                  style: AppTypography.bodyMd
                      .copyWith(color: palette.inkSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(s.done),
          ),
        ],
      ),
    );
  }
}

class _HowStep extends StatelessWidget {
  const _HowStep({
    required this.index,
    required this.title,
    required this.body,
  });

  final int index;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: palette.primaryTint,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$index',
              style: AppTypography.labelBold.copyWith(color: palette.primary),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.bodyLg.copyWith(color: palette.ink),
                ),
                const SizedBox(height: 2),
                Text(
                  body,
                  style: AppTypography.bodyMd
                      .copyWith(color: palette.inkSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  const _FaqTile({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(bottom: AppSpacing.sm),
        iconColor: palette.outline,
        collapsedIconColor: palette.outline,
        title: Text(
          question,
          style: AppTypography.bodyMd.copyWith(color: palette.ink),
        ),
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              answer,
              style:
                  AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
            ),
          ),
        ],
      ),
    );
  }
}
