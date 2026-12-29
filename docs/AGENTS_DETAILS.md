# docs/AGENTS_DETAILS.md — детали правил для агентов (читается по ссылке из AGENTS.md)

## Окружение

- Android-эмулятор: подходит **любой доступный AVD** (x86_64, Android 16); имя не пинить — первый из `~/Android/Sdk/emulator/emulator -list-avds`. adb: `~/Android/Sdk/platform-tools/adb`.
- JDK: Temurin 21 (Gradle 9.1 не поддерживает Java 25 из bundled `jbr` Android Studio). Пин — `~/.gradle/gradle.properties` → `org.gradle.java.home`, `JAVA_HOME`/`PATH`, `flutter config --jdk-dir`.
- **Flutter в CI — плавающий stable, БЕЗ пина**; локальный SDK может отставать от CI.
- Integration-тесты (`integration_test/`) в CI НЕ прогоняются. Локально — на Linux desktop: `flutter test integration_test -d linux` (холодный прогон пересобирает desktop-бандл).
- **Пакет `glfuikit`:** подключается pub-зависимостью `glfuikit: ^0.3.0` с pub.dev (палитра `AppThemePalette.cheerful`; исходный репозиторий `garryk3/flutter-uikit`), поэтому CI делает обычный `flutter pub get`. Для локальной правки пакета можно временно переключить зависимость на `path: ../flutter-uikit`, но коммитить только pub-зависимость.

## Generated code (commit it, CI never regenerates)

- Drift: `lib/core/database/app_database.g.dart` via `dart run build_runner build`. После изменения схемы — дамп `drift_schemas/drift_schema_v<N>.json` (`dart run drift_dev schema dump lib/core/database/app_database.dart drift_schemas/drift_schema_v1.json`). Аннотацию `@DriftDatabase` держать на классе БД. Если build_runner отдаёт stale — `rm -rf .dart_tool/build` и пересборка.
- l10n: `lib/l10n/app_localizations*.dart` генерируются из `lib/l10n/app_ru.arb`; коммитятся и исключены из анализа (`flutter gen-l10n` или автозапуск через `generate: true`).
- После изменения таблиц с конвертерами (`LocalDateConverter`, `UtcTimestampConverter`) нужные типы/конвертеры должны быть импортированы в `app_database.dart` — generated part видит только его импорты.

## Симлинки opencode

`opencode` грузит markdown-агентов только из `.opencode/agents/` (gitignored). Держим их симлинками на `.agents/agents/`:

```sh
mkdir -p .opencode/agents
ln -sf ../../.agents/agents/task-reviewer.md   .opencode/agents/task-reviewer.md
ln -sf ../../.agents/agents/plan-review.md     .opencode/agents/plan-review.md
ln -sf ../../.agents/agents/release-manager.md .opencode/agents/release-manager.md
ln -sf ../../.agents/agents/android-tester.md  .opencode/agents/android-tester.md
ln -sf ../../.agents/agents/design-reviewer.md .opencode/agents/design-reviewer.md
```

## Работа с TASKS.md (входной ящик пользователя)

- `TASKS.md` (repo root) — локальный ящик для новых пожеланий (файл в git, с шапкой-инструкцией).
- При новом запросе с задачами: сначала запланировать (рабочий план в `PLAN.md` до реализации), перенести задачи в `PLAN.md` (секция текущего этапа, `### NN.NN`), очистить `TASKS.md` (оставить шапку и отметку «задачи перенесены в PLAN.md, этап NN»). Файл не удалять и коммитить вместе с PLAN.md.
- Реализация — по обычной конвенции: ветка `task/NN.NN-<slug>` → PR → зелёный CI → squash merge.

## Релизная ветка и ревью (один раз на релиз)

- Этап ведётся в `release/<version>` от `main`; задачи (`task/<NN.NN>-<slug>`) вливаются в неё squash-merge после зелёного CI. Слияние `release/<version>` → `main` — только после релизного ревью.
- Ревью-гейты: `task-reviewer`, при UI-изменениях также `design-reviewer`, перед релизом — `plan-review`. Дифф — `git diff --name-status origin/main...release/<version>`; generated исключён (`*.g.dart`, `*.mocks.dart`, `lib/l10n/app_localizations*.dart`, `drift_schemas/**`).
- Ревьюерам передавайте дифф/список файлов прямо в промпте; полный `flutter test`/`flutter analyze` они не гоняют — только точечные проверки.
- `release-manager` сливает `release/<version>` в `main` (merge-коммит), поднимает версию/тег и сжимает `PLAN.md`.

## Как запустить тестировщика (`android-tester`)

- **Короткий прогон (append сценариев):** пачкой на этап перед релизным ревью — «запусти android-tester: добавь тест-кейсы для этапа <NN>». Агент дописывает сценарии в `TEST_PLAN.md` (TC-<NNN>, шаги, ожидаемый результат), полный прогон НЕ выполняет.
- **Полный QA-прогон:** «запусти android-tester: проверь все экраны». Агент поднимет эмулятор, соберёт debug APK, обойдёт экраны, придумает stress-сценарии и запишет каждый сценарий в `TEST_PLAN.md`.
- **Задачи на фикс:** дефекты (`FAIL`/`BLOCKED`) агент заводит как новую задачу в `PLAN.md` (продолжая нумерацию, без `✅`) — краткое описание, причина, ссылка на TC. Код не чинит.
- Ручной запуск вне агента: см. `.agents/agents/android-tester.md` (окружение, UI-взаимодействие, протокол).

## Как запустить дизайн-ревью (`design-reviewer`)

- Агент `.agents/agents/design-reviewer.md` — ревью UI против `DESIGN.md` по методу `impeccable` (native-референсы `audit.native.md`/`android.md`).
- Запуск: «запусти design-reviewer: ревью экрана <путь в lib/core/features/.../ui/>» (или ветки/задачи `NN.NN`). Формат отчёта, шкала severity и правила отсечения — в самом агенте; код агент не правит.
- Область по умолчанию — только изменённые/новые UI-файлы релиза; generated исключён; фокус 1–3 экрана/компонента.
- В opencode суб-агенты второго уровня недоступны (лимит глубины 1) — штатный режим двухфазный инлайн: вывод фазы A фиксируется текстом до детерминированной фазы B.
- Скриншоты: если эмулятор доступен (`adb devices`) — агент снимает их сам; иначе ревью по коду с пометкой «без визуального подтверждения».

## Особенности PetDiary

- Тема — `AppThemePalette.cheerful` из `glfuikit 0.3.0`: кремовые поверхности, коралловый primary, бирюзовый secondary, ягодный tertiary; контраст проверяется тестом палитры в пакете `glfuikit`.
- `SystemNotificationService` (адаптация FitnessAppAI): `initialize`, `checkPermissions`, `requestNotificationsPermission`, `requestExactAlarmsPermission`, `scheduleWeekly` (exact → inexact fallback), `cancel`, `showActionNotification`, тап payload `reminder:<id>`/`action:<type>`.
- `BatteryOptimizationGateway` — `MethodChannel('com.example.petdiary/battery')`; `MainActivity` также обслуживает `com.example.petdiary/file_saver` (`ACTION_CREATE_DOCUMENT`).
- Manifest: `POST_NOTIFICATIONS`, `USE_EXACT_ALARM`, `SCHEDULE_EXACT_ALARM`, `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS`, `RECEIVE_BOOT_COMPLETED`, `VIBRATE`, `WAKE_LOCK`, `INTERNET`; receivers плагина уведомлений; `res/raw/keep.xml` сохраняет иконку/звук при R8.
- Временный release-ключ — `android/key.properties` + `android/app/upload-keystore.jks` (в git намеренно; заменить перед Google Play; CN `PetDiary Temp`, SHA-256 `BA:0A:54:78:21:D3:8F:0D:7D:FC:93:00:41:2E:82:DA:71:A7:6D:94:76:F4:E7:86:C5:94:34:94:20:5E:3A:6E`). Релизный APK подписывается этим ключом; `flutter build apk --release` — обязательный гейт CI.
