import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../checkout_bridge/domain/delivery_partner.dart';
import '../controllers/connected_stores_controller.dart';
import 'settings_sheet.dart';

Future<void> showConnectedStoresSheet(BuildContext context) {
  return showSettingsSheet(
    context: context,
    child: const ConnectedStoresSheet(),
  );
}

class ConnectedStoresSheet extends ConsumerWidget {
  const ConnectedStoresSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final connected = ref.watch(connectedStoresControllerProvider);
    final controller = ref.read(connectedStoresControllerProvider.notifier);
    final palette = context.palette;

    return SettingsSheetScaffold(
      title: s.connectedStores,
      subtitle: s.storesHint,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final partner in DeliveryPartner.values) ...[
            _StoreRow(
              partner: partner,
              isAr: s.isAr,
              connected: connected.contains(partner),
              connectLabel: s.connect,
              disconnectLabel: s.disconnect,
              connectedLabel: s.connected,
              notConnectedLabel: s.notConnected,
              onToggle: () => controller.toggle(partner),
            ),
            if (partner != DeliveryPartner.values.last)
              Divider(
                height: 1,
                color: palette.outlineVariant.withOpacity(0.3),
              ),
          ],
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

class _StoreRow extends StatelessWidget {
  const _StoreRow({
    required this.partner,
    required this.isAr,
    required this.connected,
    required this.connectLabel,
    required this.disconnectLabel,
    required this.connectedLabel,
    required this.notConnectedLabel,
    required this.onToggle,
  });

  final DeliveryPartner partner;
  final bool isAr;
  final bool connected;
  final String connectLabel;
  final String disconnectLabel;
  final String connectedLabel;
  final String notConnectedLabel;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final logo = partner.logoAsset;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: partner.background,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            alignment: Alignment.center,
            clipBehavior: Clip.antiAlias,
            child: logo != null
                ? Padding(
                    padding: const EdgeInsets.all(8),
                    child: Image.asset(logo, fit: BoxFit.contain),
                  )
                : Icon(
                    Symbols.storefront,
                    size: 22,
                    color: partner.foreground,
                  ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  partner.label(isAr),
                  style: AppTypography.bodyLg.copyWith(color: palette.ink),
                ),
                Text(
                  connected ? connectedLabel : notConnectedLabel,
                  style: AppTypography.labelSm.copyWith(
                    color: connected ? palette.success : palette.inkSecondary,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onToggle,
            child: Text(connected ? disconnectLabel : connectLabel),
          ),
        ],
      ),
    );
  }
}
