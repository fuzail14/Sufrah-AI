import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/health_profile.dart';
import '../controllers/profile_controller.dart';
import '../widgets/onboarding_scaffold.dart';
import '../widgets/profile_card.dart';

/// Step one of onboarding: choose the archetype that drives every downstream
/// recommendation.
class OnboardingProfileScreen extends ConsumerWidget {
  const OnboardingProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final palette = context.palette;
    final profile = ref.watch(profileControllerProvider);
    final controller = ref.read(profileControllerProvider.notifier);

    final cards = <(ProfileType, String, String)>[
      (ProfileType.gym, s.profileGym, s.profileGymDesc),
      (ProfileType.patient, s.profilePatient, s.profilePatientDesc),
      (ProfileType.normal, s.profileNormal, s.profileNormalDesc),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                AppSpacing.stackXl,
                AppSpacing.marginMobile,
                // Clears the pinned action bar.
                140,
              ),
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.stepOf(1, 2),
                            style: AppTypography.labelSm
                                .copyWith(color: palette.inkSecondary),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            s.onbTitle,
                            style: AppTypography.displayLg
                                .copyWith(color: palette.primary),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            s.onbSubtitle,
                            style: AppTypography.bodyMd
                                .copyWith(color: palette.inkSecondary),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _LanguagePill(
                      label: s.languageToggle,
                      onTap: () =>
                          ref.read(localeControllerProvider.notifier).toggle(),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.stackLg),
                for (final (type, title, subtitle) in cards) ...[
                  ProfileCard(
                    type: type,
                    title: title,
                    subtitle: subtitle,
                    selected: profile.type == type,
                    onTap: () => controller.selectType(type),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ],
            ),
            OnboardingActionBar(
              child: ElevatedButton(
                onPressed: profile.type == null
                    ? null
                    : () => _advance(ref, context, profile.type!),
                child: Text(s.continueCta),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _advance(WidgetRef ref, BuildContext context, ProfileType type) {
    // Only the medical archetype needs the second step.
    if (type == ProfileType.patient) {
      context.go(AppRoutes.conditions);
    } else {
      ref.read(onboardingCompletedProvider.notifier).finish();
      context.go(AppRoutes.planner);
    }
  }
}

class _LanguagePill extends StatelessWidget {
  const _LanguagePill({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Material(
      color: palette.surfaceHigh,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs,
          ),
          child: Text(
            label,
            style: AppTypography.labelBold.copyWith(color: palette.primary),
          ),
        ),
      ),
    );
  }
}
