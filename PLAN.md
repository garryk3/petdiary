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
| 3 | Профиль питомца, ветпаспорт, вес, кормление, документы | 3.1–3.6 | ✅ | 2026-12-29 |
| 4 | Периодические процедуры: категории, расписания, вхождения, быстрые отметки, уведомления | 4.1–4.4 | ✅ | 2026-12-29 |
| 5 | Единый паспорт питомца, промеры, фото, иконки категорий | 5.1–5.2 | ✅ | 2026-12-29 |
| 6 | Активный питомец, аналитика и кормление по активному питомцу, предустановленные прогулка/кормление, вложения в БД, иконка и видеозаставка | 6.1–6.8 | ✅ | 2026-12-30 |
| 7 | Старт, Главная, Аналитика, Дневник, Кормление, Здоровье, лекарства, график веса, пропущенные процедуры, иконка Здоровья в баре, исправления ревью 0.3.0 и фильтры Дневника | 7.1–7.18 | ✅ | 2026-12-30 |
| 8 | glfuikit 0.4.0→0.4.1, сворачиваемые фильтры и активный питомец, звук и беззвучный режим напоминаний, иконки, здоровье и лекарства в процедурах, история процедур, заставка cover, графики от реальных значений | 8.1–8.17 | ✅ | 2026-12-31 |

## Этап 2 — Интеграционный e2e и Android QA (ожидает запроса владельца)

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
