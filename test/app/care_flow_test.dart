import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glfuikit/glfuikit.dart';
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

Future<void> _tapScrolled(WidgetTester tester, Finder target) async {
  final scrollable = find.byType(Scrollable).first;
  await tester.scrollUntilVisible(target, 300, scrollable: scrollable);
  await tester.drag(scrollable, const Offset(0, -400));
  await _settle(tester);
  await tester.tap(target, warnIfMissed: false);
  await _settle(tester);
}

void main() {
  testWidgets(
    'план кормления сохраняется, а «Создать процедуру» открывает форму',
    (tester) async {
      final ServiceLocator locator = await buildTestLocator();
      final petId = await locator.get<PetRepository>().create(
        name: 'Рекс',
        breed: 'Корги',
        weightGrams: 12000,
        notes: '',
        emoji: '🐶',
      );

      await tester.pumpWidget(PetDiaryApp(locator: locator));
      await _settle(tester);

      await tester.tap(find.bySemanticsLabel('Ещё').first);
      await _settle(tester);
      await tester.tap(find.text('Кормление'));
      await _settle(tester);
      expect(find.text('Норма корма'), findsOneWidget);

      await _tapScrolled(
        tester,
        find.widgetWithText(AppButton, 'Сохранить план'),
      );
      final plan = await locator.get<FeedingRepository>().findByPet(petId);
      expect(plan, isNotNull);
      expect(plan!.foodKind, FeedingFoodKind.dry);
      expect(find.text('План кормления сохранён'), findsWidgets);

      await _tapScrolled(
        tester,
        find.widgetWithText(AppButton, 'Создать процедуру'),
      );
      expect(find.text('Новая процедура'), findsWidgets);

      await _dispose(tester, locator);
    },
  );
}
