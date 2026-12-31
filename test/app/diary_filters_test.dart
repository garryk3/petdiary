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
  testWidgets('дневник: поиск и фильтр периода скрывают лишние записи', (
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
    final now = DateTime.now();
    final diary = locator.get<DiaryEntryRepository>();
    await diary.create(
      petId: petId,
      kind: DiaryEntryKind.walk,
      title: 'Утренняя прогулка',
      notes: 'парк',
      occurredAt: now,
    );
    await diary.create(
      petId: petId,
      kind: DiaryEntryKind.feeding,
      title: 'Корм вечером',
      notes: 'утро',
      occurredAt: DateTime(now.year, now.month, now.day),
    );
    await diary.create(
      petId: petId,
      kind: DiaryEntryKind.medication,
      title: 'Таблетка',
      notes: '',
      occurredAt: now.subtract(const Duration(days: 40)),
    );

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    await tester.tap(find.bySemanticsLabel('Дневник').first);
    await _settle(tester);

    expect(find.text('Утренняя прогулка'), findsOneWidget);
    expect(find.text('Корм вечером'), findsOneWidget);
    expect(find.text('Таблетка'), findsOneWidget);
    expect(find.text('Все виды'), findsNothing);
    await tester.tap(find.text('Фильтры'));
    await _settle(tester);
    expect(find.text('Все виды'), findsOneWidget);

    final search = find.descendant(
      of: find.byType(AppSearchField),
      matching: find.byType(EditableText),
    );
    await tester.enterText(search, 'корм');
    await _settle(tester);
    expect(find.text('Корм вечером'), findsOneWidget);
    expect(find.text('Утренняя прогулка'), findsNothing);
    expect(find.text('Таблетка'), findsNothing);

    await tester.enterText(search, '');
    await _settle(tester);

    // Период выбирается компонентом AppPeriodField (пресеты + диапазон).
    await tester.tap(find.byType(AppPeriodField));
    await _settle(tester);
    expect(find.text('Месяц'), findsOneWidget);
    expect(find.text('Год'), findsOneWidget);
    expect(find.text('Всё время'), findsOneWidget);
    expect(find.text('С'), findsOneWidget);
    expect(find.text('По'), findsOneWidget);
    await tester.tap(find.text('Месяц'));
    await _settle(tester);
    expect(find.text('Утренняя прогулка'), findsOneWidget);
    expect(find.text('Корм вечером'), findsOneWidget);
    expect(find.text('Таблетка'), findsNothing);

    await tester.tap(find.byType(AppPeriodField));
    await _settle(tester);
    await tester.tap(find.text('Всё время'));
    await _settle(tester);
    expect(find.text('Утренняя прогулка'), findsOneWidget);
    expect(find.text('Корм вечером'), findsOneWidget);
    expect(find.text('Таблетка'), findsOneWidget);

    await _dispose(tester, locator);
  });
}
