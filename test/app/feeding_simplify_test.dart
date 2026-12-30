import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/app/app.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';

import 'test_app_locator.dart';

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _dispose(WidgetTester tester, ServiceLocator locator) async {
  await tester.pump(const Duration(seconds: 5));
  await tester.pumpWidget(const SizedBox.shrink());
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  await locator.get<AppDatabase>().close();
}

void main() {
  testWidgets(
    'кормление: нет расчёта, калорийности, упаковки и активности; норма на Главной из плана',
    (tester) async {
      final locator = await buildTestLocator();
      final petId = await locator.get<PetRepository>().create(
        name: 'Рекс',
        breed: '',
        notes: '',
        emoji: '🐶',
      );
      await locator.get<FeedingRepository>().save(
        petId: petId,
        foodKind: FeedingFoodKind.dry,
        brand: 'Корм',
        caloriesPer100g: 400,
        packageWeightGrams: 2000,
        activityLevel: FeedingActivityLevel.high,
        manualNormGramsPerDay: 50,
        notes: '',
      );

      await tester.pumpWidget(PetDiaryApp(locator: locator));
      await _settle(tester);
      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('50 г/день'),
        200,
        scrollable: scrollable,
      );
      expect(find.text('50 г/день'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Ещё').first);
      await _settle(tester);
      await tester.tap(find.text('Кормление'));
      await _settle(tester);

      expect(find.text('План кормления'), findsOneWidget);
      expect(find.text('Норма корма'), findsNothing);
      expect(find.text('Калорийность, ккал/100 г'), findsNothing);
      expect(find.text('Вес упаковки, кг'), findsNothing);
      expect(find.text('Активность'), findsNothing);

      final feedScrollable = find.byType(Scrollable).first;
      await tester.drag(feedScrollable, const Offset(0, -1500));
      await _settle(tester);
      expect(find.text('Калорийность, ккал/100 г'), findsNothing);
      expect(find.text('Вес упаковки, кг'), findsNothing);
      expect(find.text('Активность'), findsNothing);

      await _dispose(tester, locator);
    },
  );
}
