import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/app/app.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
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
    'кормление: сводка за 3 месяца и отдельная история с пагинацией 20',
    (tester) async {
      final locator = await buildTestLocator();
      final petId = await locator.get<PetRepository>().create(
        name: 'Рекс',
        breed: '',
        weightGrams: 12000,
        notes: '',
        emoji: '🐶',
      );
      final diary = locator.get<DiaryEntryRepository>();
      final now = DateTime.now();
      for (var i = 0; i < 25; i++) {
        await diary.create(
          petId: petId,
          kind: DiaryEntryKind.feeding,
          title: 'Кормление $i',
          notes: '',
          amountGrams: 50,
          occurredAt: now.subtract(Duration(minutes: i)),
        );
      }

      await tester.pumpWidget(PetDiaryApp(locator: locator));
      await _settle(tester);
      await tester.tap(find.bySemanticsLabel('Ещё').first);
      await _settle(tester);
      await tester.tap(find.text('Кормление'));
      await _settle(tester);

      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('Вся история'),
        300,
        scrollable: scrollable,
      );
      await _settle(tester);
      expect(find.text('В среднем в день'), findsOneWidget);

      await tester.tap(find.text('Вся история'));
      await _settle(tester);
      expect(find.text('История кормлений'), findsOneWidget);
      expect(find.text('За всё время: 1250 г'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Показать ещё'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await _settle(tester);
      expect(find.text('Показать ещё'), findsOneWidget);
      await tester.tap(find.text('Показать ещё'));
      await _settle(tester);
      expect(find.text('Показать ещё'), findsNothing);

      await _dispose(tester, locator);
    },
  );
}
