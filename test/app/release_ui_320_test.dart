import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:petdiary/app/app.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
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

void _useNarrowLargeText(WidgetTester tester, {double height = 640}) {
  tester.view.physicalSize = Size(320, height);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = 1.3;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
    tester.platformDispatcher.clearTextScaleFactorTestValue();
  });
}

void main() {
  testWidgets(
    'дневник на 320dp/1.3: период в диалоге вертикально, CTA сброса не под FAB',
    (tester) async {
      _useNarrowLargeText(tester, height: 923);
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
        kind: DiaryEntryKind.walk,
        title: 'Утренняя прогулка',
        notes: '',
        durationMinutes: 20,
        occurredAt: DateTime.now(),
      );

      await tester.pumpWidget(PetDiaryApp(locator: locator));
      await _settle(tester);
      await tester.tap(find.bySemanticsLabel('Дневник').first);
      await _settle(tester);
      await tester.tap(find.textContaining('Фильтры').first);
      await _settle(tester);
      expect(find.byType(AppPeriodField), findsOneWidget);
      await tester.tap(find.byType(AppPeriodField));
      await _settle(tester);

      final pickers = find.byType(AppDatePickerField);
      expect(pickers, findsNWidgets(2));
      final first = tester.getRect(pickers.at(0));
      final second = tester.getRect(pickers.at(1));
      expect(first.bottom, lessThanOrEqualTo(second.top));
      await tester.tap(find.text('Отмена'));
      await _settle(tester);

      final search = find.descendant(
        of: find.byType(AppSearchField),
        matching: find.byType(EditableText),
      );
      await tester.enterText(search, 'несуществующее');
      await _settle(tester);
      final searchField = tester.widget<EditableText>(search);
      expect(searchField.focusNode.hasFocus, isTrue);
      final resetLabel = find.text('Сбросить фильтры');
      expect(resetLabel, findsOneWidget);
      final cta = tester.getRect(
        find.ancestor(of: resetLabel, matching: find.byType(AppButton)),
      );
      final fab = tester.getRect(find.byType(AppFloatingActionButton));
      expect(cta.overlaps(fab), isFalse);
      expect(tester.takeException(), isNull);

      await _dispose(tester, locator);
    },
  );

  testWidgets('история кормления на 320dp/1.3: даты периода вертикально', (
    tester,
  ) async {
    _useNarrowLargeText(tester);
    final locator = await buildTestLocator();
    final petId = await locator.get<PetRepository>().create(
      name: 'Рекс',
      breed: '',
      weightGrams: 12000,
      notes: '',
      emoji: '🐶',
    );
    await locator.get<FeedingRepository>().save(
      petId: petId,
      foodKind: FeedingFoodKind.dry,
      brand: 'Корм',
      activityLevel: FeedingActivityLevel.normal,
      notes: '',
    );
    await locator.get<DiaryEntryRepository>().create(
      petId: petId,
      kind: DiaryEntryKind.feeding,
      title: 'Кормление',
      notes: '',
      amountGrams: 50,
      occurredAt: DateTime.now(),
    );

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    await tester.tap(find.bySemanticsLabel('Ещё').first);
    await _settle(tester);
    await tester.tap(find.text('Кормление'));
    await _settle(tester);
    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Вся история'),
      250,
      scrollable: scrollable,
    );
    await _settle(tester);
    await tester.tap(find.text('Вся история'));
    await _settle(tester);
    await tester.ensureVisible(find.text('Период'));
    await tester.pump();
    await tester.tap(find.text('Период'));
    await _settle(tester);

    final pickers = find.byType(AppDatePickerField);
    expect(pickers, findsNWidgets(2));
    expect(
      tester.getRect(pickers.at(0)).bottom,
      lessThanOrEqualTo(tester.getRect(pickers.at(1)).top),
    );
    expect(tester.takeException(), isNull);
    await _dispose(tester, locator);
  });

  testWidgets('история процедур здоровья открывает Дневник с фильтром', (
    tester,
  ) async {
    _useNarrowLargeText(tester);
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
      title: 'Вакцинация',
      notes: '',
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
      find.text('История здоровья'),
      250,
      scrollable: scrollable,
    );
    await _settle(tester);
    await tester.tap(find.text('История здоровья'));
    await _settle(tester);
    expect(find.text('История процедур здоровья'), findsWidgets);
    expect(find.text('Вакцинация'), findsOneWidget);
    expect(find.text('Прогулка'), findsNothing);
    await tester.tap(find.textContaining('Фильтры').first);
    await _settle(tester);
    expect(find.byType(AppPeriodField), findsOneWidget);
    expect(tester.takeException(), isNull);
    await _dispose(tester, locator);
  });

  testWidgets(
    'диалог периода на 411dp/1.3: пресеты не обрезаются, заголовок крупный',
    (tester) async {
      tester.view.physicalSize = const Size(411, 891);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });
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
        kind: DiaryEntryKind.walk,
        title: 'Утренняя прогулка',
        notes: '',
        occurredAt: DateTime.now(),
      );

      await tester.pumpWidget(PetDiaryApp(locator: locator));
      await _settle(tester);
      await tester.tap(find.bySemanticsLabel('Дневник').first);
      await _settle(tester);
      await tester.tap(find.textContaining('Фильтры').first);
      await _settle(tester);
      await tester.tap(find.byType(AppPeriodField));
      await _settle(tester);

      expect(find.text('Месяц'), findsOneWidget);
      expect(find.text('Год'), findsOneWidget);
      expect(find.text('Всё время'), findsOneWidget);
      expect(tester.takeException(), isNull);
      final month = tester.getRect(
        find.ancestor(of: find.text('Месяц'), matching: find.byType(AppButton)),
      );
      final year = tester.getRect(
        find.ancestor(of: find.text('Год'), matching: find.byType(AppButton)),
      );
      expect(month.bottom, lessThanOrEqualTo(year.top));

      await _dispose(tester, locator);
    },
  );

  testWidgets('Здоровье на 320dp/1.3: кнопка истории и записи не обрезаются', (
    tester,
  ) async {
    _useNarrowLargeText(tester, height: 923);
    final locator = await buildTestLocator();
    final petId = await locator.get<PetRepository>().create(
      name: 'Рекс',
      breed: '',
      weightGrams: 12000,
      notes: '',
      emoji: '🐶',
    );
    await locator.get<HealthRecordRepository>().create(
      petId: petId,
      kind: HealthRecordKind.vaccination,
      title: 'Прививка от бешенства',
      performedOn: const LocalDate(2026, 12, 1),
      nextDate: const LocalDate(2027, 1, 15),
    );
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
    expect(find.text('История здоровья'), findsOneWidget);
    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Прививки и обработки'),
      200,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(find.text('Прививка'), findsOneWidget);
    expect(find.text('Прививка от бешенства'), findsOneWidget);
    expect(find.textContaining('→'), findsWidgets);
    await tester.scrollUntilVisible(
      find.text('История веса'),
      200,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(find.text('Добавить взвешивание'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await _dispose(tester, locator);
  });
}
