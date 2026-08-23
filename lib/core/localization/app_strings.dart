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
        'Diets, conditions and allergies',
        'الحميات والحالات والحساسية',
      );
  String get conditionsSubtitle => _t(
        'We\'ll filter every meal to match what you picked. Skip any you don\'t need.',
        'سنصفّي كل وجبة حسب اختيارك. يمكنك تخطي ما لا تحتاجه.',
      );
  String get sectionMedical => _t('Medical conditions', 'الحالات الطبية');
  String get sectionDiets => _t('Diets', 'الحميات');
  String get sectionAllergies =>
      _t('Allergies common in KSA', 'حساسيات شائعة في السعودية');
  String get sectionCustomAllergy =>
      _t('Other allergies — customize', 'حساسيات أخرى — خصّصها');
  String get customAllergyHint => _t(
        'e.g. almond, shrimp, لوز',
        'مثال: لوز، ربيان، almond',
      );
  String get addAllergy => _t('Add', 'إضافة');
  String get skipForNow => _t('Skip for now', 'تخطَّ الآن');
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
  String get regenerateDay => _t('Regenerate day', 'أعد اليوم');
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
  String get cookFromClip => _t('Cook from a clip', 'طبخ من مقطع');
  String get cookFromClipCard => _t(
        'Saw it on a reel?',
        'شفتها في ريل؟',
      );
  String get cookFromClipCardBody => _t(
        'Paste the link. Add the dish name. We match a recipe you can cook.',
        'الصق الرابط. اكتب اسم الطبق. نطابق وصفة تقدر تطبخها.',
      );
  String get cookFromClipHint => _t(
        'Instagram and TikTok do not let us watch the file. Paste the link plus the dish or caption — we match it to Sufrah\'s kitchen.',
        'إنستغرام وتيك توك لا يسمحان بمشاهدة الملف. الصق الرابط مع اسم الطبق أو الوصف — نطابقه مع مطبخ سُفرة.',
      );
  String get clipLinkLabel => _t('Video link', 'رابط المقطع');
  String get clipLinkHint =>
      _t('instagram.com / tiktok.com / youtube', 'instagram / tiktok / youtube');
  String get pasteLink => _t('Paste', 'لصق');
  String get clipCaptionLabel => _t('Dish or caption', 'الطبق أو الوصف');
  String get clipCaptionHint => _t(
        'e.g. kabsa, شيش طاووق, lentil soup',
        'مثال: كبسة، شيش طاووق، شوربة عدس',
      );
  String get clipAnalyze => _t('Match a recipe', 'طابق وصفة');
  String get clipMatching => _t('Matching the kitchen…', 'نطابق المطبخ…');
  String get clipHonestNote => _t(
        'No video is downloaded. Matching uses the words you paste.',
        'لا يُحمَّل المقطع. المطابقة من الكلمات التي تلصقها.',
      );
  String get clipMatches => _t('Closest in our kitchen', 'الأقرب في مطبخنا');
  String get clipNoMatch => _t('No close dish yet', 'لا طبق قريب بعد');
  String get clipNoMatchBody => _t(
        'Add the dish name (kabsa, mandi, foul…) or pick something from Discover.',
        'أضف اسم الطبق (كبسة، مندي، فول…) أو اختر من اكتشف.',
      );
  String clipPlatform(String name) => _t('Link looks like $name', 'الرابط يبدو $name');
  String get platformInstagram => _t('Instagram', 'إنستغرام');
  String get platformTiktok => _t('TikTok', 'تيك توك');
  String get platformYoutube => _t('YouTube', 'يوتيوب');
  String get platformOther => _t('the web', 'الويب');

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
  String get share => _t('Share', 'مشاركة');
  String get linkCopied => _t('Recipe link copied', 'تم نسخ رابط الوصفة');
  String get time => _t('Time', 'الوقت');
  String minutesLabel(int m) => _t('$m min', '$m دقيقة');
  String people(int n) => _t('$n people', '$n أشخاص');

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
  String get couldNotOpenPartner => _t(
        'Could not open the store. Try again, or finish in their app.',
        'تعذر فتح المتجر. أعد المحاولة، أو أكمل في تطبيقهم.',
      );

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

  // Weekly rewards
  String get weeklyTop3 => _t('This week\'s top 3', 'أفضل 3 هذا الأسبوع');
  String get weeklyTop3Hint => _t(
        'Accept daily plans to climb. Top 3 in each profile are shown to every Sufrah user.',
        'اعتمد الخطط اليومية لتصعد. أفضل 3 في كل ملف يظهرون لكل مستخدمي سُفرة.',
      );
  String yourRank(int n) => _t('Your rank · #$n', 'ترتيبك · #$n');
  String get onThePodium => _t('You\'re on the podium', 'أنت على المنصة');
  String daysToPodium(int n) => n == 1
      ? _t('Accept 1 more day to reach the top 3', 'اعتمد يومًا إضافيًا لتصل إلى أفضل 3')
      : _t(
          'Accept $n more days to reach the top 3',
          'اعتمد $n أيام إضافية لتصل إلى أفضل 3',
        );
  String get shareRank => _t('Share my rank', 'شارك ترتيبي');
  String get shareCopied =>
      _t('Copied — paste it in Instagram or WhatsApp', 'تم النسخ — الصقه في إنستغرام أو واتساب');
  String daysAccepted(int n) =>
      _t('$n days accepted', '$n أيام معتمدة');
  String get youLabel => _t('You', 'أنت');
  String get thisWeek => _t('This week', 'هذا الأسبوع');
  String get weekRewardTitle => _t('This week\'s reward', 'مكافأة الأسبوع');
  String get weekRewardBody => _t(
        'Stay on the podium and every Sufrah user sees your name. Share it on Instagram or anywhere you cook.',
        'ابقَ على المنصة فيرى اسمك كل مستخدمي سُفرة. شاركها على إنستغرام أو حيث تطبخ.',
      );
  String get rivalsPreview => _t(
        'Names besides yours are a preview until accounts go live.',
        'الأسماء الأخرى معاينة إلى أن تُفتح الحسابات.',
      );
  String sharePodiumText(int rank, String category, int days) => _t(
        'I\'m #$rank on Sufrah this week in $category — $days days accepted. Beat me? #Sufrah',
        'أنا رقم $rank في سُفرة هذا الأسبوع ضمن $category — $days أيام معتمدة. تتفوق علي؟ #سفرة',
      );
  String shareClimbText(int rank, String category, int days) => _t(
        'Climbing Sufrah this week in $category — rank #$rank, $days days accepted. #Sufrah',
        'أصعد في سُفرة هذا الأسبوع ضمن $category — الترتيب #$rank و$days أيام معتمدة. #سفرة',
      );
  String get victoryHeadline =>
      _t('You showed up for your plate.', 'وفيت لطبقك.');
  String get almostYours => _t('Almost yours', 'قاربت');
  String get cardLocked =>
      _t('Unlocks on the podium', 'تُفتح على المنصة');
  String get shareThisCard => _t('Share this card', 'شارك البطاقة');
  String get openYourCard => _t('Open your card', 'افتح بطاقتك');
  String get peekYourCard => _t('See your card', 'شاهد بطاقتك');

  // Subscription stub
  String get sufrahPlus => _t('Sufrah Plus', 'سُفرة بلس');
  String get plusTagline => _t(
        'Extra rewards, family seats, and first pick of the week.',
        'مكافآت إضافية، مقاعد للعائلة، وأولوية اختيار الأسبوع.',
      );
  String get plusMonthly => _t('Monthly', 'شهري');
  String get plusYearly => _t('Yearly', 'سنوي');
  String get plusFamily => _t('Family', 'عائلي');
  String get plusPriceMonth => _t('29 SAR / month', '29 ر.س / شهر');
  String get plusPriceYear => _t('199 SAR / year', '199 ر.س / سنة');
  String get plusPriceFamily => _t('349 SAR / year', '349 ر.س / سنة');
  String get plusYearlySave => _t('2 months free', 'شهران مجانًا');
  String get plusBestValue => _t('Best value', 'الأفضل');
  String get plusContinue => _t('Continue with yearly', 'متابعة بالسنوي');
  String get plusNotWired => _t(
        'Payments aren\'t wired yet — this is the shelf.',
        'الدفع غير موصول بعد — هذه الواجهة فقط.',
      );
  String get plusSeats => _t('Up to 5 profiles', 'حتى 5 ملفات');


  // Calorie editor
  String get calorieTargetHint => _t(
        'Protein, carbs and fat stay at 30 / 45 / 25 of energy.',
        'البروتين والكربوهيدرات والدهون تبقى 30 / 45 / 25 من الطاقة.',
      );
  String profileDefaultKcal(int kcal) => _t(
        'Profile default · $kcal kcal',
        'افتراضي الملف · $kcal سعرة',
      );
  String get resetToDefault => _t('Reset to default', 'إعادة للافتراضي');
  String get saveTarget => _t('Save target', 'حفظ الهدف');
  String get decreaseCalories => _t('Decrease', 'إنقاص');
  String get increaseCalories => _t('Increase', 'زيادة');
  String get gramsShort => _t('g', 'جم');

  // Notifications
  String get remindersOn => _t('On', 'تشغيل');
  String get remindersOff => _t('Off', 'إيقاف');
  String get mealReminders => _t('Meal reminders', 'تذكير الوجبات');
  String get planReminder => _t('Plan reminder', 'تذكير الخطة');
  String get planReminderSubtitle => _t(
        'When today\'s plan is still waiting to be accepted',
        'عندما تكون خطة اليوم بانتظار الاعتماد',
      );
  String get notificationsDisclaimer => _t(
        'These stay inside Sufrah. The app does not send system alerts yet.',
        'هذه التنبيهات داخل سُفرة فقط. التطبيق لا يرسل إشعارات النظام بعد.',
      );
  String get caughtUp => _t('You\'re all caught up', 'لا تنبيهات جديدة');
  String get remindersOffTitle => _t('Reminders are off', 'التذكيرات متوقفة');
  String get remindersOffBody => _t(
        'Turn them on from Notifications to see meal and plan pings here.',
        'فعّلها من الإشعارات لتظهر تنبيهات الوجبات والخطة هنا.',
      );
  String get manageReminders => _t('Manage reminders', 'إدارة التذكيرات');
  String get noticePlanReadyTitle =>
      _t('Today\'s plan is ready', 'خطة اليوم جاهزة');
  String get noticePlanReadyBody => _t(
        'Accept it so the basket can pick up the ingredients.',
        'اعتمدها حتى تجمع السلة المكونات.',
      );
  String noticeMealTitle(String slot) =>
      _t('Time for $slot', 'حان وقت $slot');
  String get noticeBasketTitle => _t('Basket is waiting', 'السلة بانتظارك');
  String noticeBasketBody(int n) => _t(
        '$n items ready to export',
        '$n عنصر جاهز للتصدير',
      );

  // Connected stores
  String get connected => _t('Connected', 'مرتبط');
  String get notConnected => _t('Not connected', 'غير مرتبط');
  String get connect => _t('Connect', 'ربط');
  String get disconnect => _t('Disconnect', 'إلغاء الربط');
  String get noStores => _t('None', 'لا شيء');
  String storeCount(int n) {
    if (n == 0) return noStores;
    if (n == 1) return _t('1 store', 'متجر واحد');
    return _t('$n stores', '$n متاجر');
  }

  String get storesHint => _t(
        'Choose where the basket can hand off. Disconnecting hides that partner from export.',
        'اختر أين تُسلَّم السلة. إلغاء الربط يخفي الشريك من التصدير.',
      );
  String get noStoreConnected => _t('No store connected', 'لا متجر مرتبط');
  String get connectStoreHint => _t(
        'Connect noon or HungerStation from Profile to export your basket.',
        'اربط نون أو هنقرستيشن من حسابي لتصدير سلتك.',
      );

  // Help
  String get howSufrahWorks => _t('How Sufrah works', 'كيف تعمل سُفرة');
  String get helpStep1Title => _t('Pick a profile', 'اختر ملفًا');
  String get helpStep1Body => _t(
        'Everyday, gym or patient sets the default calorie target and which dishes you see.',
        'يومي أو رياضي أو مريض يحدد السعرات الافتراضية والأطباق التي تظهر.',
      );
  String get helpStep2Title => _t('Build the week', 'جهّز الأسبوع');
  String get helpStep2Body => _t(
        'Swap meals, accept a day, then add missing ingredients to the basket.',
        'بدّل الوجبات، اعتمد يومًا، ثم أضف المكونات الناقصة إلى السلة.',
      );
  String get helpStep3Title => _t('Export the basket', 'صدّر السلة');
  String get helpStep3Body => _t(
        'Hand the list to noon Grocery or HungerStation — Sufrah does not place the order.',
        'سلّم القائمة لنون داري أو هنقرستيشن — سُفرة لا تتمم الطلب.',
      );
  String get faqTitle => _t('Common questions', 'أسئلة شائعة');
  String get faqDietTitle =>
      _t('How do diets and allergies work?', 'كيف تعمل الحميات والحساسية؟');
  String get faqDietBody => _t(
        'Ticks on the health screen hide dishes that do not fit. Custom allergens match against ingredient names.',
        'التحديدات في الشاشة الصحية تخفي الأطباق غير المناسبة. مسببات الحساسية المخصصة تُطابق أسماء المكونات.',
      );
  String get faqCaloriesTitle =>
      _t('Who sets the calorie target?', 'من يحدد السعرات؟');
  String get faqCaloriesBody => _t(
        'Each profile has a default. Override it any time — macros follow the same 30 / 45 / 25 split.',
        'لكل ملف افتراضي. غيّره متى شئت — الماكروز تبقى على تقسيم 30 / 45 / 25.',
      );
  String get faqExportTitle =>
      _t('Does export order for me?', 'هل التصدير يطلب عني؟');
  String get faqExportBody => _t(
        'No. Export copies the list to the partner. You finish checkout in their app.',
        'لا. التصدير ينسخ القائمة إلى الشريك. تُكمل الدفع في تطبيقهم.',
      );
  String get helpDisclaimerTitle => _t('A note on health', 'ملاحظة صحية');
  String get helpDemoNote => _t(
        'Sufrah is a local demo — nothing leaves this phone.',
        'سُفرة عرض محلي — لا يغادر شيء هذا الهاتف.',
      );
}

/// Rebuilds whenever the locale flips.
final stringsProvider = Provider<AppStrings>(
  (ref) => AppStrings(ref.watch(localeControllerProvider)),
);
