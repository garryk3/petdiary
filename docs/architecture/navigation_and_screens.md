# Навигация, экраны и состояния

Все видимые строки — из `app_ru.arb`; route names/paths не локализуются.

## Shell и нижний бар

Пять primary destinations в фиксированном порядке (`AppNavigationBar`, плавающая полупрозрачная «пилюля» с blur, max 480dp, только иконки + tooltip/Semantics, без подписей). Раздел «Питомцы» в бар не входит — открывается из Настроек (`/more/settings` → «Питомцы»):

| Index | Label | Icon | Path |
|---|---|---|---|
| 0 | Главная | `house` | `/` |
| 1 | Дневник | `bookHeart` | `/diary` |
| 2 | Процедуры | `listChecks` | `/procedures` |
| 3 | Аналитика | `chartColumn` | `/analytics` |
| 4 | Ещё | `ellipsis` | `/more` |

- `StatefulShellRoute.indexedStack` сохраняет стек каждой ветки.
- `ShellScreen` повторяет finanseapp-поведение: tap по «Главной» ведёт на корень и очищает историю; повторный tap по текущему разделу возвращает на root; корневая страница ветки показывает стрелку «назад» через `AppNavigationBackScope`, если есть история переходов между ветками; системный Back возвращает в предыдущую ветку.
- Контент уходит под бар; `AppListView`/`AppBottomInset` учитывают `AppScaffold.bottomContentInsetOf`; FAB поднят над баром.
- Secondary-экраны формы открываются `context.push`, показывают back button и не добавляют второй бар.

## Карта маршрутов

| Name | Path | Экран |
|---|---|---|
| home | `/` | `HomeScreen` (приветствие, сводка дня, напоминания, последние записи, колокольчик) |
| diary | `/diary` | `DiaryScreen` (лента записей, фильтр по питомцу, FAB) |
| entry-new | `/diary/new` | `DiaryEntryFormScreen` (create) |
| entry-edit | `/diary/:id/edit` | `DiaryEntryFormScreen` (edit; невалидный id → NotFound) |
| pets | `/pets` | `PetsScreen` (root-route из Настроек; список карточек, FAB) |
| pet-new | `/pets/new` | `PetFormScreen` (create) |
| pet-edit | `/pets/:id/edit` | `PetFormScreen` — «Паспорт питомца»: профиль/промеры/фото, история веса с графиком, выполненные процедуры ветпаспорта; добавление взвешивания диалогом, переходы к формам веса/процедур |
| procedures | `/procedures` | `ProceduresScreen` (список, активность, FAB, кнопка категорий) |
| procedure-new | `/procedures/new` | `ProcedureFormScreen` (create) |
| procedure-edit | `/procedures/:id/edit` | `ProcedureFormScreen` (edit + delete) |
| procedure-categories | `/procedure-categories` | `ProcedureCategoriesScreen` (категории, CRUD) |
| procedure-category-new | `/procedure-categories/new` | `ProcedureCategoryFormScreen` (create) |
| procedure-category-edit | `/procedure-categories/:id/edit` | `ProcedureCategoryFormScreen` (edit + delete, блокировка при использовании) |
| analytics | `/analytics` | `AnalyticsScreen` (периоды 7/30/всё, метрики, разбивки) |
| more | `/more` | `MoreScreen` (Настройки, О приложении) |
| settings | `/more/settings` | `SettingsScreen` (тема, уведомления, backup, обновления) |
| about | `/more/about` | `AboutScreen` |
| notifications | `/notifications` | `NotificationsScreen` (root push, лента, «Прочитать все», очистка при уходе) |
| health | `/health` | `HealthScreen` (ветпаспорт: статусы, disclaimer) |
| health-new | `/health/new` | `HealthFormScreen` (create) |
| health-edit | `/health/:id/edit` | `HealthFormScreen` (edit + delete) |
| weight | `/weight` | `WeightScreen` (вес, целевой вес, график `AppLineChart`, список) |
| weight-new | `/weight/new` | `WeightFormScreen` (create) |
| weight-edit | `/weight/:id/edit` | `WeightFormScreen` (edit + delete) |
| feeding | `/feeding` | `FeedingScreen` (план кормления, расчёт нормы, история) |
| documents | `/documents` | `DocumentsScreen` (документы с вложениями) |
| document-new | `/documents/new` | `DocumentFormScreen` (create) |
| document-edit | `/documents/:id/edit` | `DocumentFormScreen` (edit + delete) |
| not-found | `/not-found` | `NotFoundScreen` |

`errorBuilder` и невалидные id ведут в `NotFoundScreen` с кнопкой «На главную»; stack trace и сырые исключения не показываются. Неизвестные маршруты не роняют приложение.

## Состояния экранов

- `loading`: `AppSkeleton` в форме контента (без бесконечной анимации).
- `data`: immutable snapshot из streams; списки с осмысленными ключами/семантикой.
- `empty`: `AppEmptyState` с объяснением и одним CTA (добавить питомца/запись/напоминание).
- `error`: `AppErrorState` + Retry.
- `busy`: `AppButton(pending)`/`AppSwitch` блокируют повтор; форма остаётся открытой при ошибке.
- Формы: `AppFormSection` + поля; ошибки inline; успех → `showAppSnackBar` + pop; ошибка остаётся на форме.
- Удаление — `AppConfirmDialog(destructive: true)`; импорт backup — confirm + blocking restart dialog.
- Доступность: 320dp, font scale 1.3, dark/light, системный Back, IME/safe area.

## Забота о питомце

- «Процедуры»: пользовательские категории (название, эмодзи); периодические процедуры — несколько раз в день (`daily` + явные времена), по дням недели (`weekly` + маска + времена), с интервалом N дней/недель/месяцев (`interval`, отсчёт по календарю или от выполнения); активность, дата начала/окончания, `requiresData`; список активных с переключателем и редактированием. На Главной блок «Процедуры на сегодня»: отметка «Выполнено»/«Пропустить» одним тапом (для `requiresData` — короткий диалог заметки), статусы `Запланировано/Выполнено/Пропущено`. Удаление категории, используемой процедурами, блокируется.
- «Ветпаспорт»: прививки/дегельминтизация/обработка/осмотр; статусы «Сделано/Запланировано/Скоро/Просрочено»; напоминание за N дней до следующей даты (09:00). Disclaimer о том, что приложение не заменяет ветеринара.
- «Паспорт питомца» (объединены профиль, вес и ветпаспорт): все данные питомца (кличка, фото, порода, пол, дата рождения, окрас, чип/клеймо, ветпаспорт, стерилизация, аллергии, хронические болезни, питание, контакты, вес при рождении/текущий/целевой, рост в холке, обхват груди/шеи, длина спины), история веса с графиком `AppLineChart` и добавлением взвешивания, список выполненных процедур ветпаспорта со статусами и переходом к редактированию/добавлению. Фото отображается на Главной и в списке питомцев.
- «Кормление»: план (тип корма, бренд, ккал/100 г, упаковка, активность, ручная норма), расчёт RER×коэффициент (щенки/взрослые/пожилые, стерилизация, активность), ручная корректировка, история кормлений из дневника, переход к созданию напоминания.
- «Документы»: ветпаспорт/анализы/чеки/другое, дата, срок действия, вложение (фото/файл копируется в приватный `attachments/`).

## Уведомления в приложении

- Колокольчик с бейджем непрочитанных в шапке Главной (`NotificationBell`).
- Экран `/notifications`: скелетон, ошибка с retry, пустое состояние, лента; непрочитанные выделены `selected`; «Прочитать все»; после ухода лента мягко очищается (`clearedAt`), dedupe-ключи сохраняются.
- `notificationSettings` в `/more/settings`: статус уведомлений/точных будильников/оптимизации батареи, кнопки запроса; статус перечитывается при возврате в приложение (`AppLifecycleState.resumed`).
