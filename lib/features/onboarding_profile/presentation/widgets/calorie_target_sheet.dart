import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/ltr_text.dart';
import '../../../meal_planner/domain/nutrition_targets.dart';
import '../../../meal_planner/presentation/controllers/meal_plan_controller.dart';
import '../controllers/calorie_target_controller.dart';
import '../controllers/profile_controller.dart';
import 'settings_sheet.dart';

Future<void> showCalorieTargetSheet(BuildContext context) {
  return showSettingsSheet(
    context: context,
    child: const CalorieTargetSheet(),
  );
}

class CalorieTargetSheet extends ConsumerStatefulWidget {
  const CalorieTargetSheet({super.key});

  @override
  ConsumerState<CalorieTargetSheet> createState() => _CalorieTargetSheetState();
}

class _CalorieTargetSheetState extends ConsumerState<CalorieTargetSheet> {
  int? _draft;

  int get _value =>
      _draft ?? ref.read(nutritionTargetsProvider).calories;

  void _nudge(int delta) {
    setState(() {
      _draft = (_value + delta).clamp(
        NutritionTargets.minCalories,
        NutritionTargets.maxCalories,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final palette = context.palette;
    final profile = ref.watch(profileControllerProvider);
    final defaultKcal = NutritionTargets.defaultCaloriesFor(profile.type);
    final preview = NutritionTargets.fromCalories(_value);
    final isDefault = _value == defaultKcal;

    return SettingsSheetScaffold(
      title: s.dailyCalorieTarget,
      subtitle: s.calorieTargetHint,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          LtrText(
            '${preview.calories}',
            style: AppTypography.numeralXl.copyWith(color: palette.primary),
          ),
          const SizedBox(height: 4),
          Text(
            s.kcal,
            style: AppTypography.labelSm.copyWith(color: palette.inkSecondary),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              _StepButton(
                icon: Symbols.remove,
                tooltip: s.decreaseCalories,
                onTap: () => _nudge(-NutritionTargets.calorieStep),
              ),
              Expanded(
                child: Slider(
                  min: NutritionTargets.minCalories.toDouble(),
                  max: NutritionTargets.maxCalories.toDouble(),
                  divisions: (NutritionTargets.maxCalories -
                          NutritionTargets.minCalories) ~/
                      NutritionTargets.calorieStep,
                  value: _value.toDouble(),
                  activeColor: palette.primaryContainer,
                  onChanged: (v) => setState(() => _draft = v.round()),
                ),
              ),
              _StepButton(
                icon: Symbols.add,
                tooltip: s.increaseCalories,
                onTap: () => _nudge(NutritionTargets.calorieStep),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              _MacroChip(
                label: s.protein,
                grams: preview.proteinG,
                color: palette.protein,
                gramsShort: s.gramsShort,
              ),
              const SizedBox(width: AppSpacing.xs),
              _MacroChip(
                label: s.carbs,
                grams: preview.carbsG,
                color: palette.carbs,
                gramsShort: s.gramsShort,
              ),
              const SizedBox(width: AppSpacing.xs),
              _MacroChip(
                label: s.fat,
                grams: preview.fatsG,
                color: palette.fat,
                gramsShort: s.gramsShort,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            s.profileDefaultKcal(defaultKcal),
            style: AppTypography.labelSm.copyWith(color: palette.inkSecondary),
          ),
          const SizedBox(height: AppSpacing.md),
          if (!isDefault) ...[
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => setState(() => _draft = defaultKcal),
                child: Text(s.resetToDefault),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final controller =
                    ref.read(calorieTargetControllerProvider.notifier);
                if (_value == defaultKcal) {
                  controller.reset();
                } else {
                  controller.setCalories(_value);
                }
                Navigator.of(context).pop();
              },
              child: Text(s.saveTarget),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return IconButton(
      tooltip: tooltip,
      onPressed: onTap,
      style: IconButton.styleFrom(
        backgroundColor: palette.primaryTint,
        foregroundColor: palette.primary,
      ),
      icon: Icon(icon, size: 20, weight: 400),
    );
  }
}

class _MacroChip extends StatelessWidget {
  const _MacroChip({
    required this.label,
    required this.grams,
    required this.color,
    required this.gramsShort,
  });

  final String label;
  final double grams;
  final Color color;
  final String gramsShort;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: palette.surfaceLow,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style:
                  AppTypography.labelSm.copyWith(color: palette.inkSecondary),
            ),
            const SizedBox(height: 4),
            LtrText(
              '${grams.round()} $gramsShort',
              style: AppTypography.labelBold.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
