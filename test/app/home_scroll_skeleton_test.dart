import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:petdiary/app/app.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';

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
    'блоки процедур на Главной не проваливаются в скелетон при скролле',
    (tester) async {
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final locator = await buildTestLocator();
      final petId = await locator.get<PetRepository>().create(
        name: 'Рекс',
        breed: '',
        weightGrams: 12000,
        notes: '',
        emoji: '🐶',
      );
      for (var i = 0; i < 5; i++) {
        await locator.get<DiaryEntryRepository>().create(
          petId: petId,
          kind: DiaryEntryKind.note,
          title: 'Запись $i',
          notes: '',
          occurredAt: DateTime.now(),
        );
      }
      final categoryId = await locator
          .get<ProcedureCategoryRepository>()
          .create(name: 'Груминг', iconKey: 'scissors');
      final today = LocalDate.fromDateTime(DateTime.now());
      final procedureId = await locator.get<ProcedureRepository>().create(
        ProcedureDraft(
          categoryId: categoryId,
          petId: petId,
          title: 'Груминг-тест',
          scheduleType: ProcedureScheduleType.daily,
          times: const [ClockTime(12, 0)],
          startDate: today,
        ),
      );
      final procedure = (await locator.get<ProcedureRepository>().findById(
        procedureId,
      ))!;
      await locator.get<ProcedureScheduler>().syncProcedure(
        procedure,
        notificationBody: 'Пора',
      );

      await tester.pumpWidget(PetDiaryApp(locator: locator));
      await _settle(tester);
      expect(find.text('Груминг-тест'), findsWidgets);
      expect(find.byType(AppSkeleton), findsNothing);

      // Уменьшаем вьюпорт после загрузки, чтобы блоки процедур ушли за
      // пределы кеша ListView и размонтировались при скролле вниз.
      tester.view.physicalSize = const Size(400, 400);
      tester.view.devicePixelRatio = 1;
      await _settle(tester);

      final scrollable = find.byType(Scrollable).first;
      await tester.drag(scrollable, const Offset(0, -3000));
      await _settle(tester);
      await tester.drag(scrollable, const Offset(0, 3000));
      await _settle(tester);

      await tester.scrollUntilVisible(
        find.text('Ближайшие процедуры'),
        100,
        scrollable: scrollable,
      );
      await _settle(tester);
      expect(find.byType(AppSkeleton), findsNothing);
      expect(find.text('Груминг-тест'), findsWidgets);
      expect(find.text('Ближайшие процедуры'), findsOneWidget);

      await _dispose(tester, locator);
    },
  );
}
