import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_meals_manager/main.dart';

void main() {
  testWidgets(
    'Mess Meals Manager loads successfully',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const MessMealsApp(),
      );

      expect(
        find.text('Mess Meals Manager'),
        findsOneWidget,
      );

      expect(
        find.text('Manage Your Meals'),
        findsOneWidget,
      );

      expect(
        find.text('Add / Edit Meals'),
        findsOneWidget,
      );

      expect(
        find.text('Daily Summary'),
        findsOneWidget,
      );

      expect(
        find.text('Calendar View'),
        findsOneWidget,
      );
    },
  );
}