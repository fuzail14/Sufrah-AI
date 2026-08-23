import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/recipe.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../controllers/checklist_controller.dart';

/// Interactive ingredient list. Checking an item marks it as "have it at
/// home", which removes it from the basket aggregation.
class IngredientChecklist extends ConsumerWidget {
  const IngredientChecklist({super.key, required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final stocked = ref.watch(checklistProvider(recipe.id));
    final controller = ref.read(checklistProvider(recipe.id).notifier);

    return Column(
      children: [
        for (final ing in recipe.ingredients)
          _IngredientRow(
            name: ing.name(s.isAr),
            quantity: ing.quantityLabel(s.isAr),
            checked: stocked.contains(ing.id),
            onTap: () => controller.toggle(ing.id),
          ),
      ],
    );
  }
}

class _IngredientRow extends StatelessWidget {
  const _IngredientRow({
    required this.name,
    required this.quantity,
    required this.checked,
    required this.onTap,
  });

  final String name;
  final String quantity;
  final bool checked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Semantics(
      button: true,
      checked: checked,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: checked ? palette.primary : Colors.transparent,
                  border: checked
                      ? null
                      : Border.all(color: palette.outlineVariant, width: 2),
                ),
                child: checked
                    ? Icon(Symbols.check,
                        size: 14, fill: 1, color: palette.onPrimary)
                    : null,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  name,
                  style: AppTypography.bodyMd.copyWith(
                    color: checked ? palette.outline : palette.ink,
                    decoration: checked
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    decorationColor: palette.outline,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                quantity,
                style: AppTypography.labelSm.copyWith(
                  color: checked ? palette.outlineVariant : palette.outline,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
