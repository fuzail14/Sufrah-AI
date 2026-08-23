import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/health_profile.dart';
import '../controllers/profile_controller.dart';
import '../widgets/condition_tile.dart';
import '../widgets/onboarding_scaffold.dart';

/// Step two of onboarding for every archetype: medical conditions, diets
/// (keto, sugar-free), KSA-common allergies, and a custom allergen field.
class HealthConditionsScreen extends ConsumerWidget {
  const HealthConditionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final isAr = ref.watch(isArabicProvider);
    final palette = context.palette;
    final profile = ref.watch(profileControllerProvider);
    final controller = ref.read(profileControllerProvider.notifier);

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
                140,
              ),
              children: [
                Row(
                  children: [
                    const SizedBox(
                      width: 96,
                      child: Row(
                        children: [
                          _ProgressBar(active: false),
                          SizedBox(width: AppSpacing.xs),
                          _ProgressBar(active: true),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      s.stepOf(2, 2),
                      style: AppTypography.labelBold
                          .copyWith(color: palette.outline),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.stackLg),
                Text(
                  s.conditionsTitle,
                  style: AppTypography.displayMd.copyWith(color: palette.ink),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  s.conditionsSubtitle,
                  style:
                      AppTypography.bodyLg.copyWith(color: palette.inkSecondary),
                ),
                const SizedBox(height: AppSpacing.stackLg),
                _GroupHeader(label: s.sectionMedical),
                for (final c in HealthCondition.values
                    .where((c) => c.group == ConditionGroup.medical)) ...[
                  ConditionTile(
                    condition: c,
                    isAr: isAr,
                    selected: profile.conditions.contains(c),
                    onTap: () => controller.toggleCondition(c),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                _GroupHeader(label: s.sectionDiets),
                for (final c in HealthCondition.values
                    .where((c) => c.group == ConditionGroup.diet)) ...[
                  ConditionTile(
                    condition: c,
                    isAr: isAr,
                    selected: profile.conditions.contains(c),
                    onTap: () => controller.toggleCondition(c),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                _GroupHeader(label: s.sectionAllergies),
                for (final c in HealthCondition.values
                    .where((c) => c.group == ConditionGroup.allergy)) ...[
                  ConditionTile(
                    condition: c,
                    isAr: isAr,
                    selected: profile.conditions.contains(c),
                    onTap: () => controller.toggleCondition(c),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                _GroupHeader(label: s.sectionCustomAllergy),
                _CustomAllergyField(s: s),
                if (profile.customAllergies.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final allergy in profile.customAllergies)
                        InputChip(
                          label: Text(allergy),
                          onDeleted: () =>
                              controller.removeCustomAllergy(allergy),
                          deleteIconColor: palette.outline,
                          backgroundColor: palette.surfaceContainer,
                          side: BorderSide.none,
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Icon(Symbols.shield,
                        size: 16, weight: 300, color: palette.outline),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: Text(
                        s.medicalDisclaimer,
                        style: AppTypography.labelSm.copyWith(
                          fontWeight: FontWeight.w400,
                          color: palette.outline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            OnboardingActionBar(
              child: Row(
                children: [
                  _BackButton(
                    label: s.back,
                    onTap: () => context.go(AppRoutes.onboarding),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        ref
                            .read(onboardingCompletedProvider.notifier)
                            .finish();
                        context.go(AppRoutes.planner);
                      },
                      child: Text(
                        profile.conditions.isEmpty &&
                                profile.customAllergies.isEmpty
                            ? s.skipForNow
                            : s.buildMyWeek,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Text(
        label,
        style: AppTypography.labelBold.copyWith(color: palette.primary),
      ),
    );
  }
}

class _CustomAllergyField extends ConsumerStatefulWidget {
  const _CustomAllergyField({required this.s});

  final AppStrings s;

  @override
  ConsumerState<_CustomAllergyField> createState() =>
      _CustomAllergyFieldState();
}

class _CustomAllergyFieldState extends ConsumerState<_CustomAllergyField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    ref
        .read(profileControllerProvider.notifier)
        .addCustomAllergy(_controller.text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _submit(),
      decoration: InputDecoration(
        hintText: widget.s.customAllergyHint,
        hintStyle:
            AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
        filled: true,
        fillColor: palette.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: palette.surfaceHigh),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: palette.surfaceHigh),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: palette.primary),
        ),
        suffixIcon: TextButton(
          onPressed: _submit,
          child: Text(widget.s.addAllergy),
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.active});


  final bool active;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Expanded(
      child: Container(
        height: 4,
        decoration: BoxDecoration(
          color: active ? palette.primary : palette.surfaceHigh,
          borderRadius: BorderRadius.circular(AppRadius.xs),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: palette.surfaceContainer,
        borderRadius: AppRadius.button,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: 56,
            height: 56,
            child: Transform.flip(
              flipX: Directionality.of(context) == TextDirection.rtl,
              child: Icon(
                Symbols.arrow_back,
                size: 24,
                weight: 300,
                color: palette.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
