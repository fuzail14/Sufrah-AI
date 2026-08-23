import '../../features/onboarding_profile/domain/health_profile.dart';
import '../domain/entities/cooking_step.dart';
import '../domain/entities/diet_tag.dart';
import '../domain/entities/ingredient.dart';
import '../domain/entities/macro_set.dart';
import '../domain/entities/meal_slot.dart';
import '../domain/entities/recipe.dart';

/// Curated Saudi-favorite dishes with health-profile variants.
/// Nutrition values are representative (per serving) for the UI demo.
class MockRecipes {
  const MockRecipes._();

  static final List<Recipe> data = [
    // ---------------------------------------------------------------- BREAKFAST
    const Recipe(
      id: 'foul-power-bowl',
      nameEn: 'Foul & Eggs Power Bowl',
      nameAr: 'فول وبيض بالبروتين',
      descriptionEn:
          'Slow-cooked fava beans topped with soft eggs, olive oil and cumin — a protein-loaded Saudi breakfast staple.',
      descriptionAr:
          'فول مدمّس مع بيض وزيت زيتون وكمون — فطور سعودي أصيل غني بالبروتين.',
      emoji: '🫘',
      accentHex: 0xFF6C5CE7,
      prepMinutes: 5,
      cookMinutes: 10,
      servings: 2,
      macros: MacroSet(calories: 420, proteinG: 28, carbsG: 34, fatsG: 18),
      tags: [DietTag.highProtein, DietTag.highFiber, DietTag.glutenFree],
      slots: {MealSlot.breakfast},
      suitableFor: {ProfileType.gym, ProfileType.normal},
      conditionSafe: {HealthCondition.celiac},
      ingredients: [
        Ingredient(id: 'foul', nameEn: 'Canned fava beans', nameAr: 'فول مدمّس', quantity: 400, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.pantry),
        Ingredient(id: 'egg', nameEn: 'Eggs', nameAr: 'بيض', quantity: 4, unitEn: 'pcs', unitAr: 'حبة', aisle: GroceryAisle.dairy),
        Ingredient(id: 'olive-oil', nameEn: 'Olive oil', nameAr: 'زيت زيتون', quantity: 2, unitEn: 'tbsp', unitAr: 'م.ك', aisle: GroceryAisle.pantry, commonlyStocked: true),
        Ingredient(id: 'lemon', nameEn: 'Lemon', nameAr: 'ليمون', quantity: 1, unitEn: 'pc', unitAr: 'حبة', aisle: GroceryAisle.produce),
        Ingredient(id: 'cumin', nameEn: 'Ground cumin', nameAr: 'كمون', quantity: 1, unitEn: 'tsp', unitAr: 'م.ص', aisle: GroceryAisle.spices, commonlyStocked: true),
        Ingredient(id: 'tomato', nameEn: 'Tomato', nameAr: 'طماطم', quantity: 1, unitEn: 'pc', unitAr: 'حبة', aisle: GroceryAisle.produce, noteEn: 'Roma or cherry', noteAr: 'روما أو كرزية'),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Warm the fava beans in a pot, mashing lightly.', instructionAr: 'سخّن الفول في قدر مع هرسه قليلًا.', timerMinutes: 5),
        CookingStep(order: 2, instructionEn: 'Stir in cumin, diced tomato and a squeeze of lemon.', instructionAr: 'أضف الكمون والطماطم المقطعة وعصير الليمون.'),
        CookingStep(order: 3, instructionEn: 'Fry or soft-boil the eggs to your liking.', instructionAr: 'اقلِ أو اسلق البيض حسب الرغبة.', timerMinutes: 4),
        CookingStep(order: 4, instructionEn: 'Plate the foul, top with eggs and drizzle olive oil.', instructionAr: 'ضع الفول ثم البيض ورشّة زيت زيتون.'),
      ],
      isSignature: true,
    ),
    const Recipe(
      id: 'oats-dates-labneh',
      nameEn: 'Overnight Oats, Dates & Labneh',
      nameAr: 'شوفان بالتمر واللبنة',
      descriptionEn:
          'Low-GI overnight oats sweetened only with Ajwa dates and a spoon of labneh for creaminess.',
      descriptionAr:
          'شوفان منقوع بمؤشر سكري منخفض محلّى بتمر العجوة مع ملعقة لبنة.',
      emoji: '🥣',
      accentHex: 0xFFF4A300,
      prepMinutes: 8,
      cookMinutes: 0,
      servings: 1,
      macros: MacroSet(calories: 340, proteinG: 16, carbsG: 48, fatsG: 9),
      tags: [DietTag.lowGi, DietTag.highFiber, DietTag.balanced],
      slots: {MealSlot.breakfast},
      suitableFor: {ProfileType.gym, ProfileType.patient, ProfileType.normal},
      conditionSafe: {HealthCondition.diabetes, HealthCondition.hypertension, HealthCondition.highCholesterol},
      ingredients: [
        Ingredient(id: 'oats', nameEn: 'Rolled oats', nameAr: 'شوفان', quantity: 50, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.pantry),
        Ingredient(id: 'milk', nameEn: 'Low-fat milk', nameAr: 'حليب قليل الدسم', quantity: 150, unitEn: 'ml', unitAr: 'مل', aisle: GroceryAisle.dairy),
        Ingredient(id: 'ajwa', nameEn: 'Ajwa dates', nameAr: 'تمر عجوة', quantity: 3, unitEn: 'pcs', unitAr: 'حبة', aisle: GroceryAisle.produce, noteEn: 'Soft Madinah ajwa', noteAr: 'عجوة المدينة الطرية'),
        Ingredient(id: 'labneh', nameEn: 'Labneh', nameAr: 'لبنة', quantity: 1, unitEn: 'tbsp', unitAr: 'م.ك', aisle: GroceryAisle.dairy),
        Ingredient(id: 'chia', nameEn: 'Chia seeds', nameAr: 'بذور الشيا', quantity: 1, unitEn: 'tsp', unitAr: 'م.ص', aisle: GroceryAisle.pantry),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Mix oats, milk and chia in a jar.', instructionAr: 'اخلط الشوفان والحليب والشيا في برطمان.'),
        CookingStep(order: 2, instructionEn: 'Chop dates and fold them through.', instructionAr: 'قطّع التمر وأضفه للخليط.'),
        CookingStep(order: 3, instructionEn: 'Refrigerate overnight (min 4 hours).', instructionAr: 'ضعه بالثلاجة طوال الليل (٤ ساعات على الأقل).'),
        CookingStep(order: 4, instructionEn: 'Top with a spoon of labneh before serving.', instructionAr: 'أضف ملعقة لبنة قبل التقديم.'),
      ],
    ),
    const Recipe(
      id: 'quinoa-date-porridge',
      nameEn: 'Gluten-Free Quinoa Date Porridge',
      nameAr: 'كينوا بالتمر خالية من الغلوتين',
      descriptionEn:
          'A celiac-safe warm porridge using quinoa instead of wheat, spiced with cardamom.',
      descriptionAr:
          'عصيدة كينوا دافئة خالية من الغلوتين بنكهة الهيل، آمنة لمرضى السيلياك.',
      emoji: '🌾',
      accentHex: 0xFF2FA36B,
      prepMinutes: 5,
      cookMinutes: 15,
      servings: 2,
      macros: MacroSet(calories: 310, proteinG: 11, carbsG: 52, fatsG: 6),
      tags: [DietTag.glutenFree, DietTag.lowGi, DietTag.highFiber],
      slots: {MealSlot.breakfast},
      suitableFor: {ProfileType.patient, ProfileType.normal},
      conditionSafe: {HealthCondition.celiac, HealthCondition.diabetes},
      ingredients: [
        Ingredient(id: 'quinoa', nameEn: 'Quinoa', nameAr: 'كينوا', quantity: 100, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.pantry),
        Ingredient(id: 'milk2', nameEn: 'Low-fat milk', nameAr: 'حليب قليل الدسم', quantity: 300, unitEn: 'ml', unitAr: 'مل', aisle: GroceryAisle.dairy),
        Ingredient(id: 'dates2', nameEn: 'Dates', nameAr: 'تمر', quantity: 4, unitEn: 'pcs', unitAr: 'حبة', aisle: GroceryAisle.produce),
        Ingredient(id: 'cardamom', nameEn: 'Cardamom', nameAr: 'هيل', quantity: 2, unitEn: 'pods', unitAr: 'حبة', aisle: GroceryAisle.spices, commonlyStocked: true),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Rinse quinoa well to remove bitterness.', instructionAr: 'اغسل الكينوا جيدًا لإزالة المرارة.'),
        CookingStep(order: 2, instructionEn: 'Simmer with milk and crushed cardamom.', instructionAr: 'اطبخها مع الحليب والهيل المطحون.', timerMinutes: 15),
        CookingStep(order: 3, instructionEn: 'Stir in chopped dates until creamy.', instructionAr: 'أضف التمر المقطع حتى تصبح كريمية.'),
      ],
    ),

    // -------------------------------------------------------------------- LUNCH
    const Recipe(
      id: 'healthy-kabsa',
      nameEn: 'Healthy Chicken Kabsa',
      nameAr: 'كبسة دجاج صحية',
      descriptionEn:
          'The national favorite, lightened up: skinless chicken, brown basmati and a fragrant kabsa spice blend.',
      descriptionAr:
          'الطبق الوطني بنسخة صحية: دجاج منزوع الجلد وأرز بسمتي بني وبهارات الكبسة.',
      emoji: '🍛',
      accentHex: 0xFFE8A33D,
      prepMinutes: 15,
      cookMinutes: 45,
      servings: 4,
      macros: MacroSet(calories: 560, proteinG: 38, carbsG: 62, fatsG: 16),
      tags: [DietTag.traditional, DietTag.highProtein, DietTag.balanced],
      slots: {MealSlot.lunch, MealSlot.dinner},
      suitableFor: {ProfileType.normal, ProfileType.gym},
      conditionSafe: {},
      ingredients: [
        Ingredient(id: 'chicken-k', nameEn: 'Skinless chicken', nameAr: 'دجاج منزوع الجلد', quantity: 800, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.meatPoultry),
        Ingredient(id: 'basmati', nameEn: 'Brown basmati rice', nameAr: 'أرز بسمتي بني', quantity: 400, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.pantry),
        Ingredient(id: 'onion', nameEn: 'Onion', nameAr: 'بصل', quantity: 2, unitEn: 'pcs', unitAr: 'حبة', aisle: GroceryAisle.produce),
        Ingredient(id: 'tomato-k', nameEn: 'Tomato', nameAr: 'طماطم', quantity: 3, unitEn: 'pcs', unitAr: 'حبة', aisle: GroceryAisle.produce, noteEn: 'Roma or cherry', noteAr: 'روما أو كرزية'),
        Ingredient(id: 'kabsa-spice', nameEn: 'Kabsa spice mix', nameAr: 'بهارات كبسة', quantity: 2, unitEn: 'tbsp', unitAr: 'م.ك', aisle: GroceryAisle.spices),
        Ingredient(id: 'garlic', nameEn: 'Garlic', nameAr: 'ثوم', quantity: 4, unitEn: 'cloves', unitAr: 'فص', aisle: GroceryAisle.produce, commonlyStocked: true),
        Ingredient(id: 'almonds-k', nameEn: 'Roasted almonds', nameAr: 'لوز محمص', quantity: 30, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.pantry),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Sauté onion and garlic until golden.', instructionAr: 'حمّر البصل والثوم حتى يذهب لونه.', timerMinutes: 6),
        CookingStep(order: 2, instructionEn: 'Add chicken and kabsa spices; sear all sides.', instructionAr: 'أضف الدجاج والبهارات وحمّره من كل الجهات.', timerMinutes: 8),
        CookingStep(order: 3, instructionEn: 'Add tomato and water; simmer chicken through.', instructionAr: 'أضف الطماطم والماء واطبخ الدجاج.', timerMinutes: 25),
        CookingStep(order: 4, instructionEn: 'Cook rice in the broth until fluffy.', instructionAr: 'اطبخ الأرز في المرق حتى ينضج.', timerMinutes: 20),
      ],
      isSignature: true,
    ),
    const Recipe(
      id: 'gym-shish-tawook',
      nameEn: 'Gym Shish Tawook Bowl',
      nameAr: 'شيش طاووق للرياضيين',
      descriptionEn:
          'Yogurt-marinated grilled chicken over freekeh-free cauliflower rice — engineered for a clean protein hit.',
      descriptionAr:
          'دجاج مشوي متبّل بالزبادي على أرز القرنبيط — مصمّم لجرعة بروتين نظيفة.',
      emoji: '🍢',
      accentHex: 0xFF6C5CE7,
      prepMinutes: 20,
      cookMinutes: 15,
      servings: 2,
      macros: MacroSet(calories: 480, proteinG: 52, carbsG: 22, fatsG: 18),
      tags: [DietTag.highProtein, DietTag.lowCarb, DietTag.glutenFree, DietTag.keto],
      slots: {MealSlot.lunch, MealSlot.dinner},
      suitableFor: {ProfileType.gym},
      conditionSafe: {HealthCondition.celiac, HealthCondition.diabetes},
      ingredients: [
        Ingredient(id: 'chicken-breast', nameEn: 'Chicken breast', nameAr: 'صدر دجاج', quantity: 500, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.meatPoultry, noteEn: 'Boneless, skinless', noteAr: 'بدون عظم أو جلد'),
        Ingredient(id: 'yogurt', nameEn: 'Greek yogurt', nameAr: 'زبادي يوناني', quantity: 150, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.dairy, noteEn: 'Full fat, unsweetened', noteAr: 'كامل الدسم، بدون سكر'),
        Ingredient(id: 'cauliflower', nameEn: 'Cauliflower', nameAr: 'قرنبيط', quantity: 1, unitEn: 'head', unitAr: 'رأس', aisle: GroceryAisle.produce, noteEn: 'Firm, tight florets', noteAr: 'زهيرات متماسكة'),
        Ingredient(id: 'garlic-t', nameEn: 'Garlic', nameAr: 'ثوم', quantity: 3, unitEn: 'cloves', unitAr: 'فص', aisle: GroceryAisle.produce, commonlyStocked: true),
        Ingredient(id: 'paprika', nameEn: 'Paprika', nameAr: 'بابريكا', quantity: 1, unitEn: 'tbsp', unitAr: 'م.ك', aisle: GroceryAisle.spices, commonlyStocked: true),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Marinate chicken in yogurt, garlic and paprika.', instructionAr: 'تبّل الدجاج بالزبادي والثوم والبابريكا.', timerMinutes: 15),
        CookingStep(order: 2, instructionEn: 'Grill skewers until charred and cooked through.', instructionAr: 'اشوِ الأسياخ حتى تنضج وتتحمّر.', timerMinutes: 12),
        CookingStep(order: 3, instructionEn: 'Pulse cauliflower and sauté as rice.', instructionAr: 'افرم القرنبيط وحمّره كالأرز.', timerMinutes: 6),
      ],
      isSignature: true,
    ),
    const Recipe(
      id: 'gf-jareesh',
      nameEn: 'Gluten-Free Jareesh (Millet)',
      nameAr: 'جريش خالٍ من الغلوتين (بالدخن)',
      descriptionEn:
          'A celiac-safe reinvention of the beloved Najdi jareesh, using millet instead of cracked wheat.',
      descriptionAr:
          'إعادة ابتكار للجريش النجدي المحبوب بالدخن بدل القمح، آمن لمرضى السيلياك.',
      emoji: '🥘',
      accentHex: 0xFF2FA36B,
      prepMinutes: 15,
      cookMinutes: 50,
      servings: 4,
      macros: MacroSet(calories: 430, proteinG: 26, carbsG: 58, fatsG: 10),
      tags: [DietTag.glutenFree, DietTag.traditional, DietTag.highFiber],
      slots: {MealSlot.lunch, MealSlot.dinner},
      suitableFor: {ProfileType.patient, ProfileType.normal},
      conditionSafe: {HealthCondition.celiac},
      ingredients: [
        Ingredient(id: 'millet', nameEn: 'Whole millet', nameAr: 'دخن كامل', quantity: 300, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.pantry),
        Ingredient(id: 'chicken-j', nameEn: 'Chicken pieces', nameAr: 'قطع دجاج', quantity: 500, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.meatPoultry),
        Ingredient(id: 'onion-j', nameEn: 'Onion', nameAr: 'بصل', quantity: 2, unitEn: 'pcs', unitAr: 'حبة', aisle: GroceryAisle.produce),
        Ingredient(id: 'laban', nameEn: 'Laban (buttermilk)', nameAr: 'لبن', quantity: 250, unitEn: 'ml', unitAr: 'مل', aisle: GroceryAisle.dairy),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Boil chicken with onion to make a broth.', instructionAr: 'اسلق الدجاج مع البصل لعمل مرق.', timerMinutes: 25),
        CookingStep(order: 2, instructionEn: 'Add millet and simmer until very soft.', instructionAr: 'أضف الدخن واطبخه حتى ينضج تمامًا.', timerMinutes: 35),
        CookingStep(order: 3, instructionEn: 'Whisk in laban and mash to a creamy jareesh.', instructionAr: 'أضف اللبن واهرسه ليصبح كالجريش.'),
      ],
    ),
    const Recipe(
      id: 'low-sodium-saleeg',
      nameEn: 'Low-Sodium Saleeg',
      nameAr: 'سليق قليل الصوديوم',
      descriptionEn:
          'The creamy Hijazi rice dish, reworked with no added salt and potassium-rich herbs for hypertension.',
      descriptionAr:
          'طبق الأرز الحجازي الكريمي بدون ملح مضاف وأعشاب غنية بالبوتاسيوم لمرضى الضغط.',
      emoji: '🍚',
      accentHex: 0xFF3E9BFF,
      prepMinutes: 10,
      cookMinutes: 40,
      servings: 4,
      macros: MacroSet(calories: 470, proteinG: 30, carbsG: 60, fatsG: 12),
      tags: [DietTag.lowSodium, DietTag.traditional, DietTag.balanced],
      slots: {MealSlot.lunch, MealSlot.dinner},
      suitableFor: {ProfileType.patient, ProfileType.normal},
      conditionSafe: {HealthCondition.hypertension, HealthCondition.highCholesterol},
      ingredients: [
        Ingredient(id: 'egyptian-rice', nameEn: 'Short-grain rice', nameAr: 'أرز مصري', quantity: 300, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.pantry),
        Ingredient(id: 'chicken-s', nameEn: 'Chicken', nameAr: 'دجاج', quantity: 600, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.meatPoultry),
        Ingredient(id: 'milk-s', nameEn: 'Low-fat milk', nameAr: 'حليب قليل الدسم', quantity: 250, unitEn: 'ml', unitAr: 'مل', aisle: GroceryAisle.dairy),
        Ingredient(id: 'cardamom-s', nameEn: 'Cardamom', nameAr: 'هيل', quantity: 3, unitEn: 'pods', unitAr: 'حبة', aisle: GroceryAisle.spices, commonlyStocked: true),
        Ingredient(id: 'bay', nameEn: 'Bay leaf', nameAr: 'ورق غار', quantity: 2, unitEn: 'pcs', unitAr: 'ورقة', aisle: GroceryAisle.spices, commonlyStocked: true),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Simmer chicken with cardamom and bay (no salt).', instructionAr: 'اطبخ الدجاج مع الهيل والغار بدون ملح.', timerMinutes: 25),
        CookingStep(order: 2, instructionEn: 'Cook rice in the broth until very soft.', instructionAr: 'اطبخ الأرز في المرق حتى ينضج جدًا.', timerMinutes: 20),
        CookingStep(order: 3, instructionEn: 'Stir in warm milk for creaminess.', instructionAr: 'أضف الحليب الدافئ ليصبح كريميًا.'),
      ],
    ),

    // ------------------------------------------------------------------- DINNER
    const Recipe(
      id: 'shorbat-adas',
      nameEn: 'Low-GI Lentil Soup (Shorbat Adas)',
      nameAr: 'شوربة عدس بمؤشر منخفض',
      descriptionEn:
          'Silky red lentil soup with cumin and lemon — high fiber, low glycemic, a Ramadan classic.',
      descriptionAr:
          'شوربة عدس أحمر ناعمة بالكمون والليمون — غنية بالألياف ومنخفضة المؤشر، كلاسيكية رمضانية.',
      emoji: '🍲',
      accentHex: 0xFFE5484D,
      prepMinutes: 10,
      cookMinutes: 30,
      servings: 4,
      macros: MacroSet(calories: 260, proteinG: 16, carbsG: 38, fatsG: 5),
      tags: [DietTag.lowGi, DietTag.highFiber, DietTag.glutenFree, DietTag.lowSodium],
      slots: {MealSlot.dinner, MealSlot.lunch},
      suitableFor: {ProfileType.patient, ProfileType.normal, ProfileType.gym},
      conditionSafe: {HealthCondition.diabetes, HealthCondition.hypertension, HealthCondition.celiac, HealthCondition.highCholesterol},
      ingredients: [
        Ingredient(id: 'lentils', nameEn: 'Red lentils', nameAr: 'عدس أحمر', quantity: 250, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.pantry),
        Ingredient(id: 'onion-l', nameEn: 'Onion', nameAr: 'بصل', quantity: 1, unitEn: 'pc', unitAr: 'حبة', aisle: GroceryAisle.produce),
        Ingredient(id: 'carrot', nameEn: 'Carrot', nameAr: 'جزر', quantity: 1, unitEn: 'pc', unitAr: 'حبة', aisle: GroceryAisle.produce),
        Ingredient(id: 'cumin-l', nameEn: 'Cumin', nameAr: 'كمون', quantity: 1, unitEn: 'tsp', unitAr: 'م.ص', aisle: GroceryAisle.spices, commonlyStocked: true),
        Ingredient(id: 'lemon-l', nameEn: 'Lemon', nameAr: 'ليمون', quantity: 1, unitEn: 'pc', unitAr: 'حبة', aisle: GroceryAisle.produce),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Sauté onion and carrot until soft.', instructionAr: 'حمّر البصل والجزر حتى يلين.', timerMinutes: 5),
        CookingStep(order: 2, instructionEn: 'Add lentils, cumin and water; simmer.', instructionAr: 'أضف العدس والكمون والماء واتركه ينضج.', timerMinutes: 25),
        CookingStep(order: 3, instructionEn: 'Blend smooth and finish with lemon juice.', instructionAr: 'اخلطه حتى ينعم وأضف عصير الليمون.'),
      ],
    ),
    const Recipe(
      id: 'grilled-hammour',
      nameEn: 'Grilled Hammour, Saffron Rice',
      nameAr: 'هامور مشوي مع أرز الزعفران',
      descriptionEn:
          'Fresh Gulf hammour grilled with lemon, served over light saffron basmati.',
      descriptionAr:
          'سمك هامور خليجي مشوي بالليمون مع أرز بسمتي بالزعفران.',
      emoji: '🐟',
      accentHex: 0xFF3E9BFF,
      prepMinutes: 15,
      cookMinutes: 20,
      servings: 2,
      macros: MacroSet(calories: 440, proteinG: 40, carbsG: 40, fatsG: 12),
      tags: [DietTag.highProtein, DietTag.balanced, DietTag.glutenFree],
      slots: {MealSlot.dinner, MealSlot.lunch},
      suitableFor: {ProfileType.normal, ProfileType.gym, ProfileType.patient},
      conditionSafe: {HealthCondition.celiac, HealthCondition.highCholesterol},
      ingredients: [
        Ingredient(id: 'hammour', nameEn: 'Hammour fillet', nameAr: 'فيليه هامور', quantity: 400, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.meatPoultry, noteEn: 'Fresh, skin off', noteAr: 'طازج، منزوع الجلد'),
        Ingredient(id: 'basmati2', nameEn: 'Basmati rice', nameAr: 'أرز بسمتي', quantity: 200, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.pantry),
        Ingredient(id: 'saffron', nameEn: 'Saffron threads', nameAr: 'زعفران', quantity: 1, unitEn: 'pinch', unitAr: 'رشة', aisle: GroceryAisle.spices),
        Ingredient(id: 'lemon-h', nameEn: 'Lemon', nameAr: 'ليمون', quantity: 1, unitEn: 'pc', unitAr: 'حبة', aisle: GroceryAisle.produce),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Marinate fish in lemon and light spices.', instructionAr: 'تبّل السمك بالليمون وبهارات خفيفة.', timerMinutes: 10),
        CookingStep(order: 2, instructionEn: 'Steep saffron and cook the basmati.', instructionAr: 'انقع الزعفران واطبخ الأرز.', timerMinutes: 15),
        CookingStep(order: 3, instructionEn: 'Grill the fillet 4 min per side.', instructionAr: 'اشوِ الفيليه ٤ دقائق لكل جهة.', timerMinutes: 8),
      ],
    ),
    const Recipe(
      id: 'veggie-chicken-skewers',
      nameEn: 'Veggie & Chicken Skewers',
      nameAr: 'أسياخ دجاج وخضار',
      descriptionEn:
          'Colorful grilled skewers, no salt added — light, lean and heart-friendly.',
      descriptionAr:
          'أسياخ مشوية ملوّنة بدون ملح مضاف — خفيفة وصحية للقلب.',
      emoji: '🍡',
      accentHex: 0xFF2FA36B,
      prepMinutes: 20,
      cookMinutes: 15,
      servings: 3,
      macros: MacroSet(calories: 360, proteinG: 42, carbsG: 18, fatsG: 12),
      tags: [DietTag.highProtein, DietTag.lowSodium, DietTag.lowCarb, DietTag.glutenFree, DietTag.keto],
      slots: {MealSlot.dinner, MealSlot.lunch},
      suitableFor: {ProfileType.gym, ProfileType.patient, ProfileType.normal},
      conditionSafe: {HealthCondition.hypertension, HealthCondition.diabetes, HealthCondition.celiac, HealthCondition.highCholesterol},
      ingredients: [
        Ingredient(id: 'chicken-sk', nameEn: 'Chicken breast', nameAr: 'صدر دجاج', quantity: 500, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.meatPoultry, noteEn: 'Boneless, skinless', noteAr: 'بدون عظم أو جلد'),
        Ingredient(id: 'capsicum', nameEn: 'Bell peppers', nameAr: 'فلفل ألوان', quantity: 2, unitEn: 'pcs', unitAr: 'حبة', aisle: GroceryAisle.produce, noteEn: 'Mixed colours', noteAr: 'ألوان مشكّلة'),
        Ingredient(id: 'zucchini', nameEn: 'Zucchini', nameAr: 'كوسا', quantity: 1, unitEn: 'pc', unitAr: 'حبة', aisle: GroceryAisle.produce),
        Ingredient(id: 'onion-sk', nameEn: 'Onion', nameAr: 'بصل', quantity: 1, unitEn: 'pc', unitAr: 'حبة', aisle: GroceryAisle.produce),
        Ingredient(id: 'oregano', nameEn: 'Dried oregano', nameAr: 'زعتر بري', quantity: 1, unitEn: 'tsp', unitAr: 'م.ص', aisle: GroceryAisle.spices, commonlyStocked: true),
        Ingredient(id: 'tahini-sk', nameEn: 'Tahini', nameAr: 'طحينة', quantity: 2, unitEn: 'tbsp', unitAr: 'م.ك', aisle: GroceryAisle.pantry, allergens: {Allergen.sesame}),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Cube chicken and vegetables evenly.', instructionAr: 'قطّع الدجاج والخضار مكعبات متساوية.'),
        CookingStep(order: 2, instructionEn: 'Thread skewers, brush with oil and oregano.', instructionAr: 'رتّب الأسياخ وادهنها بالزيت والزعتر.'),
        CookingStep(order: 3, instructionEn: 'Grill, turning, until chicken is done.', instructionAr: 'اشوِها مع التقليب حتى ينضج الدجاج.', timerMinutes: 14),
      ],
    ),
    const Recipe(
      id: 'chicken-mandi',
      nameEn: 'Classic Chicken Mandi',
      nameAr: 'مندي دجاج كلاسيكي',
      descriptionEn:
          'Smoky, spiced rice with tender chicken — the crowd-pleasing centerpiece for family dinners.',
      descriptionAr:
          'أرز مدخّن متبّل مع دجاج طري — طبق العائلة المفضل للعشاء.',
      emoji: '🍗',
      accentHex: 0xFFE8A33D,
      prepMinutes: 20,
      cookMinutes: 60,
      servings: 4,
      macros: MacroSet(calories: 620, proteinG: 40, carbsG: 68, fatsG: 20),
      tags: [DietTag.traditional, DietTag.highProtein],
      slots: {MealSlot.lunch, MealSlot.dinner},
      suitableFor: {ProfileType.normal},
      conditionSafe: {},
      ingredients: [
        Ingredient(id: 'chicken-m', nameEn: 'Whole chicken', nameAr: 'دجاجة كاملة', quantity: 1, unitEn: 'pc', unitAr: 'حبة', aisle: GroceryAisle.meatPoultry, noteEn: 'About 1.4 kg', noteAr: 'حوالي ١٫٤ كجم'),
        Ingredient(id: 'basmati-m', nameEn: 'Basmati rice', nameAr: 'أرز بسمتي', quantity: 500, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.pantry),
        Ingredient(id: 'mandi-spice', nameEn: 'Mandi spice mix', nameAr: 'بهارات مندي', quantity: 2, unitEn: 'tbsp', unitAr: 'م.ك', aisle: GroceryAisle.spices),
        Ingredient(id: 'charcoal', nameEn: 'Food-grade charcoal', nameAr: 'فحم للتدخين', quantity: 1, unitEn: 'pc', unitAr: 'قطعة', aisle: GroceryAisle.pantry),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Rub chicken with mandi spices.', instructionAr: 'تبّل الدجاج ببهارات المندي.'),
        CookingStep(order: 2, instructionEn: 'Roast chicken until deeply golden.', instructionAr: 'اشوِ الدجاج حتى يتحمّر جيدًا.', timerMinutes: 45),
        CookingStep(order: 3, instructionEn: 'Cook rice, then smoke with hot charcoal.', instructionAr: 'اطبخ الأرز ثم دخّنه بالفحم الساخن.', timerMinutes: 15),
      ],
    ),
    const Recipe(
      id: 'zucchini-chicken-stew',
      nameEn: 'Zucchini & Chicken Stew',
      nameAr: 'صيادية كوسا بالدجاج',
      descriptionEn:
          'A light tomato stew of zucchini and chicken, comforting over a small scoop of rice.',
      descriptionAr:
          'يخنة طماطم خفيفة بالكوسا والدجاج، تُقدّم مع القليل من الأرز.',
      emoji: '🥗',
      accentHex: 0xFF1E8E6A,
      prepMinutes: 15,
      cookMinutes: 30,
      servings: 4,
      macros: MacroSet(calories: 390, proteinG: 34, carbsG: 34, fatsG: 11),
      tags: [DietTag.balanced, DietTag.lowGi, DietTag.highProtein],
      slots: {MealSlot.dinner, MealSlot.lunch},
      suitableFor: {ProfileType.normal, ProfileType.patient, ProfileType.gym},
      conditionSafe: {HealthCondition.diabetes, HealthCondition.highCholesterol},
      ingredients: [
        Ingredient(id: 'chicken-z', nameEn: 'Chicken thigh', nameAr: 'أفخاذ دجاج', quantity: 500, unitEn: 'g', unitAr: 'جم', aisle: GroceryAisle.meatPoultry, noteEn: 'Bone-in for flavour', noteAr: 'بالعظم لنكهة أفضل'),
        Ingredient(id: 'zucchini-z', nameEn: 'Zucchini', nameAr: 'كوسا', quantity: 4, unitEn: 'pcs', unitAr: 'حبة', aisle: GroceryAisle.produce),
        Ingredient(id: 'tomato-z', nameEn: 'Tomato', nameAr: 'طماطم', quantity: 4, unitEn: 'pcs', unitAr: 'حبة', aisle: GroceryAisle.produce, noteEn: 'Roma or cherry', noteAr: 'روما أو كرزية'),
        Ingredient(id: 'garlic-z', nameEn: 'Garlic', nameAr: 'ثوم', quantity: 3, unitEn: 'cloves', unitAr: 'فص', aisle: GroceryAisle.produce, commonlyStocked: true),
        Ingredient(id: 'coriander', nameEn: 'Fresh coriander', nameAr: 'كزبرة خضراء', quantity: 1, unitEn: 'bunch', unitAr: 'باقة', aisle: GroceryAisle.produce),
      ],
      steps: [
        CookingStep(order: 1, instructionEn: 'Brown chicken, then set aside.', instructionAr: 'حمّر الدجاج ثم ارفعه جانبًا.', timerMinutes: 8),
        CookingStep(order: 2, instructionEn: 'Cook tomato and garlic into a sauce.', instructionAr: 'اطبخ الطماطم والثوم لعمل صلصة.', timerMinutes: 8),
        CookingStep(order: 3, instructionEn: 'Add zucchini and chicken; simmer.', instructionAr: 'أضف الكوسا والدجاج واتركه ينضج.', timerMinutes: 15),
        CookingStep(order: 4, instructionEn: 'Finish with fresh coriander.', instructionAr: 'أضف الكزبرة الطازجة.'),
      ],
    ),
  ];
}
