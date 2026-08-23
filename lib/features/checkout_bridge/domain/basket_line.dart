import '../../../core/domain/entities/ingredient.dart';

/// One aggregated line in the smart grocery basket. If the same ingredient
/// appears in multiple recipes, quantities are summed into a single line.
class BasketLine {
  const BasketLine({
    required this.ingredient,
    required this.totalQuantity,
    required this.recipeCount,
  });

  final Ingredient ingredient;
  final double totalQuantity;

  /// How many recipes across the week contributed to this line.
  final int recipeCount;

  GroceryAisle get aisle => ingredient.aisle;

  String quantityLabel(bool isAr) {
    final q = totalQuantity == totalQuantity.roundToDouble()
        ? totalQuantity.toInt().toString()
        : totalQuantity.toStringAsFixed(1);
    return '$q ${ingredient.unit(isAr)}'.trim();
  }
}
