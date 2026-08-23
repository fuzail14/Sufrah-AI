import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/ingredient.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/ltr_text.dart';
import '../../domain/basket_line.dart';

/// One grocery aisle: a labelled header plus a single card holding every line
/// in that aisle, hairline-divided so the card reads as one shelf.
class AisleSection extends StatelessWidget {
  const AisleSection({
    super.key,
    required this.aisle,
    required this.lines,
    required this.isAr,
    required this.ticked,
    required this.onToggle,
  });

  final GroceryAisle aisle;
  final List<BasketLine> lines;
  final bool isAr;
  final Set<String> ticked;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            children: [
              Icon(aisle.icon, size: 20, weight: 400, color: palette.primary),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  aisle.label(isAr),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyLg.copyWith(color: palette.ink),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs, vertical: 4),
                decoration: BoxDecoration(
                  color: palette.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  '${lines.length}',
                  style: AppTypography.labelSm
                      .copyWith(color: palette.inkSecondary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Container(
          decoration: BoxDecoration(
            color: palette.isDark ? palette.surfaceContainer : palette.surface,
            borderRadius: AppRadius.card,
            border: Border.fromBorderSide(palette.hairline),
            boxShadow: AppShadows.cardOf(palette),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (var i = 0; i < lines.length; i++) ...[
                if (i > 0)
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: palette.surfaceHighest,
                  ),
                BasketLineRow(
                  line: lines[i],
                  isAr: isAr,
                  ticked: ticked.contains(lines[i].ingredient.id),
                  onTap: () => onToggle(lines[i].ingredient.id),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class BasketLineRow extends StatelessWidget {
  const BasketLineRow({
    super.key,
    required this.line,
    required this.isAr,
    required this.ticked,
    required this.onTap,
  });

  final BasketLine line;
  final bool isAr;
  final bool ticked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final note = line.ingredient.note(isAr);

    return Semantics(
      button: true,
      checked: ticked,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ticked ? palette.primary : Colors.transparent,
                  border: ticked
                      ? null
                      : Border.all(color: palette.outline),
                ),
                child: ticked
                    ? Icon(Symbols.check,
                        size: 14, fill: 1, color: palette.onPrimary)
                    : null,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      line.ingredient.name(isAr),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodyMd.copyWith(
                        color: ticked ? palette.outline : palette.ink,
                        decoration: ticked
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        decorationColor: palette.outline,
                      ),
                    ),
                    if (note != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        note,
                        style: AppTypography.labelSm
                            .copyWith(color: palette.inkSecondary),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              // Only worth surfacing when several recipes stack onto one line.
              if (line.recipeCount > 1) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs, vertical: 2),
                  decoration: BoxDecoration(
                    color: palette.saffronContainer,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    '×${line.recipeCount}',
                    style: AppTypography.labelBold
                        .copyWith(color: palette.onSaffronContainer),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
              LtrText(
                line.quantityLabel(isAr),
                style: AppTypography.bodyMd.copyWith(
                  color: ticked ? palette.outline : palette.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
