# PLAN.md — PetDiary

Живой трекер разработки. Завершённые этапы архивирует `release-manager` после релиза;
нумерация задач и ссылки на контракты сохраняются.

## Как выполнять задачу

1. Найти только свою секцию (`grep -n -E '^### NN\.' PLAN.md`), прочитать указанные
   архитектурные документы и `Files`. Не переписывать чужие контракты.
2. Сначала написать failing test и убедиться в причине падения, затем реализовать
   минимальный объём до pass.
3. Все UI-строки — `lib/l10n/app_ru.arb`; UI — только `glfuikit` + `lib/app/theme/`
   (гейт `restrict_raw_flutter`). Domain не импортирует Flutter/Drift/signals;
   ViewModel получает зависимости конструктором.
4. Общий DoD: format; `flutter analyze --fatal-infos`; `dart analyze lib --fatal-infos`;
   `flutter test`; `flutter build apk --release`; generated файлы проверены;
   `git diff --check`; статус задачи `[x]` + дата до PR. Ревью — один раз на релиз по
   диффу `origin/main...release/<version>`: `task-reviewer`, при UI — `design-reviewer`;
   `DO NOT SHIP`/`REDESIGN REQUIRED` блокирует.
5. Каждая задача — ветка `task/<NN.NN>-<slug>` из `release/<version>` (PR в
   `release/<version>`), sync только `git merge origin/release/<version>`.
   **Перед PR исполнитель обязан отдельно спросить владельца, запускать ли
   `flutter test integration_test -d linux`.**

## Индекс этапов

| Этап | Название | Задачи | Статус | Дата |
|---|---|---|---|---|
| 1 | Каркас PetDiary, процессы, тема glfuikit, дневник, backup/update/уведомления | 1.1–1.9 | ✅ | 2026-12-29 |
| 2 | Интеграционный e2e и Android QA (по требованию владельца) | 2.1–2.2 | ⏳ | — |

### 1.1 Процессы разработки и документация — [x] 2026-12-29

- **Суть:** перенести и адаптировать процессные практики FinanseApp: `AGENTS.md`,
  `.agents/rules/FLUTTER.md`, `.agents/skills/`, `.agents/agents/*` (task-reviewer,
  design-reviewer, plan-review, release-manager, android-tester), симлинки
  `.opencode/agents/`, `opencode.json`, `PLAN.md`/`PLAN_ARCHIVE.md`/`TASKS.md`/
  `TEST_PLAN.md`, `docs/AGENTS_DETAILS.md`, `docs/REPO_CONTEXT.md`, `docs/PROJECT.md`,
  `docs/architecture/*`, `DESIGN.md`, `PRODUCT.md`, `vendor/restrict_raw_flutter`,
  `analysis_options.yaml`, CI/release workflows. Тексты адаптированы под PetDiary
  (домен, `com.example.petdiary`, `garryk3/petdiary`, палитра `cheerful`).
- **Тесты:** `dart analyze lib --fatal-infos` + grep-гарды проходят; документация
  соответствует фактическим путям/маршрутам.

### 1.2 «Весёлая» тема в glfuikit и подключение — [x] 2026-12-29

- **Суть:** расширить `glfuikit` (пакет `garryk3/flutter-uikit`, опубликовано 0.3.0) палитрой
  `AppThemePalette.cheerful` + `AppThemePaletteScope`; светлая/тёмная тёплые схемы
  (кремовые поверхности, коралловый primary, бирюзовый secondary, ягодный tertiary),
  обновить `AppShadcnTheme.light/dark(palette:)`, `AppColorScheme.fromShadcn`,
  `AppThemeTokens`, `AppShadcnLocalTheme`; тест контраста WCAG AA для обеих тем;
  PetDiary подключает pub-зависимость `glfuikit: ^0.3.0` и `AppBrandTheme.palette`.
- **Файлы:** `pubspec.yaml`, `lib/app/theme/brand_theme.dart`, `lib/app/app.dart`.
- **Тесты:** тесты пакета `glfuikit 0.3.0` (палитра `cheerful`).

### 1.3 Домен, Drift-БД и репозитории — [x] 2026-12-29

- **Суть:** таблицы `pets`, `diary_entries`, `reminders`, `notifications`, `app_settings`;
  `LocalDate` + конвертеры; DAO; репозитории питомцев (каскадное удаление), дневника,
  напоминаний, ленты уведомлений; настройки темы; `application_id = PDRY`, schema v1;
  generated Drift + schema dump.
- **Тесты:** `flutter test` (backup/DB/notifications/update), `dart analyze lib --fatal-infos`.

### 1.4 Навигация, главная, дневник, питомцы, напоминания, аналитика, «Ещё» — [x] 2026-12-29

- **Суть:** `go_router` + `StatefulShellRoute` на 6 веток, `ShellScreen` с плавающим
  `AppNavigationBar`, историей веток и back-scope (как FinanseApp); экраны и ViewModels:
  Главная (приветствие, сводка дня, напоминания, последние записи, колокольчик), Дневник
  (лента/фильтр/форма), Питомцы (карточки/форма/каскадное удаление), Напоминания
  (список/тумблер/форма дней недели), Аналитика (периоды/метрики/разбивки), «Ещё» →
  Настройки/О приложении; NotFound; все строки в `app_ru.arb`.
- **Тесты:** `test/app/app_smoke_test.dart`, `test/app/settings_screen_test.dart`.

### 1.5 Резервная копия и восстановление — [x] 2026-12-29

- **Суть:** перенос из FinanseApp: `BackupService`/`BackupViewModel`/`LocalDatabaseBackupService`
  (`VACUUM INTO`, validation `application_id`/`user_version`/`integrity_check`/
  `foreign_key_check`, staging/candidate/rollback, `BackupFileGateway` с Android SAF
  каналом `com.example.petdiary/file_saver`), UI-секция с предупреждением, share/save/import,
  confirm + blocking restart dialog, `AppRestartHost`/`restartApp`; события in-app и
  системное action-уведомление о сохранении/импорте.
- **Тесты:** `test/core/features/backup/**`.

### 1.6 Проверка и открытие обновлений — [x] 2026-12-29

- **Суть:** `GithubUpdateService` (API `garryk3/petdiary`, только HTTPS, asset
  `app-release.apk`), `AppVersion`, `UpdateCheckViewModel` (PackageInfo, статусы,
  fallback APK→page, `noReleases` не error), секция настроек, in-app/системное событие
  `updateAvailable`.
- **Тесты:** `test/core/features/settings/logic/update_check_view_model_test.dart`,
  `test/core/features/settings/data/github_update_service_test.dart`.

### 1.7 Уведомления: системные (FitnessAppAI) + in-app (FinanseApp) — [x] 2026-12-29

- **Суть:** `SystemNotificationService` (initialize, разрешения, точные будильники,
  канал/звук, `dayOfWeekAndTime` с exact→inexact fallback, launch payload один раз за
  процесс, тап → навигация, `showActionNotification`), `BatteryOptimizationGateway` и
  `MainActivity`/manifest (POST_NOTIFICATIONS, точные будильники, батарея, boot,
  receivers, `keep.xml`), `NotificationSettingsViewModel` + секция настроек (статусы,
  запросы, возврат в приложение), `ReminderScheduler`, in-app лента с колокольчиком,
  бейджем, mark read/all read, мягкой очисткой и dedupe.
- **Тесты:** `test/core/notifications/system_notification_service_test.dart`,
  `test/core/features/notifications/notifications_test.dart`, `settings_screen_test`.

### 1.8 Сборка, подпись временным ключом, CI и релиз — [x] 2026-12-29

- **Суть:** Android `build.gradle.kts` (minSdk 31, desugaring, temp-key signing,
  `default_notification_icon`), `android/key.properties` + `upload-keystore.jks` в git,
  `res/drawable/ic_stat_launcher.xml`, `res/raw/notification.mp3` + `keep.xml`,
  `AndroidManifest.xml`; workflows `ci.yml` (format, analyze, restrict_raw_flutter,
  vendor-тесты, grep-гарды, tests, release APK artifact) и `release.yml` (tag `v*`,
  APK + GitHub Release, versionCode из pubspec); `android/.gitignore` разрешает
  TEMP_KEY; проверен `flutter build apk --release`.
- **Проверка:** `flutter build apk --release`; `apksigner verify` (или `keytool -printcert -jarfile`).

### 1.9 Тесты и финальная проверка — [x] 2026-12-29

- **Суть:** unit/widget-тесты (backup, update, notifications, repo/DB, app smoke,
  settings), `dart format`, `flutter analyze --fatal-infos`, `dart analyze lib --fatal-infos`,
  `flutter test`, `flutter build apk --release`; `drift_schemas/drift_schema_v1.json`.

### 2.1 Локальный e2e-прогон на Linux — [ ] (по запросу владельца)

- **Суть:** добавить `integration_test/` сценарии (питомец → запись → напоминание →
  backup/import → перезапуск) и прогнать `flutter test integration_test -d linux`.
- **Статус:** ожидает явного запроса владельца (перед PR спрашивать отдельно).

### 2.2 Полный QA-прогон android-tester — [ ] (по требованию)

- **Суть:** полный обход экранов в Android-эмуляторе, системные уведомления/разрешения/
  точные будильники/оптимизация батареи, backup SAF, обновление; результаты в
  `TEST_PLAN.md`.
- **Статус:** выполняется по требованию или перед публикацией релиза (спрашивать
  владельца).
### 3.1 Навигация: «Питомцы» перенесены в Настройки — [x] 2026-12-29

- **Суть:** нижний бар сокращён до 5 пунктов (Главная, Дневник, Напоминания, Аналитика, Ещё); маршрут `/pets` и формы питомца стали root-маршрутами, вход — из секции «Питомцы» в настройках.
- **Тесты:** smoke-тест навигации, тест настроек.

### 3.2 Профиль питомца и вложения — [x] 2026-12-29

- **Суть:** схема v2: `pets` дополнена полом, чипом, номером ветпаспорта, окрасом, стерилизацией, аллергиями, хроническими болезнями, особенностями питания, контактами владельца/ветеринара, весом при рождении, целевым весом, фото; `AttachmentService` копирует вложения в приватный каталог, превью через `AppImage.memory`; формы питомцев/документов/ветпаспорта поддерживают фото/файлы.

### 3.3 Ветпаспорт — [x] 2026-12-29

- **Суть:** таблица `health_records` и DAO/репозиторий; виды (прививка/дегельминтизация/обработка/осмотр/другое), дата выполнения, следующая дата, доза/клиника/врач/заметки/фото, напоминание за N дней; статусы done/upcoming/dueSoon/overdue; экраны списка и формы, disclaimer; системные уведомления на `nextDate − N дней` (09:00) через `scheduleOneShot`; in-app событие `healthAdded`; ближайшие процедуры на Главной.

### 3.4 Вес и рост — [x] 2026-12-29

- **Суть:** таблица `weight_entries`; экран с текущим/целевым весом/изменением, графиком `AppLineChart` (доступная сводка), историей и формами; синхронизация последнего веса в `pets.weight_grams`.

### 3.5 Кормление — [x] 2026-12-29

- **Суть:** таблица `feeding_plans` (один план на питомца); калькулятор RER = 70·m^0.75 × коэффициент возраста/стерилизации/активности, ручная норма, расчёт граммов по ккал/100 г; экран плана, disclaimer, история кормлений из дневника, кнопка создания напоминания; unit-тесты калькулятора.

### 3.6 Документы, симптомы, документация и проверки — [x] 2026-12-29

- **Суть:** таблица `documents` (тип, даты, срок, вложение, заметки), экран списка/формы; вид записи дневника «Симптом»; обновлены DESIGN/README/docs/architecture, schema dump v2, миграция v1→v2; тесты БД (каскад), статусов ветпаспорта, планировщика, калькулятора; format/analyze/tests/linux build.
### 4.1 Категории процедур — [x] 2026-12-29

- **Суть:** таблица `procedure_categories`; CRUD категорий (название, эмодзи), страница списка с количеством процедур, форма, удаление с подтверждением; удаление категории с процедурами блокируется (`ProcedureCategoryInUseException`).

### 4.2 Периодические процедуры и расписания — [x] 2026-12-29

- **Суть:** таблицы `procedures`, `procedure_occurrences` (схема v3; старые `reminders` удалены миграцией). Типы расписания: `daily` (1–8 явных времён, прогулки 3 раза в день), `weekly` (маска дней + времена), `interval` (N дней/недель/месяцев, отсчёт `fixed` по календарю с зажимом конца месяца или `completion` от выполнения). Форма с `AppTimePickerField`, категориями, датами начала/окончания, активностью, `requiresData`; список активных с переключателем; удаление с подтверждением и отменой уведомлений.

### 4.3 Генератор вхождений и быстрые отметки — [x] 2026-12-29

- **Суть:** `ProcedureScheduleCalculator` + `ProcedureScheduler` (идемпотентная генерация вхождений, окно 60 дней, интервалы fixed/completion, отмена/перепланирование); на Главной блок «Процедуры на сегодня»: «Выполнено»/«Пропустить» одним тапом, для `requiresData` — диалог заметки; статусы `planned/done/skipped`; обновление следующего цикла для интервалов.

### 4.4 Уведомления, замена напоминаний и проверки — [x] 2026-12-29

- **Суть:** `SystemNotificationService.scheduleDaily`, `ProcedureScheduler` (ежедневные/еженедельные повторяющиеся + одноразовые для интервалов, payload `procedure:<id>`), вкладка нижнего бара «Процедуры» вместо «Напоминаний», переход из кормления «Создать процедуру», in-app событие `procedureCreated`, миграция v1/v2→v3, тесты калькулятора/планировщика/категорий/БД/UI; docs/README/DESIGN/schema dump v3; format/analyze/tests/builds.
### 5.1 Единый «Паспорт питомца» — [x] 2026-12-29

- **Суть:** экран `/pets/:id/edit` стал паспортом питомца: профиль и ветданные, промеры (`height_cm`, `chest_cm`, `neck_cm`, `back_length_cm` — схема v4), фото (выводится на Главной и в списке питомцев), история веса с графиком и диалогом добавления взвешивания, список выполненных процедур ветпаспорта со статусами и переходом к формам; отдельные экраны «Ветпаспорт» и «Вес и рост» удалены, плитки на Главной/в «Ещё» ведут в паспорт; health-уведомление ведёт к списку питомцев, `HealthFormScreen` принимает `petId` из query.

### 5.2 Стандартный набор иконок категорий — [x] 2026-12-29

- **Суть:** вместо ручного ввода эмодзи — выбор иконки из набора Lucide (`ProcedureCategoryIcons`: лапа, прогулка, кормление, груминг, лекарство, прививка, ветеринар, купание, игра, дрессировка, здоровье, лакомство, собака, защита, осмотр, мытьё); старые эмодзи нормализуются в ключи; отображение категорий в списках/селектах/сегодня — через `AppIcon`.
