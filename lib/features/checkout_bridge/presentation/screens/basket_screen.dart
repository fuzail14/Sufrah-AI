import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/domain/entities/ingredient.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_images.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/first_load_gate.dart';
import '../../../meal_planner/presentation/controllers/meal_plan_controller.dart';
import '../../../onboarding_profile/presentation/controllers/connected_stores_controller.dart';
import '../../domain/basket_line.dart';
import '../../domain/delivery_partner.dart';
import '../controllers/basket_controller.dart';
import '../controllers/export_controller.dart';
import '../widgets/aisle_section.dart';
import '../widgets/basket_skeleton.dart';
import '../widgets/export_success_modal.dart';
import '../widgets/partner_button.dart';

/// The week's missing ingredients, merged and grouped the way a shop is laid
/// out, with a persistent hand-off sheet at the bottom.
class BasketScreen extends ConsumerStatefulWidget {
  const BasketScreen({super.key});

  @override
  ConsumerState<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends ConsumerState<BasketScreen> {
  bool _modalOpen = false;

  void _maybeShowSuccess({
    required AppStrings s,
    required int itemCount,
  }) {
    final export = ref.read(exportControllerProvider);
    if (!export.isSuccess || _modalOpen || export.partner == null) return;
    _modalOpen = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      showExportSuccessModal(
        context,
        s: s,
        partner: export.partner!,
        itemCount: itemCount,
        onDone: () {
          Navigator.of(context, rootNavigator: true).pop();
          _modalOpen = false;
          ref.read(basketControllerProvider.notifier).clear();
          ref.read(basketTicksProvider.notifier).clear();
          ref.read(exportControllerProvider.notifier).reset();
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final palette = context.palette;
    final lines = ref.watch(basketLinesProvider);
    final aisles = ref.watch(basketAislesProvider);
    ref.watch(exportControllerProvider);

    _maybeShowSuccess(s: s, itemCount: lines.length);

    return FirstLoadGate(
      skeleton: const BasketSkeleton(),
      child: Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          s.smartBasket,
          style: AppTypography.displayMd.copyWith(color: palette.primary),
        ),
        actions: [
          if (lines.isNotEmpty)
            TextButton(
              onPressed: () {
                ref.read(basketControllerProvider.notifier).clear();
                ref.read(basketTicksProvider.notifier).clear();
                ref.read(exportControllerProvider.notifier).reset();
              },
              child: Text(
                s.clear,
                style: AppTypography.bodyMd.copyWith(color: palette.error),
              ),
            ),
        ],
      ),
      body: lines.isEmpty
          ? _EmptyBasket(s: s, onAddWeek: _addWeek)
          : _BasketList(lines: lines, aisles: aisles, s: s),
      bottomSheet: lines.isEmpty ? null : _ExportSheet(s: s),
      ),
    );
  }

  void _addWeek() {
    final ids = ref.read(weeklyRecipesProvider).map((r) => r.id);
    ref.read(basketControllerProvider.notifier).addAll(ids);
  }
}

class _EmptyBasket extends StatelessWidget {
  const _EmptyBasket({required this.s, required this.onAddWeek});

  final AppStrings s;
  final VoidCallback onAddWeek;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    final circle = (width * 0.62).clamp(180.0, 280.0);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.xl,
        AppSpacing.marginMobile,
        AppSpacing.xxl,
      ),
      child: Column(
        children: [
          ClipOval(
            child: Image.asset(
              AppImages.emptyBasket,
              width: circle,
              height: circle,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: AppSpacing.stackLg),
          Text(
            s.emptyBasket,
            textAlign: TextAlign.center,
            style: AppTypography.displayMd.copyWith(color: palette.ink),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            s.emptyBasketSubtitle,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
          ),
          const SizedBox(height: AppSpacing.stackLg),
          SizedBox(
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.pill),
                boxShadow: AppShadows.actionOf(palette),
              ),
              child: ElevatedButton(
                onPressed: onAddWeek,
                style: ElevatedButton.styleFrom(
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Symbols.add_circle, size: 20, weight: 300),
                    const SizedBox(width: AppSpacing.xs),
                    Flexible(
                      child: Text(
                        s.addWeeksIngredients,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BasketList extends ConsumerWidget {
  const _BasketList({
    required this.lines,
    required this.aisles,
    required this.s,
  });

  final List<BasketLine> lines;
  final List<GroceryAisle> aisles;
  final AppStrings s;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = context.palette;
    final ticked = ref.watch(basketTicksProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.xs,
        AppSpacing.marginMobile,
        // Clears the export sheet.
        260,
      ),
      children: [
        Column(
          children: [
            Text(
              s.isAr
                  ? s.basketSummary(lines.length)
                  : s.basketSummary(lines.length).toUpperCase(),
              textAlign: TextAlign.center,
              style: AppTypography.forLocale(
                AppTypography.labelSm,
                isAr: s.isAr,
              ).copyWith(
                color: palette.inkSecondary,
                letterSpacing: s.isAr ? 0 : 0.8,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Container(
              width: 48,
              height: 1,
              decoration: BoxDecoration(
                color: palette.outlineVariant,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.stackLg),
        for (final aisle in aisles) ...[
          AisleSection(
            aisle: aisle,
            lines: lines.where((l) => l.aisle == aisle).toList(),
            isAr: s.isAr,
            ticked: ticked,
            onToggle: (id) =>
                ref.read(basketTicksProvider.notifier).toggle(id),
          ),
          const SizedBox(height: AppSpacing.stackLg),
        ],
      ],
    );
  }
}

class _ExportSheet extends ConsumerWidget {
  const _ExportSheet({required this.s});

  final AppStrings s;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = context.palette;
    final export = ref.watch(exportControllerProvider);
    final controller = ref.read(exportControllerProvider.notifier);
    final lineCount = ref.watch(basketLinesProvider).length;
    final connected = ref.watch(connectedStoresControllerProvider);
    final partners = DeliveryPartner.values
        .where(connected.contains)
        .toList(growable: false);

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.md,
        AppSpacing.marginMobile,
        AppSpacing.stackLg,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: AppRadius.sheet,
        boxShadow: AppShadows.sheetOf(palette),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 6,
              decoration: BoxDecoration(
                color: palette.surfaceHigh,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    s.readyToExport,
                    style: AppTypography.titleMd.copyWith(color: palette.ink),
                  ),
                ),
                Text(
                  s.itemCount(lineCount),
                  style: AppTypography.labelSm
                      .copyWith(color: palette.inkSecondary),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            if (partners.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Column(
                  children: [
                    Text(
                      s.noStoreConnected,
                      style: AppTypography.bodyLg.copyWith(color: palette.ink),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      s.connectStoreHint,
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyMd
                          .copyWith(color: palette.inkSecondary),
                    ),
                  ],
                ),
              )
            else
              for (var i = 0; i < partners.length; i++)
                Padding(
                  padding: EdgeInsets.only(
                    bottom: i == partners.length - 1 ? 0 : AppSpacing.xs,
                  ),
                  child: PartnerButton(
                    partner: partners[i],
                    isAr: s.isAr,
                    processingLabel: s.processingIngredients,
                    processing:
                        export.isProcessing && export.partner == partners[i],
                    disabled: export.isProcessing,
                    onTap: () => controller.export(partners[i]),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
