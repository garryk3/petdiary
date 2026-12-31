# Схема данных (Drift v8)

`appDatabaseSchemaVersion = 8`, `appDatabaseApplicationId = 0x50445259` (`PDRY`). БД открывается через `driftDatabase(name: 'petdiary')`; production-путь — `<applicationDocuments>/petdiary.sqlite` (`app_database_path.dart`). Timestamps — UTC ISO-8601 TEXT с микросекундами (`UtcTimestampConverter`); календарные даты — `yyyy-MM-dd` TEXT (`LocalDateConverter`).

## `pets`

| Колонка | Тип | Правила |
|---|---|---|
| `id` | INTEGER PK autoincrement | |
| `name` | TEXT | непустое в UI/VM |
| `breed` | TEXT | default `''` |
| `birth_date` | TEXT nullable | `LocalDate` |
| `weight_grams` | INTEGER nullable | вес в граммах (>0, ≤500 кг в VM) |
| `notes` | TEXT | default `''` |
| `emoji` | TEXT | default `🐶` |
| `created_at`, `updated_at` | TEXT | UTC timestamp |
| `sex` | TEXT | `unknown|male|female` (v2) |
| `chip_number`, `vet_passport_number`, `color` | TEXT | v2 |
| `sterilized` | BOOLEAN | default false (v2) |
| `allergies`, `chronic_diseases`, `feeding_notes` | TEXT | v2 |
| `owner_contact`, `vet_contact` | TEXT | v2 |
| `birth_weight_grams`, `target_weight_grams` | INTEGER nullable | v2 |
| `height_cm`, `chest_cm`, `neck_cm`, `back_length_cm` | INTEGER nullable | промеры питомца (v4) |
| `photo_path` | TEXT nullable | ссылка на фото: `db:<id>` в таблице `attachments` (v5) или устаревший файловый путь (v2) |

## `diary_entries`

Индекс `diary_entries_pet_occurred(pet_id, occurred_at)`.

| Колонка | Тип | Правила |
|---|---|---|
| `id` | INTEGER PK autoincrement | |
| `pet_id` | INTEGER FK → `pets.id` | обязателен; каскадное удаление в `PetRepositoryImpl.delete` (транзакция) |
| `kind` | TEXT | `walk|feeding|medication|vet|grooming|play|training|symptom|note` |
| `title` | TEXT | при пустом UI подставляет локализованный вид |
| `notes` | TEXT | default `''` |
| `duration_minutes` | INTEGER nullable | 1…1440 (прогулки) |
| `amount_grams` | INTEGER nullable | граммы корма (v5) |
| `medicine_id` | INTEGER nullable | справочник `medicines` для записи вида `medication` (v6); индекс `diary_entries_medicine(medicine_id)` |
| `procedure_id` | INTEGER nullable | процедура, выполнением которой создана запись (v7); индекс `diary_entries_procedure(procedure_id)` |
| `occurred_at` | TEXT | UTC timestamp |
| `created_at`, `updated_at` | TEXT | UTC timestamp |

## `notifications` (in-app лента)

Индекс `notifications_read_at(read_at)`; `dedupe_key` UNIQUE.

| Колонка | Тип | Правила |
|---|---|---|
| `id` | INTEGER PK autoincrement | |
| `type` | TEXT | `petAdded|entryAdded|reminderCreated|backupSaved|backupImported|updateAvailable` |
| `occurred_on` | TEXT | `LocalDate` |
| `created_at` | TEXT | UTC timestamp |
| `read_at` | TEXT nullable | |
| `cleared_at` | TEXT nullable | мягкая очистка после просмотра; строка остаётся для dedupe |
| `dedupe_key` | TEXT unique | повторный `addIfAbsent` не создаёт дубль |
| `payload_json` | TEXT | JSON; тексты формируются в UI |

## `app_settings`

| Колонка | Тип | Правила |
|---|---|---|
| `key` | TEXT PK | `themePreference` и др. |
| `value` | TEXT | |
| `updated_at` | TEXT | UTC timestamp |

## `procedure_categories` (v3, v5)

`id, name, emoji` (ключ стандартной иконки Lucide: `pawPrint`, `footprints`, `utensils`, `scissors`, `pill`, `syringe`, `stethoscope`, `bath`, `gamepad2`, `graduationCap`, `heartPulse`, `bone`, `dog`, `shieldCheck`, `clipboardList`, `droplet`; старые эмодзи нормализуются), `kind` (`walk|feeding|other`, default `other` — v5), `system_key` nullable (`walk|feeding|health` у предустановленных категорий, null у кастомных — v5/v6), `created_at, updated_at`.
Предустановленные категории «Прогулка» (`🦮`, kind `walk`), «Кормление» (`🍖`, kind `feeding`) и «Здоровье» (`stethoscope`, kind `other`) создаются в `onCreate` и миграциях v5/v6; удалить их нельзя (`ProcedureCategorySystemException`). Удаление пользовательской категории при наличии процедур запрещено (`ProcedureCategoryInUseException`).

## `procedures` (v3)

`id, category_id` FK→`procedure_categories.id`, `pet_id` nullable FK→`pets.id`, `title`, `notes`, `schedule_type` (`daily|weekly|interval|once`; `once` — одиночная запись/событие, v7), `interval_value` nullable, `interval_unit` (`days|weeks|months`), `interval_anchor` (`fixed|completion`), `weekdays_mask` (бит 0 — пн … бит 6 — вс), `times_json` (JSON-массив `HH:mm`, 1…8 времён), `start_date`, `end_date` nullable, `active`, `requires_data`, `medicine_id` nullable (v7 — лекарство из справочника для процедуры здоровья), `health_kind` nullable (v8 — подкатегория процедуры здоровья: `vaccination|deworming|parasite|checkup|other`), `show_on_home` default true (v5 — выводить ли в «Ближайших процедурах» на Главной), `created_at`, `updated_at`. Индексы: `procedures_category(category_id)`, `procedures_pet(pet_id)`, `procedures_medicine(medicine_id)`. Новые процедуры всегда привязаны к активному питомцу; legacy-процедуры без питомца при миграции v7 привязываются к первому питомцу.

## `procedure_occurrences` (v3)

`id, procedure_id` FK→`procedures.id`, `scheduled_at` UTC, `due_date` LocalDate, `slot_index`, `status` (`planned|done|skipped`), `completed_at` nullable, `note`, `duration_minutes` nullable (ввод при выполнении прогулки — v5), `amount_grams` nullable (ввод при выполнении кормления — v5), `created_at`. Уникальный индекс `procedure_occurrences_unique(procedure_id, scheduled_at)`; индекс `procedure_occurrences_scheduled(scheduled_at)`.

- Генерация вхождений: `ProcedureScheduler` (`lib/core/features/procedures/logic/procedure_scheduler.dart`): `daily`/`weekly`/`interval fixed` — окно `сегодня−7…сегодня+60` + ближайшая дата fixed-интервала; `interval completion` — следующая дата от даты выполнения (или старта), хранится один активный цикл; `done`/`skipped` разрешают вхождение, для интервалов создаётся следующий цикл.
- `times` задаются явно пользователем (`AppTimePickerField`, 24ч); при `intervalAnchor = fixed` отсчёт от `start_date` по календарю с зажимом конца месяца (31 янв + 1 мес = 28/29 фев); при `completion` — от даты выполнения.
- Выполнение прогулки/кормления (`ProceduresTodayViewModel.markDone`) создаёт запись дневника с `duration_minutes`/`amount_grams`, поэтому аналитика связана с процедурами.

## `health_records` (v2)

Ветпаспорт: `id`, `pet_id` FK→`pets.id` (индекс `health_records_pet_next(pet_id, next_date)`), `kind` (`vaccination|deworming|parasite|checkup|other`), `title`, `performed_on` LocalDate, `next_date` LocalDate nullable, `dose`, `clinic`, `doctor`, `notes`, `attachment_path` nullable, `reminder_days_before` INTEGER default 7, `created_at`, `updated_at`.
Статус вычисляется в домене: `next_date == null` → done; `next_date < today` → overdue; `next_date <= today + reminder_days_before` → dueSoon; иначе upcoming.

## `weight_entries` (v2)

`id`, `pet_id` FK→`pets.id` (индекс `weight_entries_pet_date(pet_id, measured_on)`), `measured_on` LocalDate, `weight_grams` INTEGER, `note`, `created_at`.

## `feeding_plans` (v2)

Один план на питомца: `id`, `pet_id` FK→`pets.id` (индекс `feeding_plans_pet`), `food_kind` (`dry|wet|natural|mixed`), `brand`, `calories_per_100g` INTEGER nullable, `package_weight_grams` INTEGER nullable, `activity_level` (`low|normal|high`), `manual_norm_grams_per_day` INTEGER nullable, `meals_per_day` INTEGER default 1 (v5 — число приёмов в день), `portion_grams_json` TEXT default `[]` (v5 — JSON-массив граммов на каждый приём), `notes`, `created_at`, `updated_at`.

## `attachments` (v5)

Бинарные вложения в БД, чтобы переживать экспорт/импорт backup:
`id` INTEGER PK autoincrement, `file_name`, `mime_type`, `size_bytes`, `bytes` BLOB, `created_at` UTC.
`AttachmentService` сохраняет выбранные фото/файлы в эту таблицу и возвращает ссылку `db:<id>`; старые файловые пути по-прежнему читаются и удаляются. Ссылки `db:<id>` используются в `pets.photo_path`, `health_records.attachment_path`, `documents.file_path`.

## `medicines` (v6)

Справочник лекарств (раздел «Здоровье» в настройках): `id` INTEGER PK autoincrement, `name` TEXT NOT NULL, `description` TEXT default `''`, `created_at`, `updated_at` UTC timestamps. Удаление лекарства, указанного в `diary_entries.medicine_id` или `procedures.medicine_id`, запрещено (`MedicineInUseException`).

## `documents` (v2)

`id`, `pet_id` FK→`pets.id` (индекс `documents_pet_date(pet_id, document_date)`), `title`, `kind` (`passport|tests|receipt|other`), `document_date` LocalDate, `expires_on` LocalDate nullable, `file_path` nullable (`db:<id>` или legacy-путь), `notes`, `created_at`, `updated_at`.

## Правила

- `onCreate`: `createAll` + `PRAGMA application_id = 0x50445259` + предустановленные категории «Прогулка»/«Кормление»/«Здоровье»; `beforeOpen`: `PRAGMA foreign_keys = ON`.
- Удаление питомца удаляет его записи дневника, ветпаспорт, вес, кормление и документы в одной транзакции; привязанные процедуры остаются в справочнике (pet_id обнуляется).
- Миграция v1→v2 (`onUpgrade` from < 2): новые колонки `pets` и таблицы `health_records`, `weight_entries`, `feeding_plans`, `documents`. Миграция v2→v3 (`from < 3`): удаляет старую таблицу `reminders`, создаёт `procedure_categories`, `procedures`, `procedure_occurrences` с индексами. Миграция v3→v4: добавляет в `pets` колонки `height_cm`, `chest_cm`, `neck_cm`, `back_length_cm`. Миграция v4→v5 (`from < 5`): создаёт `attachments`, добавляет `procedure_categories.kind/system_key`, `procedures.show_on_home`, `procedure_occurrences.duration_minutes/amount_grams`, `diary_entries.amount_grams`, `feeding_plans.meals_per_day/portion_grams_json`, проставляет `kind = other` существующим категориям и создаёт системные категории; при миграции с ранних версий колонки добавляются только если их ещё нет (`_addColumnIfMissing`). Миграция v5→v6 (`from < 6`): создаёт таблицу `medicines`, добавляет `diary_entries.medicine_id` (если колонки ещё нет) с индексом `diary_entries_medicine` и создаёт системную категорию «Здоровье». Миграция v6→v7 (`from < 7`): добавляет `procedures.medicine_id` с индексом `procedures_medicine`, `diary_entries.procedure_id` с индексом `diary_entries_procedure` и привязывает процедуры с `pet_id IS NULL` к первому питомцу (если он есть). Миграция v7→v8 (`from < 8`): добавляет `procedures.health_kind` nullable. Дампы: `drift_schemas/drift_schema_v1.json`…`v8.json`.
- Backup валидирует `PRAGMA application_id`, `user_version` (1…installed), `integrity_check = ok`, `foreign_key_check` пуст. Вложения в `attachments` входят в SQLite-снимок и переносятся вместе с БД.
- После изменения схемы: `dart run build_runner build`, `dart run drift_dev schema generate drift_schemas test/generated_migrations`, поднять `schemaVersion` и добавить миграцию.
