# PetDiary — Дневник питомца

Личный дневник по уходу за собакой: профили питомцев, записи ухода (прогулки, кормление,
лекарства, ветклиника, груминг, игры, дрессировка, заметки), напоминания с системными
уведомлениями, простая аналитика, локальные резервные копии и проверка обновлений.
Offline-first, Android 12+ (minSdk 31), русская локализация, только `glfuikit`.

## Быстрый старт

```bash
cd petdiary
flutter pub get
flutter gen-l10n
dart run build_runner build
flutter run
```

Генерируемые файлы (Drift `*.g.dart`, l10n `app_localizations*.dart`) закоммичены; команды
генерации нужны только после изменения схемы БД или `app_ru.arb`.

## Возможности

- **Главная:** приветствие с питомцем, сводка дня, активные напоминания, последние записи,
  колокольчик in-app уведомлений с бейджем.
- **Дневник:** лента записей с фильтром по питомцу, форма с видом/заголовком/заметками/
  длительностью/датой-временем, редактирование и удаление с подтверждением.
- **Питомцы (из Настроек):** карточки с фото/эмодзи/породой/полом/весом/возрастом; расширенная форма профиля (чип, ветпаспорт, стерилизация, аллергии, хронические болезни, питание, контакты, фото); каскадное удаление связанных данных.
- **Ветпаспорт:** прививки, дегельминтизация, обработки, осмотры; статусы «сделано/запланировано/скоро/просрочено», напоминания за N дней до даты, фото документа, disclaimer.
- **Вес и рост:** история взвешиваний, график, текущий/целевой вес.
- **Кормление:** план корма, расчёт нормы RER×коэффициент (возраст/активность/стерилизация), ручная коррекция, история кормлений.
- **Документы:** ветпаспорт/анализы/чеки с вложениями и сроком действия.
- **Процедуры:** категории процедур (CRUD, удаление используемой блокируется); периодические процедуры — несколько раз в день, по дням недели или с интервалом (дни/недели/месяцы; отсчёт по календарю или от выполнения), явные времена, активность, дата окончания, `requiresData`. На Главной — «Процедуры на сегодня» с отметкой «Выполнено»/«Пропущено» одним тапом; системные уведомления (ежедневные/еженедельные повторяющиеся и одноразовые для интервалов).
- **Аналитика:** 7/30 дней/всё время, метрики и разбивки по видам и питомцам.
- **Уведомления:** системные (разрешения, точные будильники, оптимизация батареи, звук,
  тап-навигация, action-уведомления о backup/обновлении) + in-app лента событий.
- **Настройки:** питомцы (профили), тема (система/светлая/тёмная), уведомления, резервная копия
  (поделиться / сохранить / импортировать с безопасным rollback и перезапуском), версия и
  проверка обновлений GitHub (`garryk3/petdiary`).
- **О приложении:** описание, ограничения, дисклеймер.

## Стек

- Flutter/Dart stable; state — `signals`/`signals_flutter`; MVVM + manual DI.
- SQLite через `drift`/`drift_flutter`; `go_router`; `flutter_localizations`/`intl`.
- UI — `shadcn_flutter` (`ShadcnApp`) + `glfuikit: ^0.3.0` с pub.dev (тема
  `AppThemePalette.cheerful`).
- Уведомления — `flutter_local_notifications`, `timezone`, `flutter_timezone` (логика
  разрешений/настроек адаптирована из FitnessAppAI).
- Backup — `sqlite3` (`VACUUM INTO`), `file_picker`, `share_plus`, SAF-канал в `MainActivity`.
- `package_info_plus`, `url_launcher`, `http`.

## Процессы разработки

- `AGENTS.md` — ядро правил; `docs/` — детали, контекст и архитектура; `DESIGN.md` —
  дизайн-контракт; `PRODUCT.md` — продукт.
- `.agents/agents/` + `.opencode/agents/` — субагенты: `task-reviewer`, `design-reviewer`,
  `plan-review`, `release-manager`, `android-tester`. `.agents/rules/FLUTTER.md` и
  `.agents/skills/` перенесены из FinanseApp и адаптированы.
- Трекеры: `PLAN.md`, `PLAN_ARCHIVE.md`, `TASKS.md`, `TEST_PLAN.md`.
- Гейты: `restrict_raw_flutter` (`dart analyze lib --fatal-infos`), grep-гарды сырых
  виджетов/исключений, `vendor/restrict_raw_flutter` тесты.

## Проверки

```bash
flutter pub get
dart format --output=none --set-exit-if-changed lib test tool integration_test
flutter analyze --fatal-infos
dart analyze lib --fatal-infos
flutter test
flutter build apk --release
```

## Подпись и публикация

- Release подписывается **временным ключом** из git (`android/key.properties`,
  `android/app/upload-keystore.jks`); ключ несекретный и подлежит замене перед Google Play.
  Без файла ключа сборка откатывается на debug-подпись.
- Первая установка поверх debug-сборки требует `adb uninstall com.example.petdiary`
  (данные заранее сохранить резервной копией).
- CI (`.github/workflows/ci.yml`): format, analyze, `dart analyze lib`, vendor
  `restrict_raw_flutter`, grep-гарды, `flutter test`, `flutter build apk --release`,
  артефакт APK.
- Release (`.github/workflows/release.yml`): тег `v*` → сборка APK с версией из тега
  (versionCode из `pubspec.yaml`) → GitHub Release с `app-release.apk`.

## Лицензия

Личный проект; см. условия репозитория.
