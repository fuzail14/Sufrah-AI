// Covers the onboarding gate and the two main destinations behind it.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sufrah_ai/features/recipe_details/presentation/widgets/recipe_detail_skeleton.dart';
import 'package:sufrah_ai/main.dart';

Future<void> _boot(WidgetTester tester) async {
  // A phone-sized surface: the default 800x600 puts the last card under the
  // pinned action bar.
  tester.view.physicalSize = const Size(1179, 2556);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(const ProviderScope(child: SufrahApp()));
  await tester.pumpAndSettle();
}

/// Walks the fastest path through onboarding and lands on the planner.
Future<void> _bootIntoApp(WidgetTester tester) async {
  await _boot(tester);
  await tester.tap(find.text('Everyday'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Continue'));
  await tester.pumpAndSettle();
}

void main() {
  group('Onboarding', () {
    testWidgets('App boots into step one', (tester) async {
      await _boot(tester);

      expect(find.text('Step 1 of 2'), findsOneWidget);
      expect(find.text('Gym & Athlete'), findsOneWidget);
      expect(find.text('Everyday'), findsOneWidget);
    });

    testWidgets('Non-medical archetype skips straight to the planner',
        (tester) async {
      await _boot(tester);

      await tester.tap(find.text('Everyday'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Step 2 of 2'), findsNothing);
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
      await tester.pumpAndSettle();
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
      await tester.pumpAndSettle();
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
      await tester.pumpAndSettle();

      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(find.text("Add this week's ingredients"), findsOneWidget);
    });

    testWidgets('Exporting the week opens the success modal', (tester) async {
      await _bootIntoApp(tester);
      await tester.tap(find.text('Basket'));
      await tester.pumpAndSettle();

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

      await tester.tap(find.text('Appearance'));
      await tester.pumpAndSettle();

      expect(find.text('Dark'), findsOneWidget);
      expect(
        Theme.of(tester.element(find.text('Dark'))).brightness,
        Brightness.dark,
      );
    });
  });

  group('Recipe detail', () {
    testWidgets('Shows a skeleton then the recipe sheet', (tester) async {
      await _bootIntoApp(tester);
      await tester.tap(find.text('Discover'));
      await tester.pumpAndSettle();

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
    });
  });
}
