import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/app/app.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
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
  testWidgets('страница Здоровье показывает блоки активного питомца', (
    tester,
  ) async {
    final locator = await buildTestLocator();
    final petId = await locator.get<PetRepository>().create(
      name: 'Рекс',
      breed: '',
      weightGrams: 12000,
      notes: '',
      emoji: '🐶',
      allergies: 'Курица',
      chronicDiseases: 'Диабет',
    );
    final medicineId = await locator.get<MedicineRepository>().create(
      name: 'Антигистамин',
      description: '2 раза в день',
    );
    await locator.get<DiaryEntryRepository>().create(
      petId: petId,
      kind: DiaryEntryKind.medication,
      title: 'Приём',
      notes: 'утро',
      medicineId: medicineId,
      occurredAt: DateTime.now(),
    );
    await locator.get<DiaryEntryRepository>().create(
      petId: petId,
      kind: DiaryEntryKind.symptom,
      title: 'Кашель',
      notes: '',
      occurredAt: DateTime.now(),
    );
    await locator.get<HealthRecordRepository>().create(
      petId: petId,
      kind: HealthRecordKind.vaccination,
      title: 'Прививка от бешенства',
      performedOn: LocalDate.fromDateTime(DateTime.now()),
      nextDate: LocalDate.fromDateTime(
        DateTime.now().add(const Duration(days: 10)),
      ),
    );

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    await tester.tap(find.bySemanticsLabel('Ещё').first);
    await _settle(tester);
    expect(find.text('Здоровье'), findsOneWidget);
    await tester.tap(find.text('Здоровье'));
    await _settle(tester);

    expect(find.text('Ближайшие процедуры здоровья'), findsOneWidget);
    expect(
      find.text('На ближайшее время процедур здоровья нет'),
      findsOneWidget,
    );

    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Антигистамин'),
      250,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(find.text('Антигистамин'), findsOneWidget);
    expect(find.text('Добавить лекарство'), findsOneWidget);
    expect(find.text('Вся история'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Прививка от бешенства'),
      250,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(find.text('Прививка от бешенства'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Курица'),
      250,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(find.text('Курица'), findsOneWidget);
    expect(find.text('Диабет'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Кашель'),
      250,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(find.text('Кашель'), findsOneWidget);

    await _dispose(tester, locator);
  });
}
