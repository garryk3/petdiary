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

void main() {
  testWidgets('справочник лекарств в настройках: добавление и редактирование', (
    tester,
  ) async {
    final locator = await buildTestLocator();
    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    await tester.tap(find.bySemanticsLabel('Ещё').first);
    await _settle(tester);
    await tester.tap(find.text('Настройки'));
    await _settle(tester);

    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Лекарства'),
      200,
      scrollable: scrollable,
    );
    await _settle(tester);
    await tester.tap(find.text('Лекарства'));
    await _settle(tester);
    expect(find.text('Лекарств нет'), findsOneWidget);

    await tester.tap(find.text('Новое лекарство'));
    await _settle(tester);
    final inputs = find.byType(EditableText);
    await tester.enterText(inputs.at(0), 'Антигельминтик');
    await tester.enterText(inputs.at(1), 'Раз в 3 месяца');
    await tester.tap(find.text('Сохранить'));
    await _settle(tester);

    expect(find.text('Антигельминтик'), findsOneWidget);
    expect(find.text('Раз в 3 месяца'), findsOneWidget);
    final saved = (await locator.get<MedicineRepository>().getAll()).single;
    expect(saved.name, 'Антигельминтик');

    await tester.tap(find.text('Антигельминтик'));
    await _settle(tester);
    await tester.enterText(find.byType(EditableText).at(1), 'Раз в 6 месяцев');
    await tester.tap(find.text('Сохранить'));
    await _settle(tester);
    expect(find.text('Раз в 6 месяцев'), findsOneWidget);

    await _dispose(tester, locator);
  });

  testWidgets('запись дневника «лекарство» выбирает лекарство из справочника', (
    tester,
  ) async {
    final locator = await buildTestLocator();
    final petId = await locator.get<PetRepository>().create(
      name: 'Рекс',
      breed: '',
      weightGrams: 12000,
      notes: '',
      emoji: '🐶',
    );
    final medicineId = await locator.get<MedicineRepository>().create(
      name: 'Антигистамин',
      description: '2 раза в день',
    );

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    await tester.tap(find.bySemanticsLabel('Дневник').first);
    await _settle(tester);
    await tester.tap(find.byTooltip('Новая запись'));
    await _settle(tester);

    // Меняем вид записи на «Лекарство».
    await tester.tap(find.text('Прогулка').first);
    await _settle(tester);
    await tester.tap(find.text('Лекарство').last);
    await _settle(tester);
    expect(find.text('Без лекарства'), findsOneWidget);

    await tester.tap(find.text('Без лекарства'));
    await _settle(tester);
    await tester.tap(find.text('Антигистамин').last);
    await _settle(tester);

    final save = find.widgetWithText(AppButton, 'Сохранить');
    await tester.scrollUntilVisible(
      save,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
    await _settle(tester);
    await tester.tap(save);
    await _settle(tester);
    final entry = await locator.get<AppDatabase>().diaryDao.all();
    expect(entry.single.kind, 'medication');
    expect(entry.single.petId, petId);
    expect(entry.single.medicineId, medicineId);
    expect(find.textContaining('Антигистамин'), findsWidgets);

    await _dispose(tester, locator);
  });
}
