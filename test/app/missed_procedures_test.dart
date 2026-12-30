import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:petdiary/app/app.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';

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
  testWidgets('блок пропущенных процедур скрыт, если пропусков нет', (
    tester,
  ) async {
    final locator = await buildTestLocator();
    await locator.get<PetRepository>().create(
      name: 'Рекс',
      breed: '',
      weightGrams: 12000,
      notes: '',
      emoji: '🐶',
    );
    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    expect(find.text('Пропущенные процедуры'), findsNothing);
    await _dispose(tester, locator);
  });

  testWidgets('вчерашняя невыполненная процедура — в блоке, можно пропустить', (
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
    final categoryId = await locator.get<ProcedureCategoryRepository>().create(
      name: 'Груминг',
      iconKey: 'scissors',
    );
    final today = LocalDate.fromDateTime(DateTime.now());
    final yesterday = today.addDays(-1);
    final procedureId = await locator.get<ProcedureRepository>().create(
      ProcedureDraft(
        categoryId: categoryId,
        petId: petId,
        title: 'Вчерашний груминг',
        scheduleType: ProcedureScheduleType.daily,
        times: const [ClockTime(10, 0)],
        startDate: yesterday,
        endDate: yesterday,
      ),
    );
    final checkupId = await locator.get<ProcedureRepository>().create(
      ProcedureDraft(
        categoryId: categoryId,
        petId: petId,
        title: 'Вчерашний осмотр',
        scheduleType: ProcedureScheduleType.daily,
        times: const [ClockTime(9, 0)],
        startDate: yesterday,
        endDate: yesterday,
      ),
    );
    final occurrences = locator.get<ProcedureOccurrenceRepository>();
    await occurrences.insertIfAbsent(
      procedureId: procedureId,
      scheduledAt: DateTime(
        yesterday.year,
        yesterday.month,
        yesterday.day,
        10,
      ).toUtc(),
      dueDate: yesterday,
      slotIndex: 0,
    );
    await occurrences.insertIfAbsent(
      procedureId: checkupId,
      scheduledAt: DateTime(
        yesterday.year,
        yesterday.month,
        yesterday.day,
        9,
      ).toUtc(),
      dueDate: yesterday,
      slotIndex: 0,
    );

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Пропущенные процедуры'),
      200,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(find.text('Пропущенные процедуры'), findsOneWidget);
    expect(find.text('Вчерашний груминг'), findsOneWidget);
    expect(find.text('Вчерашний осмотр'), findsOneWidget);
    expect(find.byTooltip('Пропустить'), findsNWidgets(2));
    expect(find.byTooltip('Отметить выполненной'), findsNWidgets(2));

    final doneButton = find.byWidgetPredicate(
      (w) => w is AppIconButton && w.tooltip == 'Отметить выполненной',
    );
    await tester.tap(doneButton.first);
    await _settle(tester);
    final doneRows = await occurrences.forProcedure(procedureId);
    expect(doneRows.single.status.name, 'done');
    expect(find.text('Вчерашний осмотр'), findsOneWidget);

    final skipButton = find.byWidgetPredicate(
      (w) => w is AppIconButton && w.tooltip == 'Пропустить',
    );
    await tester.tap(skipButton.first);
    await _settle(tester);
    expect(find.text('Пропущенные процедуры'), findsNothing);
    final skippedRows = await occurrences.forProcedure(checkupId);
    expect(skippedRows.single.status.name, 'skipped');

    await _dispose(tester, locator);
  });
}
