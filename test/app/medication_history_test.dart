import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:petdiary/app/app.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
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
  testWidgets('страница Здоровье открывает историю лекарств с фильтром дат', (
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
      description: '',
    );
    await locator.get<DiaryEntryRepository>().create(
      petId: petId,
      kind: DiaryEntryKind.medication,
      title: 'Приём',
      notes: 'утро',
      medicineId: medicineId,
      occurredAt: DateTime.now(),
    );

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    await tester.tap(find.bySemanticsLabel('Ещё').first);
    await _settle(tester);
    await tester.tap(find.text('Здоровье'));
    await _settle(tester);

    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Вся история'),
      250,
      scrollable: scrollable,
    );
    await _settle(tester);
    await tester.tap(find.text('Вся история'));
    await _settle(tester);

    expect(find.text('История лекарств'), findsOneWidget);
    expect(find.text('Антигистамин'), findsOneWidget);
    expect(find.textContaining('утро'), findsOneWidget);

    await tester.tap(find.text('Период'));
    await _settle(tester);
    expect(find.byType(AppDatePickerField), findsNWidgets(2));
    expect(find.text('Всё время'), findsWidgets);

    await tester.tap(find.text('Всё время').first);
    await _settle(tester);
    expect(find.text('Антигистамин'), findsOneWidget);

    await _dispose(tester, locator);
  });
}
