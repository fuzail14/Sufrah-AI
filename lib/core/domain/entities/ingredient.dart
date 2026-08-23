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

/// Known allergens we filter on. Peanut and sesame/tahini are the two
/// most commonly reported in the KSA kitchens this app plans for.
enum Allergen { peanut, sesame, addedSugar }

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
    this.allergens = const {},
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

  final Set<Allergen> allergens;

  String name(bool isAr) => isAr ? nameAr : nameEn;
  String unit(bool isAr) => isAr ? unitAr : unitEn;
  String? note(bool isAr) => isAr ? noteAr : noteEn;

  /// True when the shopper's custom allergy text hits this line's name.
  bool matchesCustom(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return false;
    return nameEn.toLowerCase().contains(q) || nameAr.contains(query.trim());
  }

  bool get isSugary {
    if (allergens.contains(Allergen.addedSugar)) return true;
    final n = '${nameEn.toLowerCase()} $nameAr';
    return n.contains('date') ||
        n.contains('تمر') ||
        n.contains('sugar') ||
        n.contains('سكر') ||
        n.contains('honey') ||
        n.contains('عسل') ||
        n.contains('syrup') ||
        n.contains('قطر');
  }

  bool get hasPeanut {
    if (allergens.contains(Allergen.peanut)) return true;
    final n = '${nameEn.toLowerCase()} $nameAr';
    return n.contains('peanut') || n.contains('فول سوداني');
  }

  bool get hasSesame {
    if (allergens.contains(Allergen.sesame)) return true;
    final n = '${nameEn.toLowerCase()} $nameAr';
    return n.contains('tahini') ||
        n.contains('tahina') ||
        n.contains('tahnia') ||
        n.contains('sesame') ||
        n.contains('طحينة') ||
        n.contains('سمسم');
  }

  String quantityLabel(bool isAr) {
    final q = quantity == quantity.roundToDouble()
        ? quantity.toInt().toString()
        : quantity.toString();
    return '$q ${unit(isAr)}'.trim();
  }
}
