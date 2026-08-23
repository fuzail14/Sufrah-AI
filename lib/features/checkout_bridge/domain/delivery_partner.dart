import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/theme/app_images.dart';

/// The two Saudi delivery destinations the basket can export to.
enum DeliveryPartner { noon, hungerStation }

extension DeliveryPartnerX on DeliveryPartner {
  String label(bool isAr) {
    switch (this) {
      case DeliveryPartner.noon:
        return isAr ? 'نون داري' : 'noon Grocery';
      case DeliveryPartner.hungerStation:
        return isAr ? 'هنقرستيشن' : 'HungerStation';
    }
  }

  /// Grocery ingredients vs. ready-made meal — the two are framed differently.
  String action(bool isAr) {
    switch (this) {
      case DeliveryPartner.noon:
        return isAr ? 'تصدير المكونات' : 'Export ingredients';
      case DeliveryPartner.hungerStation:
        return isAr ? 'اطلب وجبة جاهزة' : 'Order ready-meal';
    }
  }

  /// Each partner keeps its own brand colour — these are the one place in the
  /// app that deliberately sits outside the Sufrah palette.
  Color get background {
    switch (this) {
      case DeliveryPartner.noon:
        return const Color(0xFFFCE000);
      case DeliveryPartner.hungerStation:
        return const Color(0xFFE50000);
    }
  }

  Color get foreground {
    switch (this) {
      case DeliveryPartner.noon:
        return const Color(0xFF1A1A1A);
      case DeliveryPartner.hungerStation:
        return Colors.white;
    }
  }

  IconData get icon => Symbols.open_in_new;

  /// Demo hand-off window shown on the success modal.
  int get deliveryMinutes {
    switch (this) {
      case DeliveryPartner.noon:
        return 45;
      case DeliveryPartner.hungerStation:
        return 30;
    }
  }

  String? get logoAsset {
    switch (this) {
      case DeliveryPartner.noon:
        return AppImages.noonLogo;
      case DeliveryPartner.hungerStation:
        return null;
    }
  }

  /// Public Saudi storefront. Sufrah does not place the order — this is the
  /// hand-off so the shopper can finish checkout in the partner's app or site.
  Uri storeUrl({required bool isAr}) {
    switch (this) {
      case DeliveryPartner.noon:
        return Uri.parse(
          isAr
              ? 'https://www.noon.com/saudi-ar/grocery/'
              : 'https://www.noon.com/saudi-en/grocery/',
        );
      case DeliveryPartner.hungerStation:
        return Uri.parse(
          isAr
              ? 'https://hungerstation.com/sa-ar'
              : 'https://hungerstation.com/sa-en',
        );
    }
  }
}
