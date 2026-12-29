# AGENTS.md — ядро правил PetDiary

Краткие правила, нужные каждой сессии. Детали по ссылкам:
- `docs/AGENTS_DETAILS.md` — окружение, generated-код, протокол `TASKS.md`, запуск `android-tester`/`design-reviewer`, симлинки opencode.
- `docs/REPO_CONTEXT.md` — контекст репозитория для субагентов (читают целиком при старте).
- `docs/PROJECT.md` — стек и принятые решения. `DESIGN.md` — визуальная система. `PRODUCT.md` — продукт.

## Repo layout

- **Git root = Flutter package root** (`pubspec.yaml`, `lib/`, `test/`, `integration_test/`). Все `flutter`/`dart` команды — из корня.
- Трекеры: `PLAN.md` (живой план), `PLAN_ARCHIVE.md` (архив этапов), `TASKS.md` (ящик пользователя), `TEST_PLAN.md` (накопительный тест-план, ведёт `android-tester`).
- Дизайн-система — **только `glfuikit`** (`package:glfuikit/glfuikit.dart`, pub.dev `glfuikit: ^0.3.0`, исходный репозиторий `garryk3/flutter-uikit`). Никаких других дизайн-систем. App-специфичные токены — только `lib/app/theme/` (`AppBrandTheme` — весёлая палитра `AppThemePalette.cheerful`, `appThemeModeOf`, `AppSplashTheme`).
- `.agents/`: `rules/FLUTTER.md` (стиль/state), `skills/` (скиллы), `agents/` (субагенты). `rules/FLUTTER.md` соблюдать: native-first state (signals, `ChangeNotifier`, `ValueNotifier`), **без Riverpod/Bloc/GetX**, MVVM, manual DI.
- Фичи — `lib/core/features/<feature>/{domain,data,logic,ui}`: `pets`, `diary`, `procedures`, `home`, `analytics`, `notifications`, `backup`, `settings`, `app_info`. Общие сервисы уведомлений — `lib/core/notifications/`.

## Как читать PLAN.md

**Не читать целиком** — найди секцию задачи (`grep -n -E '^### NN\.' PLAN.md`) и прочитай только её диапазон (`sed -n 'A,Bp' PLAN.md`). Статус задачи (`[x]` + дата) обновляется при завершении, **до открытия PR**. Рабочий план задачи записывается в `PLAN.md` **до начала кода**.

## Commands (CI in `.github/workflows/ci.yml` is the source of truth)

```sh
flutter pub get
dart format --output=none --set-exit-if-changed lib test tool integration_test
flutter analyze --fatal-infos
dart analyze lib --fatal-infos   # гейт restrict_raw_flutter; таргет `lib` ОБЯЗАТЕЛЕН
flutter test
flutter build apk --release
```

- Single test: `flutter test test/<path>_test.dart`.
- e2e (`integration_test/`) в CI не прогоняются — локально `flutter test integration_test -d linux`.
- Stack: Flutter/Dart stable (без пина), `drift`/`drift_flutter`, `signals`/`signals_flutter`, `go_router`, `flutter_local_notifications` + `timezone`/`flutter_timezone`, `flutter_localizations` + `intl`, UI-ядро `shadcn_flutter` (`ShadcnApp`), виджеты и тема — из `glfuikit`. Окружение и подводные камни — `docs/AGENTS_DETAILS.md`.

## Workflow & conventions

- Язык репо — русский: `PLAN.md`, commit messages (`task/NN.NN: <описание> (#PR)`), UI-строки — только через `lib/l10n/app_ru.arb`.
- **Модель этапа — релизная ветка:** этап ведётся в `release/<version>` от `main`, где `<version>` — полная версия следующего релиза приложения (не номер этапа плана). Задача = ветка `task/<NN.NN>-<slug>` от `release/<version>` → PR **в `release/<version>`** → зелёный CI → squash merge, в порядке зависимостей. Перед коммитом/PR ветка синхронизируется с `origin/release/<version>` через **`git merge origin/release/<version>` (никогда не `rebase`)**.
- **Пока проверяется PR — не простаивать:** статус CI/ревью контролирует watcher PR, а в это время начинай следующую задачу этапа в новой ветке. Независимые задачи ветвятся от `release/<version>`; зависимые — от ветки открытого PR (stack).
- **Перед открытием PR — проверить очередь:** незакрытые PR с зелёным CI сначала смержить, потом открывать следующий.
- **Состояние задачи в `PLAN.md` — до открытия PR, а не после.**
- **Перед PR спросите пользователя, запускать ли e2e** (`flutter test integration_test -d linux`). Молча не запускать и не пропускать вопрос нельзя.
- **Перед публикацией релизного тега спросите владельца, нужен ли полный QA-прогон android-tester** (~час; иначе релиз на unit-тестах и CI). Отказ не блокирует релиз; молчать нельзя.
- **Гейты ревью (субагенты, `.agents/agents/`) — один раз на релиз, в релизной ветке:**
  - Перед слиянием `release/<version>` → `main` — **`task-reviewer`** по релизному диффу (`git diff --name-status origin/main...release/<version>`); вердикт `DO NOT SHIP` блокирует слияние.
  - Если в релизе есть UI-изменения в `lib/` — также **`design-reviewer`** по тем же diff-файлам; вердикт `REDESIGN REQUIRED` блокирует, а не закрытые `High` из `APPROVE WITH FIXES` обязательны до слияния в `main`.
  - Область ревью — только изменённые/новые файлы; generated исключён (`*.g.dart`, `*.mocks.dart`, `lib/l10n/app_localizations*.dart`, `drift_schemas/**`). Ревьюеры **не** запускают полный `flutter test`/`flutter analyze` — только точечные проверки под гипотезу; родитель передаёт им готовый дифф/список файлов.
  - **Перед релизом — `plan-review`** (задачи с `[x]`+датой и рабочими планами в `PLAN.md`).
  - **Слияние и публикация — `release-manager`**: `release/<version>` → `main`, версия, тег; **после релиза** сжимает `PLAN.md` (завершённые этапы → `PLAN_ARCHIVE.md`).
  - **`android-tester` коротким прогоном** дополняет `TEST_PLAN.md` (только append сценариев) — **пачкой на этап** (перед релизным ревью), не после каждой задачи.
- **UI — только через `glfuikit`** (`package:glfuikit/glfuikit.dart`): заголовки секций — `AppSection`/`AppSectionHeader`, primary CTA — `AppButton` (без градиентов), карточки/списки — `AppCard`/`AppListTile`, формы — `AppFormSection`/`AppTextField`/`AppSelect`, диалоги — `showAppDialog`/`AppConfirmDialog`. Каталог контрактов — `docs/design/README.md`. Правила запрета сырых виджетов — в `analysis_options.yaml` и CI-гейтах; зоны исключения — `lib/app/theme/**`, `lib/app/splash/**` (если появится), `test/**`, `integration_test/**`.
- Generated-код коммитится (Drift `*.g.dart`, l10n `app_localizations*.dart`) — команды и тонкости: `docs/AGENTS_DETAILS.md`.
- Перед коммитом проверять `git diff --check`.
