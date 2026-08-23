import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/delivery_partner.dart';

enum ExportPhase { idle, processing, success }

/// Immutable state for the checkout export flow. Tracks which partner is
/// mid-export so the UI can show a per-button spinner then a success state.
@immutable
class ExportState {
  const ExportState({this.phase = ExportPhase.idle, this.partner});

  final ExportPhase phase;
  final DeliveryPartner? partner;

  bool get isProcessing => phase == ExportPhase.processing;
  bool get isSuccess => phase == ExportPhase.success;

  ExportState copyWith({ExportPhase? phase, DeliveryPartner? partner}) =>
      ExportState(
        phase: phase ?? this.phase,
        partner: partner ?? this.partner,
      );
}

/// Simulates the "Processing ingredients → Cart exported" transition without
/// any real backend. Uses an AsyncNotifier-style flow via a plain Notifier +
/// Future to keep the demo self-contained.
class ExportController extends Notifier<ExportState> {
  @override
  ExportState build() => const ExportState();

  Future<void> export(DeliveryPartner partner) async {
    if (state.isProcessing) return;
    state = ExportState(phase: ExportPhase.processing, partner: partner);
    // Simulated aggregation + hand-off latency.
    await Future<void>.delayed(const Duration(milliseconds: 1800));
    state = ExportState(phase: ExportPhase.success, partner: partner);
  }

  void reset() => state = const ExportState();
}

final exportControllerProvider =
    NotifierProvider<ExportController, ExportState>(ExportController.new);
