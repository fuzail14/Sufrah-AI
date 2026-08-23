// Covers the onboarding gate and the two main destinations behind it.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sufrah_ai/core/localization/locale_controller.dart';
import 'package:sufrah_ai/core/services/app_url_launcher.dart';
import 'package:sufrah_ai/core/theme/theme_mode_controller.dart';
import 'package:sufrah_ai/core/widgets/first_load_gate.dart';
import 'package:sufrah_ai/features/checkout_bridge/presentation/widgets/basket_skeleton.dart';
import 'package:sufrah_ai/features/meal_planner/presentation/widgets/discover_skeleton.dart';
import 'package:sufrah_ai/features/meal_planner/presentation/widgets/planner_skeleton.dart';
import 'package:sufrah_ai/features/recipe_details/presentation/widgets/recipe_detail_skeleton.dart';
import 'package:sufrah_ai/features/rewards/presentation/widgets/weekly_podium_card.dart';
import 'package:sufrah_ai/main.dart';

class _RecordingUrlLauncher extends AppUrlLauncher {
  final List<Uri> opened = [];

  @override
  Future<bool> open(Uri url) async {
    opened.add(url);
    return true;
  }
}

class _ForcedDark extends ThemeModeController {
  @override
  ThemeMode build() => ThemeMode.dark;
}

class _ForcedArabic extends LocaleController {
  @override
  Locale build() => const Locale('ar');
}

Future<void> _boot(
  WidgetTester tester, {
  List<Override> overrides = const [],
}) async {
  // A phone-sized surface: the default 800x600 puts the last card under the
  // pinned action bar.
  tester.view.physicalSize = const Size(1179, 2556);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(overrides: overrides, child: const SufrahApp()),
  );
  await tester.pumpAndSettle();
}

/// Advances past a shell-tab silhouette. Shimmer repeats, so [pumpAndSettle]
/// cannot be used until the gate has flipped to real content.
Future<void> _finishShellLoad(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump(kShellSkeletonDelay);
  await tester.pumpAndSettle();
}

/// Walks the fastest path through onboarding and lands on the planner.
Future<void> _bootIntoApp(
  WidgetTester tester, {
  List<Override> overrides = const [],
}) async {
  await _boot(tester, overrides: overrides);
  await tester.tap(find.text('Everyday'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Continue'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Skip for now'));
  await _finishShellLoad(tester);
}

void main() {
  group('Onboarding', () {
    testWidgets('App boots into step one', (tester) async {
      await _boot(tester);

      expect(find.text('Step 1 of 2'), findsOneWidget);
      expect(find.text('Gym & Athlete'), findsOneWidget);
      expect(find.text('Everyday'), findsOneWidget);
    });

    testWidgets('Every archetype walks through diets and allergies',
        (tester) async {
      await _boot(tester);

      await tester.tap(find.text('Everyday'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Step 2 of 2'), findsOneWidget);
      expect(find.text('Keto'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Sugar-free'), 240);
      expect(find.text('Sugar-free'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Peanut-free'), 240);
      expect(find.text('Peanut-free'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Tahini / sesame-free'), 240);
      expect(find.text('Tahini / sesame-free'), findsOneWidget);

      await tester.tap(find.text('Skip for now'));
      await _finishShellLoad(tester);
      expect(find.text('Your Week'), findsOneWidget);
    });

    testWidgets('Keto can be selected before building the week', (tester) async {
      await _boot(tester);

      await tester.tap(find.text('Everyday'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('Keto'), 240);
      await tester.tap(find.text('Keto'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Build my week'));
      await _finishShellLoad(tester);

      expect(find.text('Your Week'), findsOneWidget);
    });

    testWidgets('Medical archetype walks through the conditions step',
        (tester) async {
      await _boot(tester);

      await tester.tap(find.text('Medical Diet'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Step 2 of 2'), findsOneWidget);
      expect(find.text('Diabetes'), findsOneWidget);

      // Ticking a condition must not eject the user from the step.
      await tester.tap(find.text('Diabetes'));
      await tester.pumpAndSettle();
      expect(find.text('Step 2 of 2'), findsOneWidget);

      await tester.tap(find.text('Build my week'));
      await _finishShellLoad(tester);
      expect(find.text('Step 2 of 2'), findsNothing);
    });

    testWidgets('Back returns to step one with the archetype intact',
        (tester) async {
      await _boot(tester);

      await tester.tap(find.text('Medical Diet'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      await tester.tap(find.bySemanticsLabel('Back'));
      await tester.pumpAndSettle();

      expect(find.text('Step 1 of 2'), findsOneWidget);
    });
  });

  group('App shell', () {
    testWidgets('Navigation sheet stays docked to the bottom edge',
        (tester) async {
      await _bootIntoApp(tester);

      // Regression guard: an unbounded alignment once let the nav sheet grow
      // to full height and swallow the whole screen.
      final screenHeight = tester.view.physicalSize.height /
          tester.view.devicePixelRatio;
      final navLabel = tester.getCenter(find.text('Basket'));
      expect(navLabel.dy, greaterThan(screenHeight * 0.85));

      expect(find.text('Your Week'), findsOneWidget);
    });

    testWidgets('Planner content is not covered by the nav sheet',
        (tester) async {
      await _bootIntoApp(tester);

      expect(find.text('Your Week').hitTestable(), findsOneWidget);
      expect(find.text("Today's targets").hitTestable(), findsOneWidget);
    });
  });

  group('Discover', () {
    Future<void> openDiscover(WidgetTester tester) async {
      await _bootIntoApp(tester);
      await tester.tap(find.text('Discover'));
      await _finishShellLoad(tester);
    }

    testWidgets('Lists the recipes allowed by the profile', (tester) async {
      await openDiscover(tester);

      expect(find.textContaining('recipes matched to your profile'),
          findsOneWidget);
      expect(find.text('All'), findsOneWidget);
    });

    testWidgets('Search narrows the grid and can be cleared', (tester) async {
      await openDiscover(tester);

      await tester.enterText(find.byType(EditableText), 'zzzznotadish');
      await tester.pumpAndSettle();
      expect(find.text('No dishes found'), findsOneWidget);

      await tester.enterText(find.byType(EditableText), '');
      await tester.pumpAndSettle();
      expect(find.text('No dishes found'), findsNothing);
    });

    testWidgets('Cook from a clip matches kabsa from a pasted caption',
        (tester) async {
      await openDiscover(tester);

      await tester.tap(find.text('Saw it on a reel?'));
      await tester.pumpAndSettle();

      expect(find.textContaining('do not let us watch the file'), findsOneWidget);

      final fields = find.byType(TextField);
      await tester.enterText(
        fields.at(0),
        'https://www.instagram.com/reel/demo',
      );
      await tester.enterText(fields.at(1), 'kabsa');
      await tester.tap(find.text('Match a recipe'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.text('Healthy Chicken Kabsa'), findsOneWidget);
      expect(find.textContaining('No video is downloaded'), findsOneWidget);
    });

    testWidgets('Filter chip changes the result count', (tester) async {
      await openDiscover(tester);

      final before = find.textContaining('recipes matched');
      final beforeText = tester.widget<Text>(before).data;

      await tester.tap(find.text('Breakfast'));
      await tester.pumpAndSettle();

      final afterText =
          tester.widget<Text>(find.textContaining('recipes matched')).data;
      expect(afterText, isNot(beforeText));
    });
  });

  group('Basket', () {
    testWidgets('Empty state offers to add the week', (tester) async {
      await _bootIntoApp(tester);
      await tester.tap(find.text('Basket'));
      await _finishShellLoad(tester);

      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(find.text("Add this week's ingredients"), findsOneWidget);
    });

    testWidgets('Exporting the week opens the success modal', (tester) async {
      await _bootIntoApp(tester);
      await tester.tap(find.text('Basket'));
      await _finishShellLoad(tester);

      await tester.tap(find.text("Add this week's ingredients"));
      await tester.pumpAndSettle();

      expect(find.text('Ready to export'), findsOneWidget);

      await tester.tap(find.text('noon Grocery'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1800));
      await tester.pumpAndSettle();

      expect(find.text('Basket exported'), findsOneWidget);
      expect(find.textContaining('handed off to noon Grocery'), findsOneWidget);

      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();
      expect(find.text('Your basket is empty'), findsOneWidget);
    });

    testWidgets('Open noon launches the grocery storefront', (tester) async {
      final launcher = _RecordingUrlLauncher();
      await _bootIntoApp(tester, overrides: [
        urlLauncherProvider.overrideWithValue(launcher),
      ]);
      await tester.tap(find.text('Basket'));
      await _finishShellLoad(tester);
      await tester.tap(find.text("Add this week's ingredients"));
      await tester.pumpAndSettle();
      await tester.tap(find.text('noon Grocery'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1800));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open noon Grocery'));
      await tester.pumpAndSettle();

      expect(launcher.opened, hasLength(1));
      expect(
        launcher.opened.single.toString(),
        'https://www.noon.com/saudi-en/grocery/',
      );
      expect(find.text('Your basket is empty'), findsOneWidget);
    });

    testWidgets('Disconnected store is hidden from export', (tester) async {
      await _bootIntoApp(tester);
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Connected stores'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Connected stores'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Disconnect').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Basket'));
      await _finishShellLoad(tester);
      await tester.tap(find.text("Add this week's ingredients"));
      await tester.pumpAndSettle();

      expect(find.text('noon Grocery'), findsNothing);
      expect(find.text('HungerStation'), findsOneWidget);
    });
  });

  group('Profile', () {
    Future<void> openProfile(WidgetTester tester) async {
      await _bootIntoApp(tester);
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
    }

    testWidgets('Shows the hero card, stats and settings', (tester) async {
      await openProfile(tester);

      expect(find.text('ACTIVE PROFILE'), findsOneWidget);
      expect(find.text('Everyday'), findsOneWidget);
      expect(find.text('Plans accepted'), findsOneWidget);
      expect(find.text('Language'), findsOneWidget);
      expect(find.text('Appearance'), findsOneWidget);
    });

    testWidgets('Language toggle flips the tree to Arabic', (tester) async {
      await openProfile(tester);

      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();

      expect(find.text('الملف النشط'), findsOneWidget);
      expect(find.text('حسابي'), findsWidgets);
    });

    testWidgets('Appearance toggle switches the app to dark', (tester) async {
      await openProfile(tester);

      await tester.ensureVisible(find.text('Appearance'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Appearance'));
      await tester.pumpAndSettle();

      expect(find.text('Dark'), findsOneWidget);
      expect(
        Theme.of(tester.element(find.text('Dark'))).brightness,
        Brightness.dark,
      );
    });

    Future<void> openSetting(WidgetTester tester, String title) async {
      final row = find.text(title);
      await tester.ensureVisible(row);
      await tester.pumpAndSettle();
      await tester.tap(row);
      await tester.pumpAndSettle();
    }

    testWidgets('Calorie editor updates the daily target', (tester) async {
      await openProfile(tester);

      expect(find.text('2100 kcal'), findsOneWidget);

      await openSetting(tester, 'Daily calorie target');

      await tester.tap(find.byTooltip('Increase'));
      await tester.tap(find.byTooltip('Increase'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save target'));
      await tester.pumpAndSettle();

      expect(find.text('Coming soon'), findsNothing);
      expect(find.text('2200 kcal'), findsOneWidget);
    });

    testWidgets('Notification prefs toggle the settings trailing',
        (tester) async {
      await openProfile(tester);

      expect(find.text('On'), findsOneWidget);

      await openSetting(tester, 'Notifications');

      expect(
        find.textContaining('does not send system alerts'),
        findsOneWidget,
      );

      for (final switchFinder in find.byType(Switch).evaluate().toList()) {
        await tester.tap(find.byWidget(switchFinder.widget));
        await tester.pump();
      }
      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();

      expect(find.text('Coming soon'), findsNothing);
      expect(find.text('Off'), findsOneWidget);
    });

    testWidgets('Header bell opens an in-app inbox', (tester) async {
      await openProfile(tester);

      await tester.tap(find.byTooltip('Notifications'));
      await tester.pumpAndSettle();

      expect(find.text("Today's plan is ready"), findsOneWidget);
      expect(find.text('Coming soon'), findsNothing);

      await tester.tap(find.text('Manage reminders'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('does not send system alerts'),
        findsOneWidget,
      );
    });

    testWidgets('Connected stores can be disconnected', (tester) async {
      await openProfile(tester);

      await tester.ensureVisible(find.text('2 stores'));
      await tester.pumpAndSettle();
      expect(find.text('2 stores'), findsOneWidget);

      await openSetting(tester, 'Connected stores');

      await tester.tap(find.text('Disconnect').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();

      expect(find.text('Coming soon'), findsNothing);
      expect(find.text('1 store'), findsOneWidget);
    });

    testWidgets('Help sheet explains how Sufrah works', (tester) async {
      await openProfile(tester);

      await openSetting(tester, 'Help & support');

      expect(find.text('How Sufrah works'), findsOneWidget);
      expect(find.text('Common questions'), findsOneWidget);
      expect(find.text('Coming soon'), findsNothing);
    });

    testWidgets('Weekly top 3 opens the public board', (tester) async {
      await openProfile(tester);

      expect(find.text("This week's top 3"), findsWidgets);
      expect(
        find.descendant(
          of: find.byType(WeeklyPodiumCard),
          matching: find.byType(Image),
        ),
        findsWidgets,
      );

      await tester.tap(find.byType(WeeklyPodiumCard));
      await tester.pumpAndSettle();

      expect(find.text('Layla'), findsWidgets);
      expect(find.text('Gym & Athlete'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('See your card'),
        240,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('See your card'), findsOneWidget);

      await tester.tap(find.text('See your card'));
      await tester.pumpAndSettle();
      expect(find.text('Unlocks on the podium'), findsOneWidget);
      expect(
        find.textContaining('Names besides yours are a preview'),
        findsOneWidget,
      );
    });

    testWidgets('Sufrah Plus is a visual shelf only', (tester) async {
      await openProfile(tester);

      await openSetting(tester, 'Sufrah Plus');

      expect(find.text('Monthly'), findsOneWidget);
      expect(find.text('Yearly'), findsOneWidget);
      expect(find.text('Family'), findsOneWidget);

      await tester.tap(find.text('Continue with yearly'));
      await tester.pumpAndSettle();

      expect(
        find.textContaining("Payments aren't wired yet"),
        findsWidgets,
      );
    });
  });

  group('Recipe detail', () {
    testWidgets('Shows a skeleton then the recipe sheet', (tester) async {
      await _bootIntoApp(tester);
      await tester.tap(find.text('Discover'));
      await _finishShellLoad(tester);

      await tester.tap(find.text('Foul & Eggs Power Bowl'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.byType(RecipeDetailSkeleton), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 700));
      await tester.pumpAndSettle();

      expect(find.byType(RecipeDetailSkeleton), findsNothing);
      expect(find.text('Nutrition Facts'), findsOneWidget);
      expect(find.text('Ingredients'), findsOneWidget);
      expect(find.text('Steps'), findsOneWidget);
      expect(find.text('Time'), findsOneWidget);
      expect(find.bySemanticsLabel('Share'), findsOneWidget);
    });
  });

  group('Loading skeletons', () {
    testWidgets('Planner holds a silhouette then the week', (tester) async {
      await _boot(tester);
      await tester.tap(find.text('Everyday'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip for now'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(PlannerSkeleton), findsOneWidget);
      expect(find.text('Your Week'), findsNothing);

      await tester.pump(kShellSkeletonDelay);
      await tester.pumpAndSettle();

      expect(find.byType(PlannerSkeleton), findsNothing);
      expect(find.text('Your Week'), findsOneWidget);
    });

    testWidgets('Discover holds a silhouette then the grid', (tester) async {
      await _bootIntoApp(tester);
      await tester.tap(find.text('Discover'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(DiscoverSkeleton), findsOneWidget);

      await tester.pump(kShellSkeletonDelay);
      await tester.pumpAndSettle();

      expect(find.byType(DiscoverSkeleton), findsNothing);
      expect(find.textContaining('recipes matched'), findsOneWidget);
    });

    testWidgets('Basket holds a silhouette then the empty state', (tester) async {
      await _bootIntoApp(tester);
      await tester.tap(find.text('Basket'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(BasketSkeleton), findsOneWidget);

      await tester.pump(kShellSkeletonDelay);
      await tester.pumpAndSettle();

      expect(find.byType(BasketSkeleton), findsNothing);
      expect(find.text('Your basket is empty'), findsOneWidget);
    });
  });

  group('Dark mode', () {
    Future<void> bootDark(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1179, 2556);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            themeModeControllerProvider.overrideWith(_ForcedDark.new),
          ],
          child: const SufrahApp(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Everyday'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip for now'));
      await _finishShellLoad(tester);
    }

    testWidgets('Planner, discover and recipe hold up in dark', (tester) async {
      await bootDark(tester);

      expect(
        Theme.of(tester.element(find.text('Your Week'))).brightness,
        Brightness.dark,
      );
      expect(find.text("Today's targets"), findsOneWidget);

      await tester.tap(find.text('Discover'));
      await _finishShellLoad(tester);
      expect(find.text('All'), findsOneWidget);

      await tester.tap(find.text('Foul & Eggs Power Bowl'));
      await tester.pump(const Duration(milliseconds: 750));
      await tester.pumpAndSettle();

      expect(find.text('Time'), findsOneWidget);
      expect(find.text('Nutrition Facts'), findsOneWidget);
      expect(find.bySemanticsLabel('Share'), findsOneWidget);
    });
  });

  group('Arabic RTL', () {
    Future<void> bootAr(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1179, 2556);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            localeControllerProvider.overrideWith(_ForcedArabic.new),
          ],
          child: const SufrahApp(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('يومي'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('متابعة'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('تخطَّ الآن'));
      await _finishShellLoad(tester);
    }

    testWidgets('Planner mirrors and week letters fit', (tester) async {
      await bootAr(tester);

      expect(
        Directionality.of(tester.element(find.text('أسبوعك'))),
        TextDirection.rtl,
      );
      expect(find.text('أسبوعك'), findsOneWidget);
      expect(find.text('س'), findsWidgets);
      expect(find.text('أهداف اليوم'), findsOneWidget);
      expect(find.text('أعد اليوم'), findsOneWidget);
    });

    testWidgets('Discover and recipe chrome stay RTL', (tester) async {
      await bootAr(tester);
      await tester.tap(find.text('اكتشف'));
      await _finishShellLoad(tester);

      expect(find.text('الكل'), findsOneWidget);

      await tester.tap(find.text('فول وبيض بالبروتين'));
      await tester.pump(const Duration(milliseconds: 750));
      await tester.pumpAndSettle();

      expect(find.text('الوقت'), findsOneWidget);
      expect(find.text('القيمة الغذائية'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text('الوقت'))),
        TextDirection.rtl,
      );
    });

    testWidgets('Basket aisle rows stay readable', (tester) async {
      await bootAr(tester);
      await tester.tap(find.text('السلة'));
      await _finishShellLoad(tester);

      expect(find.text('سلتك فارغة'), findsOneWidget);

      await tester.tap(find.text('أضف مكونات الأسبوع'));
      await tester.pumpAndSettle();

      expect(find.text('جاهز للتصدير'), findsOneWidget);
      expect(find.text('خضار وفواكه'), findsOneWidget);
    });
  });
}
