import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Diet attributes attached to a recipe. Drives both the visual badges and
/// the profile-based filtering engine.
enum DietTag {
  highProtein,
  glutenFree,
  lowSodium,
  lowGi,
  balanced,
  traditional,
  lowCarb,
  highFiber,
  keto,
  sugarFree,
}

extension DietTagX on DietTag {
  String labelEn() {
    switch (this) {
      case DietTag.highProtein:
        return 'High Protein';
      case DietTag.glutenFree:
        return 'Gluten-Free';
      case DietTag.lowSodium:
        return 'Low Sodium';
      case DietTag.lowGi:
        return 'Low GI';
      case DietTag.balanced:
        return 'Balanced';
      case DietTag.traditional:
        return 'Traditional';
      case DietTag.lowCarb:
        return 'Low Carb';
      case DietTag.highFiber:
        return 'High Fiber';
      case DietTag.keto:
        return 'Keto';
      case DietTag.sugarFree:
        return 'Sugar-free';
    }
  }

  String labelAr() {
    switch (this) {
      case DietTag.highProtein:
        return 'عالي البروتين';
      case DietTag.glutenFree:
        return 'خالٍ من الغلوتين';
      case DietTag.lowSodium:
        return 'قليل الصوديوم';
      case DietTag.lowGi:
        return 'مؤشر سكري منخفض';
      case DietTag.balanced:
        return 'متوازن';
      case DietTag.traditional:
        return 'تقليدي';
      case DietTag.lowCarb:
        return 'قليل الكربوهيدرات';
      case DietTag.highFiber:
        return 'غني بالألياف';
      case DietTag.keto:
        return 'كيتو';
      case DietTag.sugarFree:
        return 'خالية من السكر';
    }
  }

  String label(bool isAr) => isAr ? labelAr() : labelEn();

  String get emoji {
    switch (this) {
      case DietTag.highProtein:
        return '💪';
      case DietTag.glutenFree:
        return '🚫🌾';
      case DietTag.lowSodium:
        return '🧂';
      case DietTag.lowGi:
        return '🩸';
      case DietTag.balanced:
        return '⚖️';
      case DietTag.traditional:
        return '🍽️';
      case DietTag.lowCarb:
        return '🥑';
      case DietTag.highFiber:
        return '🌾';
      case DietTag.keto:
        return '🥑';
      case DietTag.sugarFree:
        return '🚫🍬';
    }
  }

  Color get color {
    switch (this) {
      case DietTag.highProtein:
        return AppColors.protein;
      case DietTag.glutenFree:
        return AppColors.accent;
      case DietTag.lowSodium:
        return AppColors.fats;
      case DietTag.lowGi:
        return AppColors.danger;
      case DietTag.balanced:
        return AppColors.primary;
      case DietTag.traditional:
        return AppColors.primaryDark;
      case DietTag.lowCarb:
        return AppColors.success;
      case DietTag.highFiber:
        return AppColors.carbs;
      case DietTag.keto:
        return AppColors.success;
      case DietTag.sugarFree:
        return AppColors.accent;
    }
  }
}
