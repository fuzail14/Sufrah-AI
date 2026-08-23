/// One instruction in the step-by-step cooking guide. [timerMinutes] powers
/// the inline countdown chip on the recipe screen.
class CookingStep {
  const CookingStep({
    required this.order,
    required this.instructionEn,
    required this.instructionAr,
    this.timerMinutes,
  });

  final int order;
  final String instructionEn;
  final String instructionAr;
  final int? timerMinutes;

  String instruction(bool isAr) => isAr ? instructionAr : instructionEn;
  bool get hasTimer => timerMinutes != null && timerMinutes! > 0;
}
