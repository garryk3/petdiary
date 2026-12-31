import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glfuikit/glfuikit.dart';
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
    'история процедур здоровья из Здоровья снова открывается с фильтром',
    (tester) async {
      final locator = await buildTestLocator();
      final petId = await locator.get<PetRepository>().create(
        name: 'Рекс',
        breed: '',
        weightGrams: 12000,
        notes: '',
        emoji: '🐶',
      );
      await locator.get<DiaryEntryRepository>().create(
        petId: petId,
        kind: DiaryEntryKind.vet,
        title: 'Приём',
        notes: 'утро',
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

      Future<void> openHistory() async {
        final scrollable = find.byType(Scrollable).first;
        await tester.scrollUntilVisible(
          find.text('История процедур здоровья'),
          250,
          scrollable: scrollable,
        );
        await _settle(tester);
        await tester.tap(find.text('История процедур здоровья'));
        await _settle(tester);
      }

      await openHistory();

      expect(find.text('История процедур здоровья'), findsWidgets);
      expect(find.text('Приём'), findsOneWidget);
      expect(find.text('Прогулка'), findsNothing);

      // Тап по записи открывает форму редактирования, а не пустой экран.
      await tester.tap(find.text('Приём'));
      await _settle(tester);
      expect(find.text('Редактировать запись'), findsWidgets);
      expect(
        tester
            .widgetList<EditableText>(find.byType(EditableText))
            .any((field) => field.controller.text == 'Приём'),
        isTrue,
      );
      await tester.binding.handlePopRoute();
      await _settle(tester);
      expect(find.text('История процедур здоровья'), findsWidgets);

      // Отключаем фильтр «Процедуры здоровья» и возвращаемся в Здоровье.
      await tester.tap(find.textContaining('Фильтры').first);
      await _settle(tester);
      await tester.tap(find.text('Процедуры здоровья'));
      await _settle(tester);
      expect(find.text('Прогулка'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await _settle(tester);

      // Повторный переход снова открывает историю с включённым фильтром.
      await openHistory();
      expect(find.text('Приём'), findsOneWidget);
      expect(find.text('Прогулка'), findsNothing);
      expect(find.textContaining('Фильтры (1)'), findsOneWidget);

      await tester.tap(find.textContaining('Фильтры (1)').first);
      await _settle(tester);
      expect(find.text('Вид записи'), findsNothing);
      expect(find.byType(AppPeriodField), findsOneWidget);
      await tester.tap(find.byType(AppPeriodField));
      await _settle(tester);
      expect(find.text('Всё время'), findsOneWidget);
      await tester.tap(find.text('Всё время').first);
      await _settle(tester);
      expect(find.text('Приём'), findsOneWidget);

      // Возврат в Здоровье и переход по нижней иконке «Дневник» ведёт в Дневник.
      await tester.binding.handlePopRoute();
      await _settle(tester);
      await tester.tap(find.bySemanticsLabel('Дневник').first);
      await _settle(tester);
      expect(find.text('История процедур здоровья'), findsNothing);
      await tester.tap(find.textContaining('Фильтры').first);
      await _settle(tester);
      expect(find.text('Вид записи'), findsOneWidget);

      await _dispose(tester, locator);
    },
  );
}
