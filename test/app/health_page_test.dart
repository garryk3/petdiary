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
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';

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
      for (final record in [
        (HealthRecordKind.vaccination, 'Прививка от бешенства', true),
        (HealthRecordKind.deworming, 'Глистогонка', false),
        (HealthRecordKind.parasite, 'Капли от клещей', false),
        (HealthRecordKind.checkup, 'Осмотр врача', false),
      ]) {
        await locator.get<HealthRecordRepository>().create(
          petId: petId,
          kind: record.$1,
          title: record.$2,
          performedOn: const LocalDate(2026, 12, 1),
          nextDate: record.$3 ? const LocalDate(2027, 1, 15) : null,
        );
      }
      await locator.get<WeightRepository>().create(
        petId: petId,
        measuredOn: const LocalDate(2026, 12, 20),
        weightGrams: 12500,
        note: '',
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
      expect(find.text('История здоровья'), findsOneWidget);
      expect(find.text('Лекарства'), findsNothing);
      expect(find.text('Прививки и ветпаспорт'), findsNothing);
      expect(find.text('Антигистамин'), findsNothing);

      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('Прививки и обработки'),
        250,
        scrollable: scrollable,
      );
      await _settle(tester);
      expect(find.text('Прививки и обработки'), findsOneWidget);
      expect(find.text('Прививка'), findsOneWidget);
      expect(find.text('Дегельминтизация'), findsOneWidget);
      expect(find.text('Обработка от блох и клещей'), findsOneWidget);
      expect(find.text('Осмотр'), findsOneWidget);
      expect(find.text('Прививка от бешенства'), findsOneWidget);
      expect(find.text('Дегельминтизация'), findsOneWidget);
      expect(find.text('Глистогонка'), findsOneWidget);
      expect(find.text('Капли от клещей'), findsOneWidget);
      expect(find.text('Осмотр врача'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('История веса'),
        250,
        scrollable: scrollable,
      );
      await _settle(tester);
      expect(find.text('История веса'), findsOneWidget);
      expect(find.text('12.5 кг'), findsWidgets);
      expect(find.text('Добавить взвешивание'), findsOneWidget);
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
