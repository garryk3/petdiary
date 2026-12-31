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
  testWidgets('график веса показывается при трёх взвешиваниях вне периода', (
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
    final today = DateTime.now();
    for (final entry in [
      (DateTime(today.year, today.month, today.day - 60), 12000),
      (DateTime(today.year, today.month, today.day - 40), 12100),
      (DateTime(today.year, today.month, today.day - 20), 12200),
    ]) {
      await locator.get<WeightRepository>().create(
        petId: petId,
        measuredOn: LocalDate.fromDateTime(entry.$1),
        weightGrams: entry.$2,
        note: '',
      );
    }

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    await tester.tap(find.bySemanticsLabel('Аналитика').first);
    await _settle(tester);

    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.byType(AppChartFrame),
      300,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(
      find.text('Нужно минимум 2 взвешивания, чтобы построить график'),
      findsNothing,
    );
    expect(find.byType(AppChartFrame), findsOneWidget);
    expect(find.byType(AppLineChart), findsOneWidget);
    final chart = tester.widget<AppLineChart>(find.byType(AppLineChart));
    expect(chart.minY, 12.0);
    expect(chart.maxY, 12.2);
    expect(chart.minY! > 0, isTrue);
    expect(
      find.text('За выбранный период мало взвешиваний — показана вся история'),
      findsOneWidget,
    );
    expect(find.text('по дням'), findsOneWidget);

    await _dispose(tester, locator);
  });

  testWidgets('аналитика: графики динамики прогулок и кормления', (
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
    final today = DateTime.now();
    final diary = locator.get<DiaryEntryRepository>();
    for (final item in [
      (DateTime(today.year, today.month, today.day - 2, 9), 20, 120),
      (DateTime(today.year, today.month, today.day - 1, 9), 35, 150),
    ]) {
      await diary.create(
        petId: petId,
        kind: DiaryEntryKind.walk,
        title: 'Прогулка',
        notes: '',
        durationMinutes: item.$2,
        occurredAt: item.$1,
      );
      await diary.create(
        petId: petId,
        kind: DiaryEntryKind.feeding,
        title: 'Кормление',
        notes: '',
        amountGrams: item.$3,
        occurredAt: item.$1,
      );
    }

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    await tester.tap(find.bySemanticsLabel('Аналитика').first);
    await _settle(tester);

    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Время прогулок'),
      300,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(find.text('По типам'), findsNothing);
    expect(find.text('Время прогулок'), findsOneWidget);
    expect(find.text('Кормление'), findsWidgets);
    expect(find.byType(AppChartFrame), findsNWidgets(2));
    final charts = tester.widgetList<AppLineChart>(find.byType(AppLineChart));
    expect(charts, hasLength(2));

    await _dispose(tester, locator);
  });
}
