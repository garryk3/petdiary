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
      expect(find.text('План кормления'), findsOneWidget);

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

      await tester.binding.handlePopRoute();
      await _settle(tester);
      expect(find.text('План кормления'), findsOneWidget);

      await _dispose(tester, locator);
    },
  );

  testWidgets(
    'кормление: после удаления плана порции очищаются, а сумма без двойного «г»',
    (tester) async {
      final ServiceLocator locator = await buildTestLocator();
      await locator.get<PetRepository>().create(
        name: 'Рекс',
        breed: '',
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

      final meals = find.byWidgetPredicate(
        (w) => w is AppTextField && w.label == 'Кормлений в день',
      );
      await tester.scrollUntilVisible(
        meals,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.enterText(
        find.descendant(of: meals, matching: find.byType(EditableText)),
        '2',
      );
      await _settle(tester);

      final portion1 = find.byWidgetPredicate(
        (w) => w is AppTextField && w.label == 'Порция 1, г',
      );
      final portion2 = find.byWidgetPredicate(
        (w) => w is AppTextField && w.label == 'Порция 2, г',
      );
      await tester.scrollUntilVisible(
        portion2,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.enterText(
        find.descendant(of: portion1, matching: find.byType(EditableText)),
        '120',
      );
      await tester.enterText(
        find.descendant(of: portion2, matching: find.byType(EditableText)),
        '80',
      );
      await _settle(tester);
      expect(find.text('Всего в день: 200 г'), findsOneWidget);

      await _tapScrolled(
        tester,
        find.widgetWithText(AppButton, 'Сохранить план'),
      );
      expect(
        find.text('За последние 3 месяца записей о кормлении нет'),
        findsOneWidget,
      );
      expect(find.textContaining('г г'), findsNothing);

      await _tapScrolled(
        tester,
        find.widgetWithText(AppButton, 'Удалить план'),
      );
      await _settle(tester);
      expect(find.text('Удалить план кормления?'), findsOneWidget);
      await tester.tap(find.widgetWithText(AppButton, 'Удалить').last);
      await _settle(tester);
      final portion1After = find.byWidgetPredicate(
        (w) => w is AppTextField && w.label == 'Порция 1, г',
      );
      final portion1Text = tester.widget<EditableText>(
        find.descendant(of: portion1After, matching: find.byType(EditableText)),
      );
      expect(portion1Text.controller.text, isEmpty);
      expect(find.text('Порция 2, г'), findsNothing);

      await _dispose(tester, locator);
    },
  );

  testWidgets(
    'аналитика: CTA пустого периода открывает форму записи и возвращает назад',
    (tester) async {
      final ServiceLocator locator = await buildTestLocator();
      await locator.get<PetRepository>().create(
        name: 'Рекс',
        breed: '',
        notes: '',
        emoji: '🐶',
      );

      await tester.pumpWidget(PetDiaryApp(locator: locator));
      await _settle(tester);
      await tester.tap(find.bySemanticsLabel('Аналитика').first);
      await _settle(tester);
      expect(find.text('За этот период данных нет'), findsOneWidget);

      final cta = find.widgetWithText(AppButton, 'Добавить запись');
      await tester.scrollUntilVisible(
        cta,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await _settle(tester);
      await tester.tap(cta);
      await _settle(tester);
      expect(find.text('Новая запись'), findsWidgets);

      await tester.binding.handlePopRoute();
      await _settle(tester);
      expect(find.text('За этот период данных нет'), findsOneWidget);

      await _dispose(tester, locator);
    },
  );
}
