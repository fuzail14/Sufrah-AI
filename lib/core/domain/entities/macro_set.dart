/// Nutritional macro payload for a single serving.
class MacroSet {
  const MacroSet({
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatsG,
  });

  final int calories;
  final double proteinG;
  final double carbsG;
  final double fatsG;

  /// Energy contribution used to draw the macro ring (4/4/9 kcal per gram).
  double get proteinKcal => proteinG * 4;
  double get carbsKcal => carbsG * 4;
  double get fatsKcal => fatsG * 9;
  double get totalMacroKcal => proteinKcal + carbsKcal + fatsKcal;

  double get proteinShare =>
      totalMacroKcal == 0 ? 0 : proteinKcal / totalMacroKcal;
  double get carbsShare => totalMacroKcal == 0 ? 0 : carbsKcal / totalMacroKcal;
  double get fatsShare => totalMacroKcal == 0 ? 0 : fatsKcal / totalMacroKcal;

  MacroSet operator +(MacroSet other) => MacroSet(
        calories: calories + other.calories,
        proteinG: proteinG + other.proteinG,
        carbsG: carbsG + other.carbsG,
        fatsG: fatsG + other.fatsG,
      );

  static const MacroSet zero =
      MacroSet(calories: 0, proteinG: 0, carbsG: 0, fatsG: 0);
}
