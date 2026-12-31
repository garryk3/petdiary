# docs/REPO_CONTEXT.md — контекст репозитория для субагентов

Прочитайте этот файл в начале прогона. Пути не угадывать.

## Каркас и пути

- Git-корень = Flutter-пакет (`pubspec.yaml`, `lib/`, `test/`, `integration_test/`). Все `flutter`/`dart` команды — из корня.
- `lib/main.dart` → `lib/app/` (`ShadcnApp.router`, темы, ru-локаль), `lib/app/router.dart` (go_router + `StatefulShellRoute`), `lib/app/routes.dart`, `lib/app/shell_screen.dart` (плавающий `AppNavigationBar`, история веток), `lib/app/app_restart.dart` (перезапуск после импорта БД), `lib/app/theme/` (только app-токены: `AppBrandTheme.palette`, `appThemeModeOf`, `AppSplashTheme`).
- `lib/core/`: `database/` (Drift: таблицы `pets`, `diary_entries`, `reminders`, `notifications`, `app_settings`; DAO), `di/` (manual DI: `ServiceLocator`, `registerCoreServices`), `domain/local_date.dart`, `notifications/` (`SystemNotificationService`, `BatteryOptimizationGateway`, лог), `presentation/` (даты, подписи), `features/<feature>/{domain,data,logic,ui}` — `pets`, `diary`, `procedures`, `home`, `analytics`, `notifications`, `backup`, `settings`, `app_info`.
- Дизайн-система — **только `glfuikit`** (`package:glfuikit/glfuikit.dart`; pub-зависимость `glfuikit: ^0.4.0`, исходный `garryk3/flutter-uikit`). Контракты — `docs/design/README.md`. Новый UI собирается только из компонентов `App*` (`AppScaffold`, `AppText`, `AppButton`, `AppSection`/`AppCard`, `AppListTile`, `AppDialog`/`showAppDialog`, `AppTextField`, `AppSelect`, `AppSwitch`, `AppFormSection`, `AppEmptyState`, `AppErrorState`, `AppSkeleton`, `AppFloatingActionButton`, `AppNavigationBar`, `AppPeriodField`/`AppDateRange`, `AppCollapsibleFilterPanel`, `AppScrollAwareSection`, `AppListCard`, `AppInlineMessage`, `AppSkeletonList` и т.д.). Тема — `AppThemePalette.cheerful` через `AppBrandTheme.palette` и `AppThemePaletteScope`; цвета читать через `AppTheme.of(context).colorScheme`/`textTheme`, отступы — `AppSpacing`, радиусы — `AppRadii`.
- Импорты вне `lib/app/theme/`: `package:flutter/widgets.dart`/`package:flutter/services.dart` (базовые типы), `package:glfuikit/glfuikit.dart` (дизайн-система); `package:shadcn_flutter/shadcn_flutter.dart` в feature UI только для `LucideIcons.*` (алиас `shadcn`), не для сырых виджетов. Запрещены `Text`, `Icon`, `Container`, `Card`, `Scaffold`, `AppBar`, `ListView`, `GridView`, `Image`, `TextField`, `ElevatedButton`, `TextButton`, `OutlinedButton`, `Colors.*`, `Color(...)`, `InkWell`, `GestureDetector` вне `glfuikit`/`lib/app/theme` (`restrict_raw_flutter`, гейт `dart analyze lib --fatal-infos`).
- Видимые строки — только через `lib/l10n/app_ru.arb` (`AppLocalizations.of(context)`), не «голые» строки. Делегаты — `AppLocalizations.delegate` и `AppUIKitStringsDelegate`.
- Generated-код коммитится: Drift `*.g.dart` (`dart run build_runner build`), l10n `lib/l10n/app_localizations*.dart` (`flutter gen-l10n`).

## Трекеры

- `PLAN.md` — «Индекс этапов» + текущий этап. **Читать только секцию задачи**: `grep -n -E '^### NN\.' PLAN.md` → `sed -n 'A,Bp'`.
- `TEST_PLAN.md` — накопительный ручной тест-план, ведёт `android-tester`; `TC-<NNN>`, статусы `PASS`/`FAIL`/`SKIP`/`BLOCKED`, даты `YYYY-MM-DD`.
- `TASKS.md` — входной ящик пользователя; протокол — `AGENTS.md`/`docs/AGENTS_DETAILS.md`.
- `docs/PROJECT.md` — стабильный техконтекст; `docs/architecture/` — контракты (backup/update, уведомления, навигация, данные).

## Правила стиля и архитектуры

- State: `signals`/`signals_flutter`, `ChangeNotifier`, `ValueNotifier`. **Запрещены Riverpod/Bloc/GetX.** MVVM, manual DI (зависимости через конструктор; ViewModel-фабрики в DI/router).
- Domain не импортирует Flutter/Drift/signals; data не импортирует UI/l10n; UI не импортирует Drift/DAO напрямую; feature A.ui не импортирует feature B.ui.
- Тесты зеркалят `lib/` под `test/`; DB-тесты — `AppDatabase(executor: NativeDatabase.memory())`. В widget-тестах `PetDiaryApp` после теста размонтировать (`pumpWidget(SizedBox.shrink())`), дать завершиться cancellations/тостам и закрыть `AppDatabase` (см. `test/app/app_smoke_test.dart`).
- `SystemNotificationService` тестируется через `mocktail` (mock `FlutterLocalNotificationsPlugin` / `AndroidFlutterLocalNotificationsPlugin`) с инъекцией `now`/`localTimezoneName`; на не-Android `initialize`/`schedule` — no-op.

## Субагенты (`.agents/agents/`)

- Ревью запускается **один раз на релиз, в релизной ветке** `release/<version>` (до слияния в `main`), по релизному диффу; generated-файлы вне области ревью.
- `task-reviewer` — ревью релизного диффа (вердикт SHIP / SHIP WITH FIXES / DO NOT SHIP).
- `design-reviewer` — ревью UI по `DESIGN.md` (вердикт APPROVE / APPROVE WITH FIXES / REDESIGN REQUIRED).
- `plan-review` — проверка `PLAN.md` перед релизом.
- `release-manager` — публикация релизов (слияние `release/<version>` → `main`, версия, теги `v*`), сжатие `PLAN.md`.
- `android-tester` — ручной QA в Android-эмуляторе, ведёт `TEST_PLAN.md`.

Полные протоколы запуска — `AGENTS.md` и `docs/AGENTS_DETAILS.md`.
