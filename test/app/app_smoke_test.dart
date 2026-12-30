import 'package:flutter/widgets.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/app/app.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/service_locator.dart';

import 'test_app_locator.dart';

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _tapSave(WidgetTester tester) async {
  final save = find.widgetWithText(AppButton, 'Сохранить');
  final scrollable = find.byType(Scrollable).first;
  await tester.scrollUntilVisible(save, 300, scrollable: scrollable);
  // Долистываем до конца: плавающий нижний бар не должен перекрывать кнопку.
  await tester.drag(scrollable, const Offset(0, -400));
  await _settle(tester);
  await tester.tap(save);
  await _settle(tester);
}

Future<void> _dispose(WidgetTester tester, ServiceLocator locator) async {
  // Даём тостам (4 с) закрыться, чтобы не осталось pending timers.
  await tester.pump(const Duration(seconds: 5));
  await tester.pumpWidget(const SizedBox.shrink());
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  await locator.get<AppDatabase>().close();
}

void main() {
  testWidgets('приложение открывает все разделы нижнего бара', (tester) async {
    final ServiceLocator locator = await buildTestLocator();

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);
    expect(find.text('Дневник пока пуст'), findsOneWidget);

    for (final label in ['Дневник', 'Процедуры']) {
      await tester.tap(find.bySemanticsLabel(label).first);
      await _settle(tester);
    }
    await tester.tap(find.bySemanticsLabel('Здоровье').first);
    await _settle(tester);
    expect(find.text('Нет активного питомца'), findsOneWidget);
    for (final label in ['Аналитика', 'Ещё']) {
      await tester.tap(find.bySemanticsLabel(label).first);
      await _settle(tester);
    }
    expect(find.text('Настройки'), findsWidgets);

    await tester.tap(find.bySemanticsLabel('Главная').first);
    await _settle(tester);
    expect(find.text('Дневник пока пуст'), findsOneWidget);
    await _dispose(tester, locator);
  });

  testWidgets('создание питомца и записи дневника', (tester) async {
    final ServiceLocator locator = await buildTestLocator();

    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);

    await tester.tap(find.text('Добавить питомца'));
    await _settle(tester);
    await tester.enterText(find.byType(EditableText).first, 'Рекс');
    await _tapSave(tester);
    expect(find.text('Привет, Рекс!'), findsOneWidget);
    // Даём тосту о создании питомца закрыться, чтобы он не перекрывал
    // кнопку сохранения в следующей форме.
    await tester.pump(const Duration(seconds: 5));
    await _settle(tester);

    await tester.tap(find.bySemanticsLabel('Дневник').first);
    await _settle(tester);
    await tester.tap(find.byTooltip('Новая запись'));
    await _settle(tester);
    await _tapSave(tester);
    final entries = await locator.get<AppDatabase>().diaryDao.all();
    expect(entries, hasLength(1));
    expect(entries.single.title, 'Прогулка');
    expect(find.text('Прогулка'), findsWidgets);
    await _dispose(tester, locator);
  });
}
