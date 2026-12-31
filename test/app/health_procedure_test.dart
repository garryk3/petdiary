import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:petdiary/app/app.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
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
  await tester.scrollUntilVisible(target, 250, scrollable: scrollable);
  await tester.drag(scrollable, const Offset(0, -300));
  await _settle(tester);
  await tester.tap(target, warnIfMissed: false);
  await _settle(tester);
}

void main() {
  testWidgets(
    'из Здоровья создаётся процедура с лекарством и появляется в ближайших',
    (tester) async {
      final locator = await buildTestLocator();
      final petId = await locator.get<PetRepository>().create(
        name: 'Рекс',
        breed: '',
        weightGrams: 12000,
        notes: '',
        emoji: '🐶',
      );
      final medicineId = await locator.get<MedicineRepository>().create(
        name: 'Антигельминтик',
        description: 'Раз в 3 месяца',
      );

      await tester.pumpWidget(PetDiaryApp(locator: locator));
      await _settle(tester);
      await tester.tap(find.bySemanticsLabel('Здоровье').last);
      await _settle(tester);
      await tester.ensureVisible(
        find.widgetWithText(AppButton, 'Добавить процедуру'),
      );
      await tester.pump();
      await tester.tap(find.widgetWithText(AppButton, 'Добавить процедуру'));
      await _settle(tester);
      expect(find.text('Новая процедура'), findsWidgets);
      expect(find.text('Здоровье'), findsWidgets);
      final categorySelect = tester.widget<AppSelect<int>>(
        find.byWidgetPredicate(
          (widget) => widget is AppSelect<int> && widget.label == 'Категория',
        ),
      );
      expect(categorySelect.enabled, isFalse);
      expect(find.text('Подкатегория'), findsOneWidget);
      expect(
        find.text('Категория зафиксирована разделом «Здоровье»'),
        findsOneWidget,
      );

      // Пункт «Добавить новое» ведёт в список лекарств и возвращает назад.
      await tester.ensureVisible(find.text('Без лекарства'));
      await tester.pump();
      await tester.tap(find.text('Без лекарства'));
      await _settle(tester);
      expect(find.text('Добавить новое'), findsOneWidget);
      await tester.tap(find.text('Добавить новое'));
      await _settle(tester);
      expect(find.text('Лекарства'), findsWidgets);
      expect(find.text('Антигельминтик'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await _settle(tester);

      await tester.ensureVisible(find.text('Без лекарства'));
      await tester.pump();
      await tester.tap(find.text('Без лекарства'));
      await _settle(tester);
      await tester.tap(find.text('Антигельминтик').last);
      await _settle(tester);

      final titleField = find.byWidgetPredicate(
        (w) => w is AppTextField && w.label == 'Название',
      );
      await tester.scrollUntilVisible(
        titleField,
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.enterText(
        find.descendant(of: titleField, matching: find.byType(EditableText)),
        'Вакцинация',
      );
      await _settle(tester);
      await tester.scrollUntilVisible(
        find.text('Тип расписания'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await _settle(tester);
      expect(find.text('Один раз'), findsWidgets);
      await _tapScrolled(tester, find.widgetWithText(AppButton, 'Сохранить'));

      final procedures = await locator.get<AppDatabase>().proceduresDao.all();
      expect(procedures, hasLength(1));
      expect(procedures.single.title, 'Вакцинация');
      expect(procedures.single.petId, petId);
      expect(procedures.single.medicineId, medicineId);

      // Возвращаемся в Здоровье: процедура видна в «Ближайших» как запланированная.
      await tester.tap(find.bySemanticsLabel('Здоровье').last);
      await _settle(tester);
      expect(find.text('Вакцинация'), findsOneWidget);
      expect(find.textContaining('Запланировано'), findsWidgets);

      await _dispose(tester, locator);
    },
  );
}
