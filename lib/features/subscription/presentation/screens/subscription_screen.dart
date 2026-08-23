import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

/// Visual shelf for Sufrah Plus. Checkout is intentionally not wired.
class SubscriptionScreen extends ConsumerWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final palette = context.palette;

    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        backgroundColor: palette.background,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          tooltip: s.back,
          onPressed: () => context.pop(),
          icon: Transform.flip(
            flipX: Directionality.of(context) == TextDirection.rtl,
            child: Icon(Symbols.arrow_back, color: palette.ink),
          ),
        ),
        title: Text(
          s.sufrahPlus,
          style: AppTypography.titleMd.copyWith(color: palette.ink),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.marginMobile,
          AppSpacing.sm,
          AppSpacing.marginMobile,
          AppSpacing.stackXl,
        ),
        children: [
          Text(
            s.plusTagline,
            style: AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
          ),
          const SizedBox(height: AppSpacing.stackLg),
          _PlanCard(
            title: s.plusMonthly,
            price: s.plusPriceMonth,
          ),
          const SizedBox(height: AppSpacing.sm),
          _PlanCard(
            title: s.plusYearly,
            price: s.plusPriceYear,
            badge: s.plusBestValue,
            highlight: true,
            footnote: s.plusYearlySave,
          ),
          const SizedBox(height: AppSpacing.sm),
          _PlanCard(
            title: s.plusFamily,
            price: s.plusPriceFamily,
            footnote: s.plusSeats,
          ),
          const SizedBox(height: AppSpacing.stackLg),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text(s.plusNotWired)));
              },
              child: Text(s.plusContinue),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            s.plusNotWired,
            textAlign: TextAlign.center,
            style: AppTypography.labelSm.copyWith(color: palette.inkSecondary),
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.price,
    this.badge,
    this.footnote,
    this.highlight = false,
  });

  final String title;
  final String price;
  final String? badge;
  final String? footnote;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: highlight ? palette.primaryTint : palette.surface,
        borderRadius: AppRadius.card,
        border: highlight
            ? Border.all(color: palette.primaryContainer, width: 1.5)
            : Border.fromBorderSide(palette.hairline),
        boxShadow: AppShadows.cardOf(palette),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppTypography.bodyLg.copyWith(color: palette.ink),
                ),
              ),
              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: palette.saffronContainer,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    badge!,
                    style: AppTypography.labelSm.copyWith(
                      color: palette.onSaffronContainer,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            price,
            style: AppTypography.titleMd.copyWith(color: palette.primary),
          ),
          if (footnote != null) ...[
            const SizedBox(height: 4),
            Text(
              footnote!,
              style: AppTypography.bodyMd.copyWith(color: palette.inkSecondary),
            ),
          ],
        ],
      ),
    );
  }
}
