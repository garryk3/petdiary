# docs/PROJECT.md — технический контекст PetDiary

Документ содержит краткий стек и ссылки на нормативные контракты. Живые задачи и статусы — только в `PLAN.md`.

## Стек

- Flutter / Dart stable без пина; Android 12+ (minSdk 31), Linux desktop — для e2e/widget-тестов.
- `signals` + `signals_flutter`, MVVM; Riverpod/Bloc/GetX запрещены.
- SQLite через Drift (`drift_flutter`); generated Drift и l10n коммитятся.
- `go_router`, `flutter_localizations` + `intl`, русская локаль.
- Manual DI через конструкторы, feature-first внутри `lib/core/features/`.
- UI-ядро `shadcn_flutter` (`ShadcnApp.router`); дизайн-система — пакет `glfuikit ^0.4.1` (`package:glfuikit/glfuikit.dart`): `AppPeriodField`, `AppCollapsibleFilterPanel`, `AppScrollAwareArea/Header/Section` и др.
- Тема — «весёлая» палитра `AppThemePalette.cheerful` (тёплые кремовые поверхности + коралловый/бирюзовый/ягодный акценты; WCAG AA в светлой и тёмной темах), задана в `glfuikit` и подключена через `AppBrandTheme.palette`. Никаких других дизайн-систем.
- Системные уведомления — `flutter_local_notifications` + `timezone` + `flutter_timezone`; разрешения/точные будильники/оптимизация батареи адаптированы из FitnessAppAI. In-app лента уведомлений — Drift-таблица `notifications`, колокольчик с бейджем.
- Backup — полный SQLite snapshot (`VACUUM INTO`), импорт с candidate-валидацией, rollback и перезапуском приложения.
- Обновления — ручная проверка GitHub latest release (`garryk3/petdiary`), открытие APK/страницы релиза во внешнем браузере.
- Подпись — временный upload-ключ (`android/app/upload-keystore.jks`, `android/key.properties` в git); заменяется перед публикацией в Google Play. Первая установка поверх debug-подписи требует одноразового `adb uninstall`.

## Архитектурные контракты

- `docs/architecture/README.md` — границы слоёв и правила импортов.
- `docs/architecture/data_schema.md` — таблицы Drift (`pets`, `diary_entries`, `reminders`, `notifications`, `app_settings`), версия схемы, `application_id`.
- `docs/architecture/navigation_and_screens.md` — 6 primary-разделов, routes, экраны, состояния.
- `docs/architecture/backup_and_updates.md` — экспорт/импорт SQLite, rollback, GitHub Updates.
- `docs/architecture/notifications.md` — системные уведомления (разрешения, настройки, точные будильники, батарея, планирование, payload, in-app лента).
- `docs/design/README.md` — контракты `glfuikit` (копия `doc/` пакета).
- `../DESIGN.md` — визуальная система PetDiary.

## Ключевые решения

- Периодические процедуры: пользовательские категории, расписания `daily` (несколько явных времён), `weekly` (дни недели + времена), `interval` (N дней/недель/месяцев, якорь `fixed` по календарю или `completion` от выполнения), вхождения `procedure_occurrences` с `done/skipped`, быстрые отметки на Главной, уведомления `scheduleDaily`/`scheduleWeekly`/`scheduleOneShot`. Старые `reminders` удалены в схеме v3.
- Домен: профили питомцев (имя, порода, дата рождения, вес, заметки, эмодзи); записи дневника (прогулка, кормление, лекарство, ветклиника, груминг, игра, дрессировка, заметка) с датой/временем и опциональной длительностью; напоминания (вид, питомец, время, маска дней недели, включено); in-app уведомления (тип + payload + dedupeKey).
- Удаление питомца каскадно удаляет его записи и напоминания (в транзакции).
- Системные напоминания планируются на каждый выбранный день недели (`dayOfWeekAndTime`), id = `reminderId * 10 + weekday`; при отсутствии точных будильников используется inexact с fallback при `exact_alarms_not_permitted`.
- Мгновенные системные уведомления (`showActionNotification`) отправляются о сохранении/импорте резервной копии и о найденном обновлении; in-app лента пополняется событиями «питомец добавлен», «запись добавлена», «напоминание создано», «резервная копия», «обновление».
- Backup проверяется до закрытия рабочей БД; `application_id = PDRY (0x50445259)`; `schemaVersion = 8`. Rollback snapshot восстанавливает прежние данные при любой ошибке replace/reopen.
- Импорт и обновления находятся в Settings (`/more/settings`); после успешного импорта — blocking restart dialog.
- Приложение работает без сети; сеть нужна только для проверки обновлений на GitHub.

## Окружение

- Android-эмулятор: любой доступный AVD (x86_64, Android 16); SDK `~/Android/Sdk`; JDK 21. Детали — `docs/AGENTS_DETAILS.md`.
- Integration: `flutter test integration_test -d linux`, только после вопроса владельцу перед PR; в CI не запускается.
- Зависимость `glfuikit: ^0.4.1` (pub.dev, исходный `garryk3/flutter-uikit`) с палитрой `AppThemePalette.cheerful`.
