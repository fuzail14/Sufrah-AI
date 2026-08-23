import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../checkout_bridge/domain/delivery_partner.dart';

/// Which delivery partners the basket is allowed to hand off to.
///
/// Both start connected so export works out of the box; the shopper can
/// drop a partner from Profile without a real OAuth dance.
class ConnectedStoresController extends Notifier<Set<DeliveryPartner>> {
  @override
  Set<DeliveryPartner> build() => {...DeliveryPartner.values};

  void toggle(DeliveryPartner partner) {
    final next = {...state};
    if (!next.remove(partner)) next.add(partner);
    state = next;
  }

  bool isConnected(DeliveryPartner partner) => state.contains(partner);
}

final connectedStoresControllerProvider =
    NotifierProvider<ConnectedStoresController, Set<DeliveryPartner>>(
  ConnectedStoresController.new,
);
