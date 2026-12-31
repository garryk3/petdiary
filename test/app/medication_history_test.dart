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
  testWidgets('история процедур здоровья открывается из Здоровья в Дневнике', (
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
      procedureId: 1,
      occurredAt: DateTime.now(),
    );
    await locator.get<DiaryEntryRepository>().create(
      petId: petId,
      kind: DiaryEntryKind.walk,
      title: 'Прогулка',
      notes: '',
      occurredAt: DateTime.now(),
    );

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    await tester.tap(find.bySemanticsLabel('Здоровье').last);
    await _settle(tester);

    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('История процедур здоровья'),
      250,
      scrollable: scrollable,
    );
    await _settle(tester);
    await tester.tap(find.text('История процедур здоровья'));
    await _settle(tester);

    expect(find.text('Дневник'), findsWidgets);
    expect(find.text('Приём'), findsOneWidget);
    expect(find.text('Прогулка'), findsNothing);

    await tester.tap(find.textContaining('Фильтры').first);
    await _settle(tester);
    expect(find.byType(AppPeriodField), findsOneWidget);
    await tester.tap(find.byType(AppPeriodField));
    await _settle(tester);
    expect(find.text('Всё время'), findsOneWidget);
    await tester.tap(find.text('Всё время').first);
    await _settle(tester);
    expect(find.text('Приём'), findsOneWidget);

    await _dispose(tester, locator);
  });
}
