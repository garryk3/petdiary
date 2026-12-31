import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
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
  testWidgets(
    'Здоровье: ближайшие процедуры, аллергии и симптомы без лекарств/ветпаспорта',
    (tester) async {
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

      await tester.pumpWidget(PetDiaryApp(locator: locator));
      await _settle(tester);
      await tester.tap(find.bySemanticsLabel('Здоровье').last);
      await _settle(tester);

      expect(find.text('Ближайшие процедуры здоровья'), findsOneWidget);
      expect(
        find.text('На ближайшее время процедур здоровья нет'),
        findsOneWidget,
      );
      expect(find.text('Добавить процедуру'), findsOneWidget);
      expect(find.text('История процедур здоровья'), findsOneWidget);
      expect(find.text('Лекарства'), findsNothing);
      expect(find.text('Прививки и ветпаспорт'), findsNothing);
      expect(find.text('Антигистамин'), findsNothing);

      final scrollable = find.byType(Scrollable).first;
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
    },
  );
}
