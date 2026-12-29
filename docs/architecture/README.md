# Архитектура PetDiary

Комплект является контекстом для реализации. Не нужно читать весь `PLAN.md`: исполнитель открывает только свою задачу и указанные в ней разделы.

## Порядок чтения

1. `../../PRODUCT.md` — пользователь, скоуп, ограничения.
2. `data_schema.md` — таблицы Drift, версия схемы, `application_id`.
3. `navigation_and_screens.md` — маршруты, экраны, состояния.
4. `backup_and_updates.md` — экспорт/импорт SQLite, rollback, GitHub Updates.
5. `notifications.md` — системные и in-app уведомления.
6. `../design/README.md` — контракты `glfuikit` (копия `doc/` пакета).
7. `../../DESIGN.md` — визуальная система PetDiary.

## Канонические решения

- Feature-first: `lib/core/features/<feature>/{domain,data,logic,ui}`.
- MVVM: View → ViewModel на `signals` → repository/use case → DAO → Drift.
- Manual DI: singleton для БД и stateless-репозиториев/сервисов, factory для ViewModel (`lib/core/di/register_core_services.dart`, фабрики экранов в `lib/main.dart` и `lib/app/router.dart`).
- Domain не импортирует Flutter/Drift/signals; data не импортирует UI/l10n; UI не импортирует Drift/DAO; feature A.ui не импортирует feature B.ui.
- UIKit (`glfuikit`) не зависит от домена приложения; feature View преобразует domain в строки/пресентационные значения.
- Все видимые строки — `app_ru.arb`; даты/время форматирует `lib/core/presentation/date_formatter.dart`; подписи видов — `lib/core/presentation/labels.dart`.
- Генерация: Drift `*.g.dart` и l10n `app_localizations*.dart` коммитятся.

## Границы импортов

Разрешено:

```text
app → features.ui + core.di + glfuikit + l10n
features.*.ui → собственный domain/logic + core.presentation + glfuikit + l10n
features.*.logic → domain + интерфейсы других features через domain
features.*.data → собственный domain + core.database + внешние пакеты
core.database → converters + tables + daos
core.notifications → flutter_local_notifications/timezone + core.log
```

Запрещено:

```text
domain → Flutter / drift / signals
ui → drift / app_database / DAO
data → widgets / AppLocalizations / GoRouter
feature A.ui → feature B.ui
feature A.data → feature B.data
```

Для оркестрации двух features используется публичный command в `logic` или интерфейс `domain`; DI связывает реализацию в `main.dart`.

## Definition of Done любой реализации

- Изменены только файлы задачи и необходимые общие регистрации/l10n.
- Сначала добавлен failing test, затем минимальная реализация.
- Generated Drift/l10n и schema dump обновлены и включены в diff, когда менялись источники.
- Проходят format, оба analyze-гейта (`flutter analyze --fatal-infos`, `dart analyze lib --fatal-infos`), `flutter test`, `flutter build apk --release`.
- Ревью — один раз на релиз по диффу `origin/main...release/<version>` (generated исключён).
- Перед PR владельцу задан отдельный вопрос о запуске e2e; статус задачи обновлён в `PLAN.md` до PR; ветка синхронизируется только merge, не rebase.
