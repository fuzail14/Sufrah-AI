import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'locale_controller.dart';

/// Lightweight, dependency-free localization layer.
///
/// In production this would be replaced by ARB files + `flutter gen-l10n`,
/// but for the presentation/UI proof a typed key lookup keeps the demo
/// fully bilingual (EN/AR) without extra tooling.
class AppStrings {
  AppStrings(this.locale);

  final Locale locale;

  bool get isAr => locale.languageCode == 'ar';

  String _t(String en, String ar) => isAr ? ar : en;

  // App
  String get appName => _t('Sufrah', 'سُفرة');
  String get appTagline =>
      _t('What shall we cook today?', 'ماذا نطبخ اليوم؟');

  // Nav
  String get navPlanner => _t('Planner', 'المخطط');
  String get navDiscover => _t('Discover', 'اكتشف');
  String get navBasket => _t('Basket', 'السلة');
  String get navProfile => _t('Profile', 'حسابي');

  // Onboarding
  String get onbTitle =>
      _t('Let’s personalize your plate', 'لنُخصّص وجباتك');
  String get onbSubtitle => _t(
        'Pick the profile that fits you best. Every recipe adapts instantly.',
        'اختر الملف الأنسب لك. تتكيّف كل الوصفات فورًا.',
      );
  String get profileGym => _t('Gym & Athlete', 'رياضي ولياقة');
  String get profileGymDesc =>
      _t('High-protein, macro-tuned meals', 'وجبات عالية البروتين ومضبوطة');
  String get profilePatient => _t('Medical Diet', 'حِمية طبية');
  String get profilePatientDesc =>
      _t('Meals that respect your condition', 'وجبات تراعي حالتك الصحية');
  String get profileNormal => _t('Everyday', 'يومي');
  String get profileNormalDesc =>
      _t('Balanced traditional Saudi food', 'أكل سعودي متوازن وتقليدي');
  String get selectConditions =>
      _t('Select your conditions', 'اختر حالتك الصحية');
  String get continueCta => _t('Continue', 'متابعة');

  String stepOf(int step, int total) =>
      _t('Step $step of $total', 'الخطوة $step من $total');
  String get conditionsTitle => _t(
        'Which conditions should we plan around?',
        'ما الحالات التي يجب أن نراعيها؟',
      );
  String get conditionsSubtitle => _t(
        'We\'ll filter every meal to be safe for you.',
        'سنصفّي كل وجبة لتكون آمنة لك.',
      );
  String get medicalDisclaimer => _t(
        'Sufrah is not a medical service. Confirm with your doctor.',
        'سُفرة ليست خدمة طبية. راجع طبيبك للتأكد.',
      );
  String get buildMyWeek => _t('Build my week', 'جهّز أسبوعي');
  String get back => _t('Back', 'رجوع');
  String get languageToggle => _t('العربية', 'English');

  // Planner
  String get weeklyPlan => _t('Your Week', 'أسبوعك');
  String get today => _t('Today', 'اليوم');
  String get breakfast => _t('Breakfast', 'الفطور');
  String get lunch => _t('Lunch', 'الغداء');
  String get dinner => _t('Dinner', 'العشاء');
  String get regenerateDay => _t('Regenerate day', 'إعادة توليد اليوم');
  String get swap => _t('Swap', 'استبدال');
  String get details => _t('Details', 'التفاصيل');
  String get acceptPlan => _t('Accept this plan', 'اعتماد الخطة');
  String get planAccepted => _t('Plan accepted', 'تم اعتماد الخطة');
  String get todaysTargets => _t('Today\'s targets', 'أهداف اليوم');
  String get protein => _t('Protein', 'بروتين');
  String get carbs => _t('Carbs', 'كربوهيدرات');
  String get fat => _t('Fat', 'دهون');
  String get kcal => _t('kcal', 'سعرة');
  String get proteinShort => _t('g Pro', 'جم بروتين');

  /// Time-of-day greeting; boundaries follow the local clock.
  String greeting(int hour, String name) {
    if (hour < 12) return _t('Good morning, $name', 'صباح الخير، $name');
    if (hour < 18) return _t('Good afternoon, $name', 'طاب يومك، $name');
    return _t('Good evening, $name', 'مساء الخير، $name');
  }

  // Discover
  String get searchHint => _t(
        'Search dishes or ingredients',
        'ابحث عن طبق أو مكوّن',
      );
  String recipesMatched(int count) => _t(
        '$count recipes matched to your profile',
        '$count وصفة تناسب ملفك',
      );
  String get noRecipesTitle => _t('No dishes found', 'لا توجد أطباق');
  String get noRecipesSubtitle => _t(
        'Try another filter or search term.',
        'جرّب تصنيفًا أو كلمة بحث أخرى.',
      );

  // Recipe
  String get nutritionFacts => _t('Nutrition Facts', 'القيمة الغذائية');
  String get ingredients => _t('Ingredients', 'المكونات');
  String get steps => _t('Steps', 'طريقة التحضير');
  String get prepTime => _t('Prep', 'التحضير');
  String get cookTime => _t('Cook', 'الطهي');
  String get servings => _t('Servings', 'الحصص');
  String get haveItAtHome => _t('Have it at home', 'متوفر لدي');
  String get addRemainingToCart =>
      _t('Add remaining to basket', 'أضف الباقي للسلة');
  String get min => _t('min', 'دقيقة');
  String get perServing => _t('per serving', 'لكل حصة');
  String prepMin(int m) => _t('Prep $m min', 'تحضير $m د');
  String cookMin(int m) => _t('Cook $m min', 'طهي $m د');
  String serves(int n) => _t('Serves $n', '$n حصص');
  String itemCount(int n) => _t('$n items', '$n مكوّن');
  String addMissingItems(int n) => _t(
        'Add $n missing items to basket',
        'أضف $n مكونات ناقصة للسلة',
      );
  String get allItemsStocked =>
      _t('You have everything', 'لديك كل المكونات');

  // Basket / checkout
  String get smartBasket => _t('Smart Basket', 'السلة الذكية');
  String get missingIngredients =>
      _t('Missing ingredients', 'مكونات ناقصة');
  String get itemsFromWeek =>
      _t('Aggregated from your week', 'مجمّعة من خطة أسبوعك');
  String get exportToNoon => _t('Export to noon Grocery', 'التصدير إلى نون');
  String get orderHungerStation =>
      _t('Order via HungerStation', 'اطلب عبر هنقرستيشن');
  String get processingIngredients =>
      _t('Processing ingredients…', 'جارٍ تجهيز المكونات…');
  String get cartExported => _t('Basket exported', 'تم تصدير السلة');
  String get emptyBasket =>
      _t('Your basket is empty', 'سلتك فارغة');
  String get emptyBasketSubtitle => _t(
        'Add your week\'s missing ingredients in one tap',
        'أضف مكونات أسبوعك الناقصة بضغطة واحدة',
      );
  String get addWeeksIngredients =>
      _t('Add this week\'s ingredients', 'أضف مكونات الأسبوع');
  String get clear => _t('Clear', 'إفراغ');
  String get readyToExport => _t('Ready to export', 'جاهز للتصدير');
  String basketSummary(int n) => _t(
        '$n items · aggregated from your week',
        '$n عنصر · مجمّعة من خطة أسبوعك',
      );
  String get done => _t('Done', 'تم');
  String exportedTo(String partner) => _t(
        'Your basket was handed off to $partner',
        'تم إرسال سلتك إلى $partner',
      );
  String handedOff(int n, String partner) => _t(
        'Your $n items were handed off to $partner',
        'تم تسليم $n عنصر إلى $partner',
      );
  String estDelivery(int minutes) =>
      _t('Est. delivery: $minutes min', 'التوصيل المتوقع: $minutes د');
  String openPartner(String partner) => _t('Open $partner', 'افتح $partner');

  // Profile
  String get activeProfile => _t('Active profile', 'الملف النشط');
  String get plansAccepted => _t('Plans accepted', 'خطط معتمدة');
  String get mealsCooked => _t('Meals cooked', 'وجبات طُهيت');
  String get avgDailyKcal => _t('Avg. daily kcal', 'متوسط السعرات');
  String get language => _t('Language', 'اللغة');
  String get english => _t('English', 'الإنجليزية');
  String get arabic => _t('Arabic', 'العربية');
  String get editHealthProfile =>
      _t('Edit health profile', 'تعديل الملف الصحي');
  String get dailyCalorieTarget =>
      _t('Daily calorie target', 'السعرات اليومية');
  String get appearance => _t('Appearance', 'المظهر');
  String get lightMode => _t('Light', 'فاتح');
  String get darkMode => _t('Dark', 'داكن');
  String get notifications => _t('Notifications', 'الإشعارات');
  String get connectedStores => _t('Connected stores', 'المتاجر المرتبطة');
  String get helpSupport => _t('Help & support', 'المساعدة والدعم');
  String get comingSoon => _t('Coming soon', 'قريبًا');
}

/// Rebuilds whenever the locale flips.
final stringsProvider = Provider<AppStrings>(
  (ref) => AppStrings(ref.watch(localeControllerProvider)),
);
