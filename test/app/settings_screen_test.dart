import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/app/app.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/features/settings/domain/display_settings_repository.dart';

import 'test_app_locator.dart';

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  testWidgets('настройки показывают тему, уведомления, backup и обновления', (
    tester,
  ) async {
    final ServiceLocator locator = await buildTestLocator();
    await tester.pumpWidget(PetDiaryApp(locator: locator));
    await _settle(tester);

    await tester.tap(find.bySemanticsLabel('Ещё').first);
    await _settle(tester);
    await tester.tap(find.text('Настройки'));
    await _settle(tester);

    expect(find.text('Питомцы'), findsWidgets);
    expect(find.text('Отображение'), findsOneWidget);
    expect(find.text('Пропускать видеозаставку'), findsOneWidget);
    expect(find.text('Уведомления'), findsOneWidget);

    await tester.tap(find.text('Пропускать видеозаставку'));
    await _settle(tester);
    final settings = locator.get<DisplaySettingsRepository>();
    expect(await settings.getSkipSplashVideo(), isTrue);

    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Беззвучные напоминания'),
      250,
      scrollable: scrollable,
    );
    await _settle(tester);
    await tester.tap(find.text('Беззвучные напоминания'));
    await _settle(tester);
    expect(await settings.getSilentReminders(), isTrue);
    await tester.scrollUntilVisible(
      find.text('Резервная копия'),
      300,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(find.text('Резервная копия'), findsOneWidget);
    expect(find.text('Поделиться'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('О приложении и обновлениях'),
      300,
      scrollable: scrollable,
    );
    await _settle(tester);
    expect(find.text('О приложении и обновлениях'), findsOneWidget);
    expect(find.text('Проверить обновления'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    await locator.get<AppDatabase>().close();
  });
}
