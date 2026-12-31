# PLAN_ARCHIVE.md — архив завершённых этапов PetDiary

Сюда `release-manager` переносит завершённые этапы из `PLAN.md` дословно после релиза.
Нумерация задач и ссылки на контракты сохраняются.

Перенесено: этапы 1, 3–5 (2026-12-29, релиз `v0.1.0`); этап 6 (2026-12-30, релиз `v0.2.1`); этап 7 (2026-12-30, релиз `v0.3.0`).

## Этап 1 — Каркас PetDiary, процессы, тема glfuikit, дневник, backup/update/уведомления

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

## Этап 3 — Профиль питомца, ветпаспорт, вес, кормление, документы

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

## Этап 4 — Периодические процедуры: категории, расписания, вхождения, быстрые отметки, уведомления

### 4.1 Категории процедур — [x] 2026-12-29

- **Суть:** таблица `procedure_categories`; CRUD категорий (название, эмодзи), страница списка с количеством процедур, форма, удаление с подтверждением; удаление категории с процедурами блокируется (`ProcedureCategoryInUseException`).

### 4.2 Периодические процедуры и расписания — [x] 2026-12-29

- **Суть:** таблицы `procedures`, `procedure_occurrences` (схема v3; старые `reminders` удалены миграцией). Типы расписания: `daily` (1–8 явных времён, прогулки 3 раза в день), `weekly` (маска дней + времена), `interval` (N дней/недель/месяцев, отсчёт `fixed` по календарю с зажимом конца месяца или `completion` от выполнения). Форма с `AppTimePickerField`, категориями, датами начала/окончания, активностью, `requiresData`; список активных с переключателем; удаление с подтверждением и отменой уведомлений.

### 4.3 Генератор вхождений и быстрые отметки — [x] 2026-12-29

- **Суть:** `ProcedureScheduleCalculator` + `ProcedureScheduler` (идемпотентная генерация вхождений, окно 60 дней, интервалы fixed/completion, отмена/перепланирование); на Главной блок «Процедуры на сегодня»: «Выполнено»/«Пропустить» одним тапом, для `requiresData` — диалог заметки; статусы `planned/done/skipped`; обновление следующего цикла для интервалов.

### 4.4 Уведомления, замена напоминаний и проверки — [x] 2026-12-29

- **Суть:** `SystemNotificationService.scheduleDaily`, `ProcedureScheduler` (ежедневные/еженедельные повторяющиеся + одноразовые для интервалов, payload `procedure:<id>`), вкладка нижнего бара «Процедуры» вместо «Напоминаний», переход из кормления «Создать процедуру», in-app событие `procedureCreated`, миграция v1/v2→v3, тесты калькулятора/планировщика/категорий/БД/UI; docs/README/DESIGN/schema dump v3; format/analyze/tests/builds.

## Этап 5 — Единый паспорт питомца, промеры, фото, иконки категорий

### 5.1 Единый «Паспорт питомца» — [x] 2026-12-29

- **Суть:** экран `/pets/:id/edit` стал паспортом питомца: профиль и ветданные, промеры (`height_cm`, `chest_cm`, `neck_cm`, `back_length_cm` — схема v4), фото (выводится на Главной и в списке питомцев), история веса с графиком и диалогом добавления взвешивания, список выполненных процедур ветпаспорта со статусами и переходом к формам; отдельные экраны «Ветпаспорт» и «Вес и рост» удалены, плитки на Главной/в «Ещё» ведут в паспорт; health-уведомление ведёт к списку питомцев, `HealthFormScreen` принимает `petId` из query.

### 5.2 Стандартный набор иконок категорий — [x] 2026-12-29

- **Суть:** вместо ручного ввода эмодзи — выбор иконки из набора Lucide (`ProcedureCategoryIcons`: лапа, прогулка, кормление, груминг, лекарство, прививка, ветеринар, купание, игра, дрессировка, здоровье, лакомство, собака, защита, осмотр, мытьё); старые эмодзи нормализуются в ключи; отображение категорий в списках/селектах/сегодня — через `AppIcon`.

## Этап 6 — Активный питомец, аналитика и кормление по активному питомцу, предустановленные прогулка/кормление, вложения в БД, иконка и видеозаставка

### 6.1 Иконка приложения, видеозаставка и брендинг — [x] 2026-12-30

- **Суть:** mipmap/adaptive-иконки из приложенного изображения, тёплый launch-фон,
  видеозаставка из `22607791524483.mp4` поверх холодного старта (Flutter-оверлей
  `video_player`, без блокировки widget-тестов и Linux-сборки), `version: 0.2.0+2`.
- **Files:** `android/app/src/main/res/**`, `assets/video/splash.mp4`, `pubspec.yaml`,
  `lib/app/splash/**`, `lib/app/app.dart`.
- **Решение:** видео играет один раз при холодном старте, пропускается тапом; при
  ошибке/на desktop/в тестах оверлей сразу закрывается. Иконка: legacy PNG для
  mdpi..xxxhdpi + adaptive foreground/background + monochrome-совместимая белая
  `ic_stat_launcher` не меняется.

### 6.2 Схема v5: вложения в БД, типы категорий, поля процедур и кормления — [x] 2026-12-30

- **Суть:** таблица `attachments` (BLOB), `AttachmentService` хранит файлы как
  `db:<id>` (фото питомца, документы, ветпаспорт) и читает legacy-пути; backup
  автоматически включает BLOB. В `procedure_categories` — `kind`
  (`walk|feeding|other`) и `system_key`; в `procedures` — `show_on_home`; в
  `procedure_occurrences` — `duration_minutes`, `amount_grams`; в `diary_entries` —
  `amount_grams`; в `feeding_plans` — `meals_per_day`, `portion_grams_json`.
- **Решение по аналитике/предустановкам:** системные категории «Прогулка» (`walk`)
  и «Кормление» (`feeding`) создаются автоматически при создании/миграции БД и
  защищены от удаления. В форме процедуры они доступны сразу; кастомная категория
  также привязана к аналитике через поле «Тип категории» (прогулка/кормление/другое).
  Выполнение прогулки/кормления создаёт запись дневника с длительностью/граммами —
  аналитика перестаёт показывать нули и не зависит от ручного дублирования записей.
- **Files:** `lib/core/database/**`, `drift_schemas/**`, `test/generated_migrations/**`,
  `lib/core/media/attachment_service.dart`, `lib/core/di/register_core_services.dart`.
- **Generated:** `dart run build_runner build`; schema dump v5; generated migrations v5.

### 6.3 Активный питомец, Главная и дефолты выбора питомца — [x] 2026-12-30

- **Суть:** глобальный `ActivePetController` (по умолчанию первый добавленный
  питомец; смена в шапке Главной). В приветствии — возраст и вес активного питомца;
  в «Сегодня» убрать «Питомцев»; все блоки Главной, Аналитики и Кормления показывают
  только активного питомца (неактивные данные не выводятся). В новых процедурах,
  записях, документах, ветзаписях и формах с селектом питомца по умолчанию выбран
  активный питомец (а не «без питомца»).
- **Files:** `lib/core/features/pets/logic/active_pet_controller.dart`,
  `lib/core/features/home/**`, `lib/core/features/diary/**`,
  `lib/core/features/documents/**`, `lib/core/features/health/**`,
  `lib/core/features/procedures/ui/procedure_form*`, `lib/app/router.dart`.

### 6.4 Процедуры: предустановленные типы, «Показывать на главной», ближайшие 3 дня, ввод данных выполнения — [x] 2026-12-30

- **Суть:** форма процедуры использует системные категории прогулки/кормления и чекбокс
  «Показывать на главной» (по умолчанию включён). Ближайшие процедуры на Главной —
  только на 3 дня, только с `show_on_home`, без прогулок и кормлений. При выполнении
  прогулки запрашиваются минуты, кормления — граммы (дефолт из плана кормления/нормы),
  данные пишутся во вхождение и запись дневника. Кнопка «Создать процедуру» на
  странице кормления открывает форму с предвыбранной категорией «Кормление» и активным
  питомцем.
- **Files:** `lib/core/features/procedures/**`, `lib/core/features/home/ui/home_view_model.dart`,
  `lib/core/features/feeding/ui/feeding_screen.dart`, `lib/app/routes.dart`.

### 6.5 Кормление: режим дня, порции, итог, марка, история с пагинацией и фильтром по дате — [x] 2026-12-30

- **Суть:** в плане — число кормлений в день, порции по приёмам (могут отличаться),
  общее количество грамм в день, марка корма; сохранение порций и числа приёмов.
  История кормлений активного питомца с пагинацией («Показать ещё»), суммой грамм за
  выбранный день и выбором даты. При завершении кормления из процедуры — подстановка
  порции для слота/нормы.
- **Files:** `lib/core/features/feeding/**`, `lib/core/features/procedures/logic/procedure_scheduler.dart`,
  `lib/core/features/diary/**`.

### 6.6 Аналитика по активному питомцу: прогулки, еда, вес и дополнительные метрики — [x] 2026-12-30

- **Суть:** аналитика только по активному питомцу; период 7/30/всё. Метрики: среднее
  число прогулок в день, средняя длительность прогулки, средний расход еды в день,
  график веса (перенесён со страницы питомца), ожидаемый вес (целевой вес питомца),
  статус превышения/недовеса/нормы. Дополнительно предложены и реализованы:
  активность по дням недели (лучший день для прогулок), число пропущенных процедур,
  среднее число кормлений в день, динамика веса за период, ближайшая прививка/процедура
  и регулярность ведения дневника.
- **Files:** `lib/core/features/analytics/**`, `lib/core/features/pets/ui/pet_form_screen.dart`,
  `lib/core/di/register_core_services.dart`.

### 6.7 Иконки категорий: квадратная сетка без подписей — [x] 2026-12-30

- **Суть:** выбор иконки категории — квадратные плитки без подписей, адаптивная сетка
  по ширине экрана (`LayoutBuilder` + `Wrap`/`AppGridView`) с выделением выбранной,
  семантикой и tooltip; не растягиваются на 100% ширины.
- **Files:** `lib/core/features/procedures/ui/procedure_category_form_screen.dart`.

### 6.8 Тесты, документация и проверки — [x] 2026-12-30

- **Суть:** unit/widget-тесты для схемы v5/миграции, активного питомца, аналитики,
  кормления, процедур/вложений; обновление `docs/architecture/data_schema.md`,
  `docs/architecture/navigation_and_screens.md`, `DESIGN.md` при необходимости; формат,
  анализаторы, `flutter test`, `flutter build apk --release`.
- **Долг после ревью 0.2.0:** `AnalyticsViewModel` грузит все вхождения/процедуры
  через `watchAll()` — нужны выборки по диапазону (skipped за период, planned с
  `scheduled_at >= now`); правило «последнего веса» дублируется в `HomeViewModel`,
  `FeedingViewModel`, `ProceduresTodayViewModel` и `AnalyticsViewModel` — вынести в
  общий хелпер.

## Этап 7 — Старт, Главная, Аналитика, Дневник, Кормление, Здоровье и лекарства

Ветка этапа — `release/0.3.0` от `main`. Уточнения владельца: история лекарств —
записи приёма из дневника; на странице «Здоровье» дополнительно выводятся прививки
и ветпаспорт, аллергии и хронические болезни, симптомы и визиты к врачу; на
кормлении активность убирается, тип корма остаётся.

### 7.1 Видеозаставка: починить воспроизведение и настройка «Пропускать» — [x] 2026-12-30

- **Причина:** после `await controller.initialize()` в `SplashVideoOverlay._start`
  нет `setState`/перестроения, а слушатель `_onVideoChanged` подключается только
  после инициализации — `build` не узнаёт, что видео готово, и остаётся фон с
  подсказкой «Нажмите, чтобы пропустить» до завершения/таймаута.
- **Суть:** перестраивать оверлей при инициализации контроллера (слушатель/`setState`
  до и после `initialize`, проверка `hasError`), корректно закрывать по
  завершении/ошибке/таймауту/тапу; видео по-прежнему один раз за процесс, без звука.
  Настройка `skipSplashVideo` (bool, default `false`) в `app_settings`:
  `DisplaySettingsRepository.watchSkipSplashVideo/getSkipSplashVideo/setSkipSplashVideo`;
  в `SettingsScreen` — `AppSwitch` «Пропускать видеозаставку». При включённой
  настройке оверлей не показывается (значение читается до показа, без мигания).
- **Files:** `lib/app/splash/splash_video_overlay.dart`, `lib/app/app.dart`,
  `lib/core/features/settings/domain/display_settings_repository.dart`,
  `lib/core/database/daos/settings_dao.dart`,
  `lib/core/features/settings/data/settings_repository_impl.dart`,
  `lib/core/features/settings/ui/settings_view_model.dart`,
  `lib/core/features/settings/ui/settings_screen.dart`, `lib/l10n/app_ru.arb`.
- **Тесты:** DAO/repo default `false` и round-trip; widget-тест: настройка `true` →
  сразу показан `child` без оверлея; регресс на перестроение после инициализации
  контроллера (через инъекцию/фейк контроллера, если нужно).

### 7.2 Главная: ближайшие процедуры с завтра на 3 дня — [x] 2026-12-30

- **Суть:** блок «Ближайшие процедуры» показывает только запланированные процедуры
  (`other`, `showOnHome`) активного питомца на завтра, послезавтра и +3-й день —
  **без сегодняшнего дня** (сегодня занят блоком выше). Окно выборки вхождения
  расширить до `сегодня+4`, фильтр по `LocalDate` вхождения: строго больше
  `today` и не дальше `today+3`.
- **Files:** `lib/core/features/procedures/ui/procedures_today_view_model.dart`,
  `test/core/features/procedures/procedures_today_view_model_test.dart`,
  `docs/architecture/navigation_and_screens.md`.
- **Тесты:** только сегодня → «Ближайшие» пусты; завтра/через 2/через 3 дня
  попадают, через 4 дня — нет; блок «Сегодня» без изменений.

### 7.3 Главная: исчезновение блоков «Сегодня» и «Ближайшие» при скролле — [x] 2026-12-30

- **Причина:** `AppListView` (`ListView`) размонтирует ушедший за экран
  `ProceduresTodaySection`; его `dispose()` освобождает общий
  `ProceduresTodayViewModel`, а `init()` при повторном монтировании не сбрасывает
  `_disposed = false`, поэтому подписки игнорируются и `loading` навсегда остаётся
  `true` — показывается скелетон. Тот же VM использует блок «Ближайшие».
- **Суть:** владельцем lifecycle VM сделать `HomeScreen`: он вызывает
  `todayViewModel.init()` один раз (и `init` в `didUpdateWidget` при смене VM) и
  освобождает VM в своём `dispose`; `ProceduresTodaySection` больше не вызывает
  `init`/`dispose` общего VM и не показывает скелетон при повторном появлении.
  Дополнительно в `ProceduresTodayViewModel.init()` сбрасывать `_disposed = false`.
- **Files:** `lib/core/features/home/ui/home_screen.dart`,
  `lib/core/features/procedures/ui/procedures_today_section.dart`,
  `lib/core/features/procedures/ui/procedures_today_view_model.dart`.
- **Тесты:** widget-тест Главной: прокрутить вниз и вернуться → блоки
  «Процедуры на сегодня» и «Ближайшие процедуры» показывают карточки с данными, а
  не `AppSkeleton`; unit-тест повторного `init()` после `dispose()`.

### 7.4 Аналитика: график веса при трёх взвешиваниях — [x] 2026-12-30

- **Причина:** график строится по `vm.filteredWeights` (отфильтровано выбранным
  периодом 7/30 дней), поэтому при трёх взвешиваниях вне периода график скрывается
  и показывается «Нужно минимум 2 взвешивания».
- **Суть:** график веса активного питомца строится по всей истории взвешиваний
  независимо от периода (`allWeights`), условие показа — `allWeights.length >= 2`;
  summary считает те же точки. Динамика/пустое состояние периода остаются по
  периоду. Сообщение о двух взвешиваниях — только если в истории активного питомца
  действительно меньше двух.
- **Files:** `lib/core/features/analytics/ui/analytics_view_model.dart`,
  `lib/core/features/analytics/ui/analytics_screen.dart`,
  `test/core/features/analytics/analytics_view_model_test.dart`.
- **Тесты:** 3 взвешивания старше 7 дней при периоде «7 дней» → график показан,
  текста `weightChartNeedTwo` нет; 1 и 0 взвешиваний → сообщение.

### 7.5 Аналитика: расчёт среднего расхода корма в день — [x] 2026-12-30

- **Причина:** `avgFoodPerDay` делит сумму грамм на `periodDays` (7/30), включая
  дни без записей: 50 г за один день в недельном периоде дают 50/7 ≈ 7 г/день.
- **Суть:** средний расход корма в день = сумма `amountGrams` записей кормления за
  период / число календарных дней в периоде, **в которых есть записи кормления с
  граммами > 0**; если таких дней нет — `null`. `avgFeedingsPerDay` считать по
  дням с любыми записями кормления (включая записи без грамм) для согласованности.
- **Files:** `lib/core/features/analytics/ui/analytics_view_model.dart`,
  `test/core/features/analytics/analytics_view_model_test.dart`.
- **Тесты:** 50 г в один день недельного периода → 50, а не 7; несколько дней →
  сумма/число дней с данными; пусто → `null`; границы периода 7/30/всё.

### 7.6 Дневник: фильтры поиска записей — [x] 2026-12-30

- **Суть:** на `DiaryScreen` добавить поиск по заголовку и заметкам
  (регистронезависимо), фильтр по виду записи (`AppSelect`), период через
  `AppPeriodField` (пресеты «Месяц»/«Год»/«Всё время» + произвольный диапазон в
  диалоге, см. 7.18), поиск `AppSearchField`; существующий фильтр по питомцу
  (`AppSelect`) сохраняется; фильтры комбинируются по AND, есть сброс. Пустое
  состояние «ничего не найдено» с кнопкой сброса отличается от «записей нет».
  Состояние фильтров — сигналы `DiaryViewModel`.
- **Files:** `lib/core/features/diary/ui/diary_view_model.dart`,
  `lib/core/features/diary/ui/diary_screen.dart`, `lib/l10n/app_ru.arb`,
  `test/` (VM/widget), `docs/architecture/navigation_and_screens.md`.
- **Тесты:** фильтр по подстроке в title/notes, по виду, по границам дат
  (включительно), комбинация с питомцем, сброс.

### 7.7 Кормление: убрать расчёт нормы, калорийность, упаковку и активность — [x] 2026-12-30

- **Суть:** убрать с экрана кормления блок расчёта нормы (ккал/автонорма) и поля
  «Калорийность», «Вес упаковки», «Уровень активности»; остаются только ручные
  данные: тип корма, марка, ручная норма (г/день), число приёмов, порции по
  приёмам, итог порций, заметки. `FeedingViewModel.save` больше не требует
  calories/package/activity; legacy-колонки БД сохраняются, но UI их не меняет.
  Норма на Главной (`feedingNormForPrimary`) берётся из
  `manualNormGramsPerDay` без расчёта по весу/калориям (иначе при отсутствии веса
  норма не показывается).
- **Files:** `lib/core/features/feeding/ui/feeding_screen.dart`,
  `lib/core/features/feeding/ui/feeding_view_model.dart`,
  `lib/core/features/home/ui/home_view_model.dart`, `lib/l10n/app_ru.arb`,
  `test/core/features/feeding/**`, `docs/architecture/navigation_and_screens.md`.
- **Тесты:** сохранение плана без полей расчёта; на экране нет «Расчёт нормы»,
  «Калорийность», «Вес упаковки», «Активность»; на Главной при ручной норме 50
  отображается «50 г/день» даже без взвешиваний.

### 7.8 Кормление: статистика за 3 месяца и отдельная страница истории (пагинация 20) — [x] 2026-12-30

- **Суть:** на `FeedingScreen` вместо списка истории — сводка «Последние кормления»
  за 90 дней по активному питомцу: среднее количество корма в день (сумма грамм /
  число дней с записями кормления в окне, как в 7.5) и тенденция в процентах:
  сравниваются средние за первые 30 дней окна и за последние 30 дней окна; рост —
  «↑ +N%», снижение — «↓ −N%», без данных/дел на ноль — нейтральное «—». Кнопка
  «Вся история» открывает отдельную страницу `/feeding/history`
  (`FeedingHistoryScreen` + `FeedingHistoryViewModel`) с фильтром периода дат
  (всё время / 7 дней / 30 дней / 3 месяца / произвольные «с»–«по» через glfuikit
  `AppFilterBar`/`AppDatePickerField`), суммой грамм за период и пагинацией по 20
  записей («Показать ещё», шаг 20). Записи только активного питомца, только
  `DiaryEntryKind.feeding`; переход к редактированию записи по тапу.
- **Files:** `lib/core/features/feeding/ui/feeding_screen.dart`,
  `lib/core/features/feeding/ui/feeding_view_model.dart`,
  новые `lib/core/features/feeding/domain/feeding_statistics.dart`,
  `lib/core/features/feeding/ui/feeding_history_screen.dart` и
  `feeding_history_view_model.dart`, `lib/app/routes.dart`, `lib/app/router.dart`,
  `lib/core/di/register_core_services.dart`, `lib/l10n/app_ru.arb`,
  `docs/architecture/navigation_and_screens.md`.
- **Тесты:** расчёт среднего и тенденции (+, −, нет данных, деление на ноль);
  окно 90 дней; пагинация: 25 записей → 20, затем 5; фильтр периода и сумма.

### 7.9 Схема v6 и слой данных: категория «Здоровье», лекарства, привязка дневника — [x] 2026-12-30

- **Суть:** схема v6 (`appDatabaseSchemaVersion = 6`): таблица `medicines`
  (`id`, `name` NOT NULL, `description` default `''`, `created_at`, `updated_at`)
  + `MedicinesDao` + `Medicine`/`MedicineRepository`/`MedicineRepositoryImpl`
  (`watchAll/getAll/findById/create/update/delete`, удаление используемого
  лекарства блокируется `MedicineInUseException`); колонка
  `diary_entries.medicine_id` INTEGER nullable (+ индекс) и поле `medicineId` в
  `DiaryEntry`/репозитории; системная категория «Здоровье»
  (`system_key = 'health'`, name «Здоровье», иконка `stethoscope`, `kind = other`)
  создаётся в `onCreate` и миграции, защищена от удаления как walk/feeding
  (`ProcedureCategory.isHealth`), в форме категории её тип/имя не меняются.
  Миграция v5→v6, дамп `drift_schemas/drift_schema_v6.json`, generated migrations,
  backup переносит новые данные автоматически.
- **Files:** `lib/core/database/**`, `drift_schemas/**`,
  `test/generated_migrations/**`, `test/core/database/migration_v5_v6_test.dart`,
  `lib/core/features/health/domain/medicine.dart`,
  `lib/core/features/health/domain/medicine_repository.dart`,
  `lib/core/features/health/data/medicine_repository_impl.dart`,
  `lib/core/features/diary/domain/diary_entry.dart`,
  `lib/core/features/diary/domain/diary_entry_repository.dart`,
  `lib/core/features/diary/data/diary_entry_repository_impl.dart`,
  `lib/core/features/procedures/domain/procedure_category.dart`,
  `lib/core/features/procedures/ui/procedure_category_form_screen.dart`,
  `lib/core/features/procedures/ui/procedure_category_form_view_model.dart`,
  `lib/core/di/register_core_services.dart`,
  `docs/architecture/data_schema.md`.
- **Generated:** `dart run build_runner build`, schema dump v6,
  `dart run drift_dev schema generate drift_schemas test/generated_migrations`.
- **Тесты:** миграция v5→v6 (категория «Здоровье», таблица лекарств, колонка),
  CRUD/защита удаления лекарства, сохранение `medicineId` в записи дневника.

### 7.10 Лекарства в настройках и выбор лекарства в записи дневника — [x] 2026-12-30

- **Суть:** в `SettingsScreen` секция «Здоровье»/«Лекарства» с переходом на
  `MedicinesScreen` (`/more/settings/medicines`): список лекарств (название,
  описание), FAB добавления, редактирование/удаление; `MedicineFormScreen` с
  полями «Название» (обязательно) и «Описание» (многострочно), валидация,
  `AppConfirmDialog` при удалении используемого лекарства. В форме записи дневника
  при виде «Лекарство» — `AppSelect<int?>` выбора лекарства (опционально «Без
  лекарства»; если справочник пуст — подсказка/переход добавить), значение
  сохраняется в `medicine_id`; в списке дневника и карточке записи выводится
  название лекарства. VM загружают справочник через `MedicineRepository`.
- **Files:** `lib/core/features/health/ui/medicines_screen.dart`,
  `medicines_view_model.dart`, `medicine_form_screen.dart`,
  `medicine_form_view_model.dart`, `lib/core/features/settings/ui/settings_screen.dart`,
  `lib/core/features/diary/ui/diary_entry_form_screen.dart`,
  `diary_entry_form_view_model.dart`, `diary_screen.dart`, `diary_view_model.dart`,
  `lib/app/routes.dart`, `lib/app/router.dart`,
  `lib/core/di/register_core_services.dart`, `lib/l10n/app_ru.arb`.
- **Тесты:** VM создания/редактирования/валидации лекарства; селект лекарства
  появляется только для вида «лекарство», сохраняет и редактирует `medicineId`;
  список дневника показывает название лекарства.

### 7.11 Страница «Здоровье» — [x] 2026-12-30

- **Суть:** новый экран `/health` (`HealthScreen` + `HealthViewModel`) для
  активного питомца (нет питомца — empty state с CTA добавить; loading/error как на
  других экранах), точки входа — плитка «Здоровье» в блоке «Забота» на Главной и
  пункт в `MoreScreen`; маршруты формы ветзаписи остаются `/health/new` и
  `/health/:id/edit`. Блоки страницы:
  1. **Ближайшие процедуры здоровья** — запланированные вхождения процедур
     категории `system_key = 'health'` активного питомца начиная с сегодня;
     повторяющиеся процедуры не дублировать: на процедуру показывается только
     ближайшее вхождение; сортировка по дате; тап → редактирование процедуры.
  2. **Лекарства** — кнопка быстрого создания лекарства (`MedicineFormScreen`) и
     последние записи приёма лекарств (вид `medication`, дата + название), кнопка
     «Вся история» → страница 7.12.
  3. **Прививки и ветпаспорт** — записи `health_records` активного питомца с
     датами и статусами (`overdue/dueSoon/upcoming`), тап → форма ветзаписи,
     кнопка добавления записи.
  4. **Аллергии и хронические болезни** — поля питомца `allergies` и
     `chronicDiseases` (пусто — прочерк), переход к паспорту питомца.
  5. **Симптомы и визиты к врачу** — последние записи дневника видов `symptom` и
     `vet` активного питомца (дата, заголовок/заметка), тап → редактирование
     записи.
- **Files:** `lib/core/features/health/ui/health_screen.dart`,
  `health_view_model.dart`, `lib/core/features/home/ui/home_screen.dart`,
  `lib/core/features/settings/ui/more_screen.dart`, `lib/app/routes.dart`,
  `lib/app/router.dart`, `lib/core/di/register_core_services.dart`,
  `lib/l10n/app_ru.arb`.
- **Тесты:** VM: дедупликация повторяющейся процедуры до ближайшего вхождения,
  исключение чужих категорий/питомцев/выполненных; фильтр симптомов/визитов;
  пустые состояния и отсутствие питомца; widget-тест основных блоков.

### 7.12 История приёма лекарств: отдельная страница с фильтром по датам — [x] 2026-12-30

- **Суть:** экран `/health/medications` (`MedicationHistoryScreen` +
  `MedicationHistoryViewModel`): записи дневника вида `medication` активного
  питомца, сортировка от новых к старым; фильтр по датам «Всё время» / период
  «с»–«по» (`AppFilterBar` + `AppDatePickerField`, даты включительно), при смене
  фильтра сброс/пересчёт списка; в строке — дата/время, название лекарства (по
  `medicine_id`, fallback на `title` записи), заметка; пустые состояния «нет
  записей» и «за период ничего нет»; тап → редактирование записи дневника.
- **Files:** `lib/core/features/health/ui/medication_history_screen.dart`,
  `medication_history_view_model.dart`, `lib/app/routes.dart`,
  `lib/app/router.dart`, `lib/core/di/register_core_services.dart`,
  `lib/l10n/app_ru.arb`, `docs/architecture/navigation_and_screens.md`.
- **Тесты:** фильтр «всё время»/период (границы включительно), только активный
  питомец и только вид `medication`, fallback названия при отсутствии лекарства,
  пустые состояния.

### 7.13 Тесты, документация и проверки этапа 7 — [x] 2026-12-30

- **Суть:** сводные/регрессионные тесты по всем задачам этапа (включая сценарии
  7.2–7.8 и здоровье/лекарства), актуализация
  `docs/architecture/data_schema.md` (v6, `medicines`, `diary_entries.medicine_id`,
  системная категория «Здоровье»), `docs/architecture/navigation_and_screens.md`
  (маршруты, Главная, Кормление, Дневник, Аналитика, Здоровье, Настройки),
  `DESIGN.md` при новых UI-паттернах; все строки через `app_ru.arb`; чистка
  неиспользуемых l10n-ключей расчёта корма; обновить статусы задач `[x]` + дата.
  Гейты: `dart format`, `flutter analyze --fatal-infos`,
  `dart analyze lib --fatal-infos`, `flutter test`,
  `flutter build apk --release`, `git diff --check`; перед релизным ревью —
  короткий прогон `android-tester` пачкой по этапу; вопрос владельцу о e2e —
  отдельно перед PR по протоколу.
- **Files:** `test/**`, `docs/architecture/**`, `DESIGN.md` (при необходимости),
  `TEST_PLAN.md`, `PLAN.md`.

### 7.14 Аналитика: график веса по дням/месяцам/годам — [x] 2026-12-30

- **Суть:** сейчас `AppLineChart` веса строится по сырым точкам измерений
  (x = дата каждого взвешивания), что неинформативно по времени при нескольких
  взвешиваниях в один день/месяц и на длинной истории. Строить график по
  календарным корзинам в зависимости от выбранного периода:
  - «7 дней» — корзина «день»;
  - «30 дней» — корзина «день»;
  - «Всё время» — оценить диапазон истории взвешиваний активного питомца: если
    история охватывает ≥ 2 календарных лет (span > 730 дней) — корзина «год»;
    иначе если span > 90 дней — корзина «месяц»; иначе корзина «день».
  В одной корзине — одна точка: последнее по `measuredOn`/`id` взвешивание
  (несколько измерений за день/месяц не рисуют вертикальную «пилу»); корзины
  без измерений пропускаются, точки сортируются хронологически; x — дата
  корзины (`день`, первое число месяца, 1 января), подпись точки — `dd.MM` /
  `MM.yyyy` / `yyyy` в зависимости от корзины. Доступная сводка и подпись под
  графиком указывают выбранную гранулярность.
- **Совместимость с 7.4:** если в выбранном периоде меньше 2 взвешиваний, но во
  всей истории активного питомца их ≥ 2 — не скрывать график: показать график
  по всей истории с её корзинами и подсказкой «за выбранный период мало данных —
  показана вся история»; сообщение `weightChartNeedTwo` остаётся только когда
  во всей истории меньше двух взвешиваний.
- **Files:** новый pure-хелпер
  `lib/core/features/analytics/domain/weight_chart_buckets.dart` (выбор корзины и
  группировка точек), `lib/core/features/analytics/ui/analytics_view_model.dart`,
  `analytics_screen.dart`, `lib/l10n/app_ru.arb`,
  `test/core/features/analytics/**`, `test/app/analytics_weight_chart_test.dart`,
  `docs/architecture/navigation_and_screens.md`.
- **Тесты:** выбор корзины для 7/30/всё (годы/месяцы/дни по диапазону), несколько
  взвешиваний в одной корзине → последнее значение, пустые корзины пропущены,
  подписи и сортировка, fallback на всю историю при <2 в периоде, widget-тест
  подписей осей/точек и отсутствия `weightChartNeedTwo` при 3 взвешиваниях.

### 7.15 Главная: блок «Пропущенные процедуры» — [x] 2026-12-30

- **Суть:** на Главной между «Процедуры на сегодня» и «Ближайшие процедуры»
  добавить блок пропущенных процедур активного питомца: запланированные
  вхождения со статусом `planned`, локальная дата которых строго раньше
  сегодняшнего дня; только активные процедуры; сортировка от новых к старым
  (свежие пропуски сверху). Каждое пропущенное вхождение — отдельная строка
  (заголовок, дата/время, категория, питомец при необходимости) с действиями
  «Выполнено» и «Пропустить»; при выполнении прогулки/кормления/процедуры с
  `requiresData` открывается тот же диалог ввода длительности/граммов/заметки,
  что и в «Процедурах на сегодня» (общий переиспользуемый диалог/хелпер).
  Действия переиспользуют `ProceduresTodayViewModel.markDone/markSkipped` и
  планировщик: вхождение уходит из блока, для прогулки/кормления создаётся запись
  дневника; при пустом списке блок скрывается, чтобы не загромождать Главную.
  Показывать до 5 строк + «Показать ещё»/свернуть, если пропусков больше.
- **Данные:** не грузить все вхождения через `watchAll()`: добавить в
  `ProcedureOccurrenceRepository`/`ProcedureOccurrencesDao` выборку
  просроченных запланированных вхождений (`status = 'planned' AND
  scheduled_at < начало сегодняшнего дня`, индекс
  `procedure_occurrences_scheduled` уже есть) и подписать `ProceduresTodayViewModel`
  на неё; фильтр по активному питомцу и активным процедурам — как в «Сегодня».
  Учесть 7.3: lifecycle `ProceduresTodayViewModel` принадлежит `HomeScreen`,
  секция пропущенных не освобождает общий VM и не сбрасывает его в скелетон.
- **Files:** `lib/core/features/procedures/data/procedure_occurrence_repository_impl.dart`,
  `lib/core/database/daos/procedure_occurrences_dao.dart`,
  `lib/core/features/procedures/domain/procedure_repositories.dart`,
  `lib/core/features/procedures/ui/procedures_today_view_model.dart`,
  новый `lib/core/features/procedures/ui/missed_procedures_section.dart` и общий
  `lib/core/features/procedures/ui/procedures_done_dialog.dart`, `lib/core/features/home/ui/home_screen.dart`,
  `lib/l10n/app_ru.arb`,
  `test/core/features/procedures/procedures_today_view_model_test.dart`,
  `test/app/**`, `docs/architecture/navigation_and_screens.md`.
- **Тесты:** выборка/VM: вчерашнее planned-вхождение попадает, сегодня/будущее,
  `done`/`skipped`, неактивная процедура и чужой питомец — нет; сортировка и
  лимит с «Показать ещё»; выполнение и пропуск из блока (включая запись дневника
  для прогулки/кормления); widget-тест: блок появляется с вчерашней процедурой,
  скрыт без пропущенных, кнопки работают, скролл-регресс 7.3 не возвращается.

### 7.16 Иконка страницы «Здоровье» в нижнем баре навигации — [x] 2026-12-30

- **Суть:** вынести `/health` в отдельную ветку `StatefulShellRoute` и добавить шестой
  пункт нижнего бара «Здоровье» (`stethoscope`) между «Процедурами» и «Аналитикой»
  (порядок: Главная, Дневник, Процедуры, Здоровье, Аналитика, Ещё); сохранить
  состояние ветки и переходы, убрать дублирующий top-level маршрут `/health`;
  переходы с плиток Главной и «Ещё» ведут на ветку (`context.go`).
- **Files:** `lib/app/router.dart`, `lib/app/shell_screen.dart` (комментарий/порядок),
  `lib/core/features/home/ui/home_screen.dart`,
  `lib/core/features/settings/ui/more_screen.dart`,
  `docs/architecture/navigation_and_screens.md`, `test/app/app_smoke_test.dart`
  (обход всех 6 разделов, включая «Здоровье»).
- **Тесты:** нижний бар содержит 6 пунктов с «Здоровье»; тап по нему открывает
  `HealthScreen`; переходы с Главной/«Ещё» и state ветки работают; существующие
  навигационные тесты зелёные.

### 7.17 Исправления по релизному ревью 0.3.0 — [x] 2026-12-30

- **Блокер 7.11 (WILL BREAK):** `HealthViewModel` читает запланированные вхождения с
  сегодня без верхней границы через новую выборку `watchPlannedFrom(startUtc)` в
  `ProcedureOccurrencesDao`/репозитории (индекс `procedure_occurrences_scheduled`),
  а не `watchBetween(..., +61 день)`: интервальные процедуры здоровья с следующим
  вхождением >60 дней (вакцинации, глистогонка) снова видны. Тест на процедуру с
  вхождением +90 дней.
- **WILL COST:** `SplashVideoOverlay` при `skip == null` показывает фон/подсказку
  заставки (не мигает скелетоном Главной), безусловно подписывается на
  `MediaQuery.disableAnimationsOf` и не запускает видео при reduce motion;
  `DiaryEntryFormViewModel.init()` проверяет `_disposed` перед подпиской на
  лекарства (нет утечки подписки при быстром закрытии формы). Тесты обновлены.
- **По follow-up task-reviewer 7.17:** `DiaryScreen` держит фильтры в одном `Column` в обеих ветках (поиск не теряет фокус при переходе «результаты ↔ пусто»), пустое состояние скроллится в `AppListView`; на desktop/в тестах `SplashVideoOverlay` при `skip == null` сразу показывает child (`_supported` в условии ожидания).
- **WILL ROT/мелочи:** общий хелпер `markProcedureItemDone` для «Сегодня» и
  «Пропущенных» (без дублирования выбора полей диалога); `avgFeedingsPerDay` в
  PLAN 7.5 уточнён (дни с любыми записями кормления); `data_schema.md` — миграция
  v5→v6 и удаление дубля строки; строка `diary` в `navigation_and_screens.md`
  (поиск/фильтры); `TEST_PLAN.md` — TC-015…TC-021 в сводке и статусы SKIP
  (полный QA пропущен владельцем); PLAN `Files` 7.8/7.9/7.15 дополнены; l10n
  `feedingManualNormHint`/`aboutFeatures` без упоминания расчёта нормы;
  widget-тест «Пропущенных» проверяет и «Отметить выполненной», и «Пропустить».
- **Files:** `lib/core/features/health/ui/health_view_model.dart`,
  `lib/core/database/daos/procedure_occurrences_dao.dart`,
  `lib/core/features/procedures/domain/procedure_repositories.dart`,
  `lib/core/features/procedures/data/procedure_occurrence_repository_impl.dart`,
  `lib/app/app.dart`, `lib/app/splash/splash_video_overlay.dart`,
  `lib/core/features/diary/ui/diary_entry_form_view_model.dart`,
  `lib/core/features/diary/ui/diary_screen.dart`,
  `lib/core/features/feeding/ui/feeding_history_screen.dart`,
  `lib/core/features/feeding/ui/feeding_screen.dart`,
  `lib/core/features/health/ui/health_screen.dart`,
  `lib/core/features/health/ui/medication_history_screen.dart`,
  `lib/core/features/health/ui/medication_history_view_model.dart`,
  `lib/core/features/home/ui/home_screen.dart`,
  `lib/core/features/procedures/ui/procedures_done_dialog.dart`,
  `procedures_today_section.dart`, `missed_procedures_section.dart`,
  `lib/core/presentation/date_range_fields.dart`,
  `lib/l10n/app_ru.arb`, `DESIGN.md`, `docs/architecture/*`,
  `TEST_PLAN.md`, `PLAN.md`, `test/app/release_ui_320_test.dart`, `test/**`.

### 7.18 Фильтры Дневника через AppSelect и AppPeriodField — [x] 2026-12-30

- **Суть:** заменить самодельные чипы периода и два инлайн-поля дат на компонент
  выбора интервала `AppPeriodField` (порт `AppPeriodField`/`DateRange` из
  finanseapp в `core/domain/date_range.dart` и `core/presentation/app_period_field.dart`
  на `glfuikit`: поле показывает диапазон «дата–дата», диалог — пресеты
  «Месяц»/«Год»/«Всё время» и произвольный диапазон, использует
  `AppDialog`/`AppButton`/`AppDateRangeFields`); фильтр вида и питомца — через
  `AppSelect`. `DiaryViewModel` хранит `datePreset` (`all/month/year/custom`) и
  `customRange`; «Всё время» — от первой записи до сегодня; фильтрация по
  включительному `DateRange`. Убраны неиспользуемые l10n-ключи `diaryPeriod*`.
- **Полировка 7.18b:** тест фильтра «Месяц» не зависит от 1-го числа месяца (запись в текущем дне); нижний inset бара/FAB зарезервирован в layout пустого состояния Дневника (Padding + AppListView), CTA не перекрывается FAB на 320×923/1.3; при активных фильтрах на непустом результате есть кнопка «Сбросить фильтры»; l10n-ключи подписей диапазона переименованы в нейтральные `periodDateFrom`/`periodDateTo`.
- **H2 design-reviewer:** для пустого отфильтрованного состояния панель фильтров
  остаётся фиксированной в одном `Column` (поиск не теряет фокус), а список
  пустого состояния получает нижний inset бара/FAB в layout
  (`AppScaffold.bottomContentInsetOf`), поэтому CTA не перекрывается FAB на
  высоких 320dp-экранах без скролла.
- **Files:** `lib/core/domain/date_range.dart`,
  `lib/core/presentation/app_period_field.dart`,
  `lib/core/presentation/date_range_fields.dart`,
  `lib/core/features/diary/ui/diary_view_model.dart`,
  `lib/core/features/diary/ui/diary_screen.dart`, `lib/l10n/app_ru.arb`,
  `test/core/features/diary/diary_view_model_test.dart`,
  `test/app/diary_filters_test.dart`, `test/app/release_ui_320_test.dart`,
  `docs/architecture/navigation_and_screens.md`, `TEST_PLAN.md`, `PLAN.md`.
- **Тесты:** VM — пресеты месяц/год/всё время и произвольный `DateRange`,
  включительные границы, сброс; widget — диалог `AppPeriodField` с пресетами и
  диапазоном, выбор «Месяц»/«Всё время»; 320dp/1.3 на 320×923 — вертикальные
  даты в диалоге, фокус поиска сохраняется при пустом результате, CTA сброса не
  пересекается с FAB без прокрутки.

## Этап 8 — glfuikit 0.4.0→0.4.1, активный питомец, напоминания, Здоровье и полировка

### 8.1 glfuikit ^0.4.0 (обновлено до ^0.4.1 в 8.16): убрать локальный порт AppPeriodField и аудит компонентов — [x] 2026-12-31

- **Суть:** поднять `glfuikit` до `^0.4.0`; удалить локальные
  `lib/core/presentation/app_period_field.dart` и `lib/core/domain/date_range.dart`;
  перевести `DiaryViewModel`/`DiaryScreen`/`MedicationHistoryViewModel` и тесты на
  `AppPeriodField`/`AppDateRange`/`AppPeriodPreset` (`DateTime` + `LocalDate`
  конвертация на границе фичи), сохранив форматирование дат и границы пресетов.
  Провести аудит публичного API `glfuikit 0.4.0` и зафиксировать в плане/доке
  переиспользуемые компоненты для PetDiary (`AppCollapsibleFilterPanel`,
  `AppScrollAwareArea/Header/Section`, `AppListCard`, `AppSkeletonList`,
  `AppInlineMessage`, `AppInfoGrid`, `AppRevisionList` и др.) и решения по
  внедрению.
- **Files:** `pubspec.yaml`, `pubspec.lock`,
  `lib/core/features/diary/ui/diary_view_model.dart`, `diary_screen.dart`,
  `lib/core/features/health/ui/medication_history_view_model.dart`,
  `medication_history_screen.dart`, `lib/core/domain/date_range.dart`,
  `lib/core/presentation/app_period_field.dart`, `docs/PROJECT.md`,
  `docs/REPO_CONTEXT.md`, `docs/architecture/navigation_and_screens.md`,
  `test/**`.
- **Тесты:** пресеты Месяц/Год/Всё время/произвольный диапазон, включительные
  границы, сброс; старые тесты локального `DateRange` удалены/перенесены;
  `dart analyze lib --fatal-infos`.

### 8.2 Дневник: сворачиваемые фильтры, без фильтра питомца, пагинация — [x] 2026-12-31

- **Суть:** фильтры Дневника (поиск, вид, период) спрятать в
  `AppCollapsibleFilterPanel` в шапке `AppScrollAwareSection`/`AppScrollAwareArea`
  (по умолчанию свёрнуты, счётчик активных фильтров, `forceVisible` при
  раскрытой панели, active-фильтры и сброс внутри панели; пустое состояние и
  сохранение фокуса поиска как в 7.18). Убрать фильтр питомца
  (`filterPetId`/`setFilter`/`AppSelect`), показывать записи только активного
  питомца через `ActivePetController`; при смене активного питомца список
  пересчитывается. Добавить пагинацию ленты (20 + «Показать ещё», сброс лимита
  при смене фильтров/питомца), чтобы её переиспользовала история здоровья.
- **Files:** `lib/core/features/diary/ui/diary_screen.dart`,
  `diary_view_model.dart`, `lib/core/presentation/date_formatter.dart`,
  `lib/core/features/health/ui/medication_history_screen.dart`,
  `lib/core/features/feeding/ui/feeding_history_screen.dart`,
  `lib/core/di/register_core_services.dart`, `lib/l10n/app_ru.arb`,
  `docs/architecture/navigation_and_screens.md`, `test/**`.
- **Тесты:** панель свёрнута/разворачивается, счётчик, сброс; фильтр по
  активному питомцу и реакция на смену; пагинация 25→20→25; 320dp/1.3 без
  overflow; поиск сохраняет фокус.

### 8.3 Звук напоминаний: заменить на приложенный glass_canopy.mp3 — [x] 2026-12-31

- **Суть:** заменить `android/app/src/main/res/raw/notification.mp3` на
  приложенный `glass_canopy.mp3` (имя ресурса `notification` сохраняется, чтобы
  не менять `keep.xml`/`SystemNotificationService` и существующие каналы);
  проверить `@raw/notification` в `keep.xml`, `_soundName` и сборку APK.
- **Files:** `android/app/src/main/res/raw/notification.mp3`,
  `android/app/src/main/res/raw/keep.xml` (при необходимости),
  `docs/architecture/notifications.md`.
- **Тесты:** проверка размера/валидности mp3, `flutter build apk --release`.

### 8.4 Настройка «Беззвучные напоминания (только уведомления)» — [x] 2026-12-31

- **Суть:** ключ `silentReminders` в `app_settings`/`DisplaySettingsRepository`
  (`watch/get/setSilentReminders`), `Signal` в `SettingsViewModel` и
  `AppSwitch` в секции уведомлений настроек с пояснением. `SystemNotificationService`
  читает настройку и для беззвучного режима создаёт/использует отдельный канал
  `pet_reminders_silent` (`playSound: false`, `enableVibration: true`) и
  `playSound: false`/без `sound` в `AndroidNotificationDetails`; обычный режим
  сохраняет звук `notification`. При переключении настройки перепланировать
  процедуры/ветзаписи (и обновлять канал при старте), чтобы уже созданные
  будущие уведомления соответствовали режиму; мгновенные action-уведомления
  тоже беззвучны в этом режиме. Миграция не нужна (default false).
- **Files:** `lib/core/features/settings/domain/display_settings_repository.dart`,
  `data/settings_repository_impl.dart`, `lib/core/database/daos/settings_dao.dart`,
  `lib/core/features/settings/ui/settings_view_model.dart`,
  `notification_settings_view_model.dart`,
  `widgets/notification_settings_section.dart`,
  `lib/core/notifications/system_notification_service.dart`,
  `lib/core/di/register_core_services.dart`, `lib/app/app.dart`,
  `lib/main.dart`, `lib/l10n/app_ru.arb`, `docs/architecture/notifications.md`,
  `test/**`.
- **Тесты:** репозиторий настроек (default false, запись/чтение); сервис
  выбирает звук/канал по режиму, `playSound:false` и silent channel; UI-тумблер
  меняет сигнал и сохраняет; повторное планирование использует новый режим.

### 8.5 Иконки Здоровья и Дневника — [x] 2026-12-31

- **Суть:** заменить иконку Здоровья на более подходящую по смыслу
  (`heartPulse`/сердце с пульсом) во всех местах (нижний бар, плитка «Забота»
  на Главной, empty-state/заголовки экрана Здоровья, маршруты/док), а Дневнику
  дать другую осмысленную иконку (`notebookPen`/`bookOpenText`) в нижнем баре,
  Home-сводке, пустых состояниях и документации.
- **Files:** `lib/app/router.dart`, `lib/core/features/home/ui/home_screen.dart`,
  `lib/core/features/health/ui/health_screen.dart`,
  `medication_history_screen.dart`, `lib/core/features/diary/ui/diary_screen.dart`,
  `docs/architecture/navigation_and_screens.md`, `test/**`.
- **Тесты:** навигация/смоук проверяют иконки/пункты меню; 6 пунктов сохранены.

### 8.6 Схема v7 и слой данных: лекарство процедуры, привязка к питомцу, история — [x] 2026-12-31

- **Суть:** `appDatabaseSchemaVersion = 7`: nullable
  `procedures.medicine_id` FK→`medicines.id` (+ индекс) и nullable
  `diary_entries.procedure_id` FK→`procedures.id` (+ индекс); `Procedure`/
  `ProcedureDraft` получают `medicineId`, `DiaryEntry` — `procedureId`; маппинг
  в репозиториях/DAO, `MedicineInUseException` учитывает и процедуры.
  В миграции v6→v7 привязать legacy-процедуры с `pet_id IS NULL` к первому
  питомцу (если питомцы есть), чтобы процедуры не были общими; обновить
  `drift_schemas/*`, generated-миграции, backup-валидацию, документацию схемы.
- **Files:** `lib/core/database/app_database.dart`,
  `tables/procedures.dart`, `tables/diary_entries.dart`, DAO/репозитории,
  `lib/core/features/procedures/domain/procedure.dart`,
  `procedure_repositories.dart`, `data/procedure_repository_impl.dart`,
  `lib/core/features/diary/domain/diary_entry.dart`,
  `diary_entry_repository.dart`, `data/diary_entry_repository_impl.dart`,
  `lib/core/features/health/data/medicine_repository_impl.dart`,
  `drift_schemas/**`, `test/generated_migrations/**`,
  `test/core/database/migration_v6_v7_test.dart`,
  `docs/architecture/data_schema.md`.
- **Generated:** `dart run build_runner build`, schema dump v7,
  `dart run drift_dev schema generate drift_schemas test/generated_migrations`.
- **Тесты:** миграция v6→v7 (колонки/индексы/backfill), CRUD процедуры с
  `medicineId`, запись дневника с `procedureId`, запрет удаления лекарства,
  используемого в процедуре.

### 8.7 Процедуры активного питомца и единая привязка экранов к активному питомцу — [x] 2026-12-31

- **Суть:** `ProceduresViewModel` слушает `ActivePetController` и показывает
  только процедуры активного питомца (точное совпадение `petId`); при смене
  питомца список/вхождения пересчитываются. `ProcedureFormViewModel`/экран
  получает активного питомца, при создании всегда сохраняет к нему, при
  редактировании сохраняет привязку (убрать выбор «Без питомца» из формы
  процедуры). Остальные экраны с информацией о питомцах перевести на точный
  активный `petId`: документы (`DocumentsViewModel`/`DocumentsScreen` — только
  активный питомец), кормление/дневник/аналитика/главная/здоровье — без
  legacy-«общих» записей; формы создания по умолчанию/единственно активный.
- **Files:** `lib/core/features/procedures/ui/procedures_view_model.dart`,
  `procedures_screen.dart`, `procedure_form_view_model.dart`,
  `procedure_form_screen.dart`, `procedures_today_view_model.dart`,
  `lib/core/features/documents/ui/documents_view_model.dart`,
  `documents_screen.dart`, `lib/app/router.dart`,
  `lib/core/di/register_core_services.dart`,
  `lib/core/features/diary/ui/diary_view_model.dart`,
  `diary_entry_form_screen.dart`, `docs/architecture/navigation_and_screens.md`,
  `test/**`.
- **Тесты:** переключение питомца убирает чужие процедуры; создание привязывает
  к активному; документы/дневник/здоровье показывают только активного; пустые
  состояния при отсутствии активного питомца.

### 8.8 Здоровье: ближайшие процедуры, лекарство в процедуре, статусы, без лекарств/ветпаспорта — [x] 2026-12-31

- **Суть:** убрать с `HealthScreen` блоки «Лекарства» и «Прививки и ветпаспорт»
  (лекарства остаются справочником в настройках, ветпаспорт — в паспорте
  питомца); оставить «Ближайшие процедуры», «Аллергии и хронические болезни»,
  «Симптомы и визиты к врачу» и добавить CTA создания процедуры здоровья,
  открывающий `ProcedureFormScreen` с категорией «Здоровье» и активным
  питомцем. Исправить попадание новых процедур здоровья (вакцинация, обработка
  от паразитов и т.п.) в «Ближайшие»: учитывать все запланированные вхождения
  от сегодня без верхнего ограничения, категорию `health`, активного питомца,
  активность и дедупликацию до ближайшего вхождения; после сохранения
  процедуры список обновляется из потока. В форме процедуры для категории
  «Здоровье» добавить `AppSelect<int?>` «Лекарство»: список из справочника с
  описанием и пункт «Добавить новое», открывающий `/more/settings/medicines`
  (после возврата выбор обновляется). Добавить статус создания для процедуры
  здоровья: «Запланирована» (по умолчанию) или «Выполнена»; для «Выполнена»
  после сохранения отметить ближайшее/сегодняшнее вхождение выполненным и
  создать запись дневника с `procedureId`, `medicineId` (если выбрано) и видом
  `medication`/`vet`; аналогично расширить `markDone` для процедур здоровья,
  чтобы выполнение с Главной/Здоровья попадало в историю.
- **Files:** `lib/core/features/health/ui/health_screen.dart`,
  `health_view_model.dart`, `lib/core/features/procedures/ui/procedure_form_screen.dart`,
  `procedure_form_view_model.dart`, `procedures_today_view_model.dart`,
  `lib/core/features/health/ui/medicines_screen.dart`,
  `lib/core/features/settings/ui/settings_screen.dart`,
  `lib/app/router.dart`, `lib/core/di/register_core_services.dart`,
  `lib/l10n/app_ru.arb`, `docs/architecture/navigation_and_screens.md`,
  `test/**`.
- **Тесты:** на Health нет блоков лекарств/ветпаспорта; CTA открывает форму с
  категорией health; новая вакцинация/обработка с вхождением сегодня/через
  >60 дней появляется в «Ближайших» со статусом «запланировано»; выбор
  лекарства из справочника + пункт «Добавить новое» ведёт на список лекарств;
  «Выполнена» создаёт запись дневника с `procedureId` и лекарством; выполнение
  процедуры здоровья из Главной тоже создаёт запись; widget-тест 320dp/1.3.

### 8.9 История процедур здоровья: ссылка на Дневник с фильтром и пагинацией (уточнено в 8.15: отдельный маршрут `/health/history`) — [x] 2026-12-31

- **Суть:** в блоке «Ближайшие процедуры»/на экране Здоровья добавить ссылку
  «История процедур здоровья», ведущую на ветку Дневника с предустановленным
  фильтром `procedureId != null` (или эквивалентным фильтром «Процедуры
  здоровья»), через route query (`/diary?filter=health`); `DiaryViewModel`
  принимает начальный фильтр и умеет его сбрасывать/сохранять, поиск/период/
  пагинация (20 + «Показать ещё») переиспользуются; выполненные процедуры
  здоровья, созданные в 8.8/`markDone`, отображаются в этой истории с датой,
  названием, лекарством и переходом в редактирование записи. Убедиться, что
  переход с Health открывает ветку Дневника и Back возвращает.
- **Files:** `lib/core/features/diary/ui/diary_view_model.dart`,
  `diary_screen.dart`, `lib/app/router.dart`, `routes.dart`,
  `lib/core/features/health/ui/health_screen.dart`, `health_view_model.dart`,
  `lib/core/di/register_core_services.dart`, `lib/l10n/app_ru.arb`,
  `docs/architecture/navigation_and_screens.md`, `test/**`.
- **Тесты:** ссылка с Health открывает Дневник с фильтром health; видны только
  записи выполненных процедур здоровья активного питомца; пагинация >20;
  смена активного питомца меняет историю; сброс фильтра возвращает все записи.

### 8.10 Настройки и «Ещё»: убрать ссылку на Здоровье, справочник лекарств — [x] 2026-12-31

- **Суть:** убрать плитку «Здоровье» из `MoreScreen` (раздел уже в нижнем
  баре); в `SettingsScreen` оставить/оформить переход к справочнику лекарств
  (раздел «Здоровье» → «Лекарства», как справочник категорий: название +
  описание, добавление/редактирование/удаление); проверить, что из формы
  процедуры «Добавить новое лекарство» ведёт в этот же список и возврат
  обновляет выбор; обновить l10n (неиспользуемые ключи health-блока убрать или
  переиспользовать).
- **Files:** `lib/core/features/settings/ui/more_screen.dart`,
  `settings_screen.dart`, `lib/core/features/health/ui/medicines_screen.dart`,
  `medicine_form_screen.dart`, `lib/app/router.dart`, `lib/l10n/app_ru.arb`,
  `docs/architecture/navigation_and_screens.md`, `test/**`.
- **Тесты:** в «Ещё» нет пункта Здоровья; переход Настройки → Лекарства
  работает; форма процедуры → «Добавить новое» открывает список лекарств;
  создание лекарства доступно из настроек; удаление используемого лекарства
  заблокировано.

### 8.11 Видеозаставка: масштаб cover на весь экран — [x] 2026-12-31

- **Суть:** заменить `BoxFit.contain` на `BoxFit.cover` с центрированием в
  `SplashVideoOverlay`, чтобы видео заполняло экран 100% по высоте или ширине с
  обрезкой остатка без чёрных полос; проверить на узких/широких пропорциях,
  сохранить фон заставки и поведение reduce motion/ошибок/пропуска.
- **Files:** `lib/app/splash/splash_video_overlay.dart`,
  `test/app/splash_video_overlay_test.dart`, `docs/architecture/navigation_and_screens.md`.
- **Тесты:** `FittedBox`/`BoxFit.cover` и центрирование, нет `BoxFit.contain`;
  тесты reduce motion/ошибки/пропуска зелёные.

### 8.12 Графики: от реальных значений, без оси от нуля по умолчанию — [x] 2026-12-31

- **Суть:** проверить и зафиксировать поведение графиков PetDiary: диапазон
  значений строится по реальным точкам (минимум/максимум измерений), без
  принудительного нуля по умолчанию; ноль участвует в диапазоне только если он
  реально присутствует в данных/явно задан; пустые корзины не добавляются и не
  превращаются в нули. При необходимости вычислять `minY`/`maxY` для
  `AppLineChart` из реальных значений в presentation-слое (не в домене),
  обновить подписи/тесты графика веса.
- **Files:** `lib/core/features/analytics/ui/analytics_screen.dart`,
  `analytics_view_model.dart`, `lib/core/features/analytics/domain/weight_chart_buckets.dart`,
  `test/core/features/analytics/**`, `test/app/**`,
  `docs/architecture/navigation_and_screens.md`.
- **Тесты:** график веса с весами 12–14 кг имеет диапазон около реальных
  значений (не от 0); при одном/двух измерениях/нулевом значении/явном нуле
  finite range; пустые корзины пропущены; summary/точки только реальные.

### 8.13 Тесты, документация и проверки этапа 8 — [x] 2026-12-31

- **Суть:** сводные/регрессионные тесты этапа 8, актуализация
  `docs/PROJECT.md`, `docs/REPO_CONTEXT.md` (glfuikit 0.4.0),
  `docs/architecture/data_schema.md` (v7), `docs/architecture/notifications.md`
  (звук/беззвучный режим), `docs/architecture/navigation_and_screens.md`
  (иконки, маршруты, Здоровье, Дневник, настройки), `DESIGN.md` (при новых
  паттернах), `TEST_PLAN.md` (append сценариев перед релизным ревью), `PLAN.md`.
  Все строки через `app_ru.arb`; чистка неиспользуемых l10n; generated
  перегенерированы и закоммичены. Гейты: `dart format --output=none
  --set-exit-if-changed lib test tool integration_test`,
  `flutter analyze --fatal-infos`, `dart analyze lib --fatal-infos`,
  `flutter test`, `flutter build apk --release`, `git diff --check`; вопрос
  владельцу о e2e — отдельно перед PR; статусы `[x]` + дата до PR.
- **Files:** `test/**`, `docs/**`, `DESIGN.md`, `TEST_PLAN.md`, `PLAN.md`,
  `lib/l10n/app_ru.arb`.

### 8.14 Повторное использование компонентов glfuikit 0.4.0 — [x] 2026-12-31

- **Суть:** заменить самодельные обёртки на компоненты `glfuikit`: `AppListCard` —
  группировка строк в «Ещё», «Настройках», лекарствах, категориях процедур, Главной
  (забота, последние записи, ближайшие), Здоровье (ближайшие, симптомы), Активности
  («Сегодня», «Пропущенные», «Пропущенные процедуры»), Аналитике (доп. метрики),
  истории кормления/лекарств, уведомлениях, весе и ветпроцедурах паспорта;
  `AppSkeletonList` — первичная загрузка списков (Дневник, Процедуры, лекарства,
  категории, документы, питомцы, уведомления, истории); `AppInlineMessage` — ошибки
  и подсказки (настройки уведомлений, backup, обновления, форма процедуры, пустой
  справочник лекарств); `AppInfoGrid` — сводка Главной, аллергии/хронические болезни
  Здоровья и метрики Аналитики; `AppBreakdownSection` — разбивка записей дневника по
  видам в Аналитике (с кольцевой диаграммой и текстовой альтернативой; в 8.15
  разбивка заменена графиками динамики прогулок и кормления).
- **Files:** `lib/core/features/**/ui/**`, `lib/l10n/app_ru.arb`, `PLAN.md`.
- **Тесты:** существующие widget-тесты зелёные; гейты format/analyze/test/build.

### 8.15 Правки по ручной проверке: динамика прогулок/кормления, история здоровья, одиночные записи — [x] 2026-12-31

- **Суть:** в Аналитике убрана бесполезная разбивка по типам записей, вместо неё
  добавлены два линейных графика по реальным значениям: суммарное время прогулок
  по дням/месяцам/годам и суммарное количество корма по дням/месяцам/годам
  (`AnalyticsTrendPoint/Data`, без нулевой оси по умолчанию). История процедур
  здоровья открывается отдельным маршрутом `/health/history` (переиспользует
  `DiaryScreen` и пагинацию) с новым `DiaryViewModel` и фильтром «Процедуры
  здоровья» при каждом входе с экрана Здоровья — сброс фильтра не сохраняется
  между переходами. Фильтр «Процедуры здоровья» в Дневнике заменён с крупной
  `AppFilterChip` на `AppCheckbox`. Добавлен тип расписания `once` («Один раз»):
  форма из Здоровья по умолчанию открывается с одиночной записью, блокирует
  выбор категории (`AppSelect.enabled: false`), позволяет указать прошедшую или
  будущую дату/время, лекарство и статус «Уже выполнена» (прошедшая дата
  подставляет выполнение автоматически); прошедшая запись сохраняется в истории
  с датой записи, будущая — показывается в «Ближайших» как запланированная.
- **Files:** `lib/core/features/analytics/**`,
  `lib/core/features/diary/ui/diary_screen.dart`,
  `lib/core/features/health/ui/health_screen.dart`, `lib/app/routes.dart`,
  `lib/app/router.dart`, `lib/core/features/procedures/**`,
  `lib/core/presentation/labels.dart`, `lib/l10n/app_ru.arb`,
  `docs/architecture/**`, `TEST_PLAN.md`, `test/**`.
- **Тесты:** динамика прогулок/кормления (суммы по дням, реальные точки),
  повторный вход в историю здоровья снова включает фильтр после сброса, чекбокс фильтра,
  одиночная прошедшая запись (дата в истории) и будущая (planned-вхождение),
  заблокированный селект категории, default «Один раз»; format/analyze/test/build.

### 8.16 Здоровье: вес из паспорта, записи прививок/обработок, подкатегории процедур и правки истории — [x] 2026-12-31

- **Суть:** перенесены с экрана паспорта питомца на экран Здоровья история веса,
  добавление/редактирование взвешиваний (последний вес синхронизируется с
  профилем питомца) и записи прививок/обработок (`health_records`) с кнопкой
  добавления и выбором вида (прививка, дегельминтизация, обработка от блох и
  клещей, осмотр, другое); на Здоровье записи сгруппированы в отдельные блоки
  по видам и не смешиваются с периодическими/одиночными процедурами. В форму
  процедуры здоровья добавлена подкатегория `healthKind` (схема v8,
  `procedures.health_kind`, миграция v7→v8) с тем же набором типов; она
  показывается в «Ближайших процедурах». В истории процедур здоровья скрыт
  фильтр «Вид записи», а тап по записи открывает редактирование через
  собственные маршруты `/health/history/new` и `/health/history/:id/edit` (без
  дублирования page keys и пустого экрана); навигация нижнего бара после
  возврата с истории ведёт в целевые разделы. Обновлён `glfuikit` до `^0.4.1`:
  `AppDatePickerField` controlled, дата выровнена с иконкой календаря, после
  выбора сохраняется формат `formatDate`.
- **Files:** `lib/core/features/health/**`, `lib/core/features/pets/ui/pet_form_screen.dart`,
  `lib/core/features/procedures/**`, `lib/core/database/**`, `lib/app/routes.dart`,
  `lib/app/router.dart`, `lib/core/features/diary/**`, `lib/l10n/app_ru.arb`,
  `drift_schemas/**`, `test/generated_migrations/**`, `docs/**`, `TEST_PLAN.md`, `test/**`.
- **Тесты:** блоки «Прививка/Дегельминтизация/Обработка/Осмотр», история веса и
  добавление взвешивания, подкатегория процедуры сохраняется, тап по записи
  истории открывает форму, возврат и переход по нижнему бару в Дневник, миграция
  v7→v8, 320/360dp; format/analyze/test/build.

### 8.17 Исправления релизного ревью 0.4.0 — [x] 2026-12-31

- **Суть:** закрыты находки `task-reviewer` и `design-reviewer`: при удалении
  питомца его процедуры и вхождения удаляются, уведомления отменяются
  (`PetRepositoryImpl`, `PetFormViewModel` + планировщик), миграция v8 очищает
  процедуры без питомца, `ProcedureScheduler` не планирует orphan-процедуры;
  удаление/перенос взвешивания синхронизирует или очищает вес профиля (общий
  `weight_sync.dart`), удалён мёртвый код веса/ветзаписей из `PetFormViewModel`;
  в Здоровье кнопка истории укорочена («История здоровья»), записи
  прививок/обработок показывают статус и даты в две строки без обрезки,
  пустой блок — один компактный empty-state, диалог взвешивания показывает
  ошибку сохранения и pending; в Дневнике мета начинается с даты/времени и не
  дублирует вид записи; у заблокированного селекта категории добавлена
  подсказка; в Аналитике «Всё» короче для 320dp/1.3 и пустые средние — «—»;
  синхронизированы документация, l10n и `DESIGN.md`; добавлены тесты удаления
  питомца с процедурами, синхронизации веса при удалении, Здоровья на 320/1.3.
  По итогам QA-прогона: кнопка «Добавить запись» перенесена с FAB на Главной
  в карточку приветствия (FAB перекрывал действия процедур), исправлены обрезки
  320dp/1.3 в Аналитике/Дневнике/Здоровье/заголовке Главной; TEST_PLAN TC-028,
  TC-029, TC-031 → PASS.
- **Files:** `lib/core/features/**`, `lib/core/database/**`, `lib/app/router.dart`,
  `lib/l10n/app_ru.arb`, `docs/**`, `DESIGN.md`, `PLAN.md`, `test/**`.
- **Тесты:** `flutter test` (143), format/analyze/build.
