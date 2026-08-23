import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Grocery aisle grouping — lets the Smart Basket group items the way a
/// noon Grocery / HungerStation cart would.
enum GroceryAisle { produce, meatPoultry, dairy, pantry, spices, bakery, frozen }

extension GroceryAisleX on GroceryAisle {
  String label(bool isAr) {
    switch (this) {
      case GroceryAisle.produce:
        return isAr ? 'خضار وفواكه' : 'Produce';
      case GroceryAisle.meatPoultry:
        return isAr ? 'لحوم ودواجن' : 'Meat & Poultry';
      case GroceryAisle.dairy:
        return isAr ? 'ألبان' : 'Dairy';
      case GroceryAisle.pantry:
        return isAr ? 'مؤن' : 'Pantry';
      case GroceryAisle.spices:
        return isAr ? 'بهارات' : 'Spices';
      case GroceryAisle.bakery:
        return isAr ? 'مخبوزات' : 'Bakery';
      case GroceryAisle.frozen:
        return isAr ? 'مجمدات' : 'Frozen';
    }
  }

  String get emoji {
    switch (this) {
      case GroceryAisle.produce:
        return '🥬';
      case GroceryAisle.meatPoultry:
        return '🍗';
      case GroceryAisle.dairy:
        return '🧀';
      case GroceryAisle.pantry:
        return '🫙';
      case GroceryAisle.spices:
        return '🌶️';
      case GroceryAisle.bakery:
        return '🥖';
      case GroceryAisle.frozen:
        return '🧊';
    }
  }

  IconData get icon {
    switch (this) {
      case GroceryAisle.produce:
        return Symbols.eco;
      case GroceryAisle.meatPoultry:
        return Symbols.set_meal;
      case GroceryAisle.dairy:
        return Symbols.egg;
      case GroceryAisle.pantry:
        return Symbols.kitchen;
      case GroceryAisle.spices:
        return Symbols.local_dining;
      case GroceryAisle.bakery:
        return Symbols.bakery_dining;
      case GroceryAisle.frozen:
        return Symbols.ac_unit;
    }
  }
}

class Ingredient {
  const Ingredient({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.quantity,
    required this.unitEn,
    required this.unitAr,
    required this.aisle,
    this.commonlyStocked = false,
    this.noteEn,
    this.noteAr,
  });

  final String id;
  final String nameEn;
  final String nameAr;
  final double quantity;
  final String unitEn;
  final String unitAr;
  final GroceryAisle aisle;

  /// Pantry staples default to "already at home" so the checklist starts
  /// realistic (most homes have salt, oil, rice).
  final bool commonlyStocked;

  /// Buying guidance shown under the name in the Smart Basket — the cut,
  /// variety or form to look for at the shop. Absent for obvious items.
  final String? noteEn;
  final String? noteAr;

  String name(bool isAr) => isAr ? nameAr : nameEn;
  String unit(bool isAr) => isAr ? unitAr : unitEn;
  String? note(bool isAr) => isAr ? noteAr : noteEn;

  String quantityLabel(bool isAr) {
    final q = quantity == quantity.roundToDouble()
        ? quantity.toInt().toString()
        : quantity.toString();
    return '$q ${unit(isAr)}'.trim();
  }
}
