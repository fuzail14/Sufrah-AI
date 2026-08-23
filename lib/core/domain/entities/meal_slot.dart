/// The three planned meals per day.
enum MealSlot { breakfast, lunch, dinner }

extension MealSlotX on MealSlot {
  String labelEn() {
    switch (this) {
      case MealSlot.breakfast:
        return 'Breakfast';
      case MealSlot.lunch:
        return 'Lunch';
      case MealSlot.dinner:
        return 'Dinner';
    }
  }

  String labelAr() {
    switch (this) {
      case MealSlot.breakfast:
        return 'الفطور';
      case MealSlot.lunch:
        return 'الغداء';
      case MealSlot.dinner:
        return 'العشاء';
    }
  }

  String label(bool isAr) => isAr ? labelAr() : labelEn();

  String get emoji {
    switch (this) {
      case MealSlot.breakfast:
        return '🌅';
      case MealSlot.lunch:
        return '☀️';
      case MealSlot.dinner:
        return '🌙';
    }
  }
}
