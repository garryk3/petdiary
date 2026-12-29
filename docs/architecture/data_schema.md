# Схема данных (Drift v4)

`appDatabaseSchemaVersion = 4`, `appDatabaseApplicationId = 0x50445259` (`PDRY`). БД открывается через `driftDatabase(name: 'petdiary')`; production-путь — `<applicationDocuments>/petdiary.sqlite` (`app_database_path.dart`). Timestamps — UTC ISO-8601 TEXT с микросекундами (`UtcTimestampConverter`); календарные даты — `yyyy-MM-dd` TEXT (`LocalDateConverter`).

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
| `photo_path` | TEXT nullable | путь к фото в `attachments/` (v2) |

## `diary_entries`

Индекс `diary_entries_pet_occurred(pet_id, occurred_at)`.

| Колонка | Тип | Правила |
|---|---|---|
| `id` | INTEGER PK autoincrement | |
| `pet_id` | INTEGER FK → `pets.id` | обязателен; каскадное удаление в `PetRepositoryImpl.delete` (транзакция) |
| `kind` | TEXT | `walk|feeding|medication|vet|grooming|play|training|symptom|note` |
| `title` | TEXT | при пустом UI подставляет локализованный вид |
| `notes` | TEXT | default `''` |
| `duration_minutes` | INTEGER nullable | 1…1440 |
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

## `procedure_categories` (v3)

`id, name, emoji` (ключ стандартной иконки Lucide: `pawPrint`, `footprints`, `utensils`, `scissors`, `pill`, `syringe`, `stethoscope`, `bath`, `gamepad2`, `graduationCap`, `heartPulse`, `bone`, `dog`, `shieldCheck`, `clipboardList`, `droplet`; старые эмодзи нормализуются), `created_at, updated_at` — пользовательские категории процедур. Удаление категории при наличии процедур запрещено (UI/репозиторий возвращают `ProcedureCategoryInUseException`).

## `procedures` (v3)

`id, category_id` FK→`procedure_categories.id`, `pet_id` nullable FK→`pets.id`, `title`, `notes`, `schedule_type` (`daily|weekly|interval`), `interval_value` nullable, `interval_unit` (`days|weeks|months`), `interval_anchor` (`fixed|completion`), `weekdays_mask` (бит 0 — пн … бит 6 — вс), `times_json` (JSON-массив `HH:mm`, 1…8 времён), `start_date`, `end_date` nullable, `active`, `requires_data`, `created_at`, `updated_at`. Индексы: `procedures_category(category_id)`, `procedures_pet(pet_id)`.

## `procedure_occurrences` (v3)

`id, procedure_id` FK→`procedures.id`, `scheduled_at` UTC, `due_date` LocalDate, `slot_index`, `status` (`planned|done|skipped`), `completed_at` nullable, `note`, `created_at`. Уникальный индекс `procedure_occurrences_unique(procedure_id, scheduled_at)`; индекс `procedure_occurrences_scheduled(scheduled_at)`.

- Генерация вхождений: `ProcedureScheduler` (`lib/core/features/procedures/logic/procedure_scheduler.dart`): `daily`/`weekly`/`interval fixed` — окно `сегодня−7…сегодня+60` + ближайшая дата fixed-интервала; `interval completion` — следующая дата от даты выполнения (или старта), хранится один активный цикл; `done`/`skipped` разрешают вхождение, для интервалов создаётся следующий цикл.
- `times` задаются явно пользователем (`AppTimePickerField`, 24ч); при `intervalAnchor = fixed` отсчёт от `start_date` по календарю с зажимом конца месяца (31 янв + 1 мес = 28/29 фев); при `completion` — от даты выполнения.

## `health_records` (v2)

Ветпаспорт: `id`, `pet_id` FK→`pets.id` (индекс `health_records_pet_next(pet_id, next_date)`), `kind` (`vaccination|deworming|parasite|checkup|other`), `title`, `performed_on` LocalDate, `next_date` LocalDate nullable, `dose`, `clinic`, `doctor`, `notes`, `attachment_path` nullable, `reminder_days_before` INTEGER default 7, `created_at`, `updated_at`.
Статус вычисляется в домене: `next_date == null` → done; `next_date < today` → overdue; `next_date <= today + reminder_days_before` → dueSoon; иначе upcoming.

## `weight_entries` (v2)

`id`, `pet_id` FK→`pets.id` (индекс `weight_entries_pet_date(pet_id, measured_on)`), `measured_on` LocalDate, `weight_grams` INTEGER, `note`, `created_at`.

## `feeding_plans` (v2)

Один план на питомца: `id`, `pet_id` FK→`pets.id` (индекс `feeding_plans_pet`), `food_kind` (`dry|wet|natural|mixed`), `brand`, `calories_per_100g` INTEGER nullable, `package_weight_grams` INTEGER nullable, `activity_level` (`low|normal|high`), `manual_norm_grams_per_day` INTEGER nullable, `notes`, `created_at`, `updated_at`.

## `documents` (v2)

`id`, `pet_id` FK→`pets.id` (индекс `documents_pet_date(pet_id, document_date)`), `title`, `kind` (`passport|tests|receipt|other`), `document_date` LocalDate, `expires_on` LocalDate nullable, `file_path` nullable, `notes`, `created_at`, `updated_at`.

## Правила

- `onCreate`: `createAll` + `PRAGMA application_id = 0x50445259`; `beforeOpen`: `PRAGMA foreign_keys = ON`.
- Удаление питомца удаляет его записи дневника, ветпаспорт, вес, кормление и документы в одной транзакции; привязанные процедуры остаются в справочнике (pet_id обнуляется).
- Миграция v1→v2 (`onUpgrade` from < 2): новые колонки `pets` и таблицы `health_records`, `weight_entries`, `feeding_plans`, `documents`. Миграция v2→v3 (`from < 3`): удаляет старую таблицу `reminders`, создаёт `procedure_categories`, `procedures`, `procedure_occurrences` с индексами. Миграция v3→v4: добавляет в `pets` колонки `height_cm`, `chest_cm`, `neck_cm`, `back_length_cm`. Дампы: `drift_schemas/drift_schema_v1.json`…`v4.json`.
- Backup валидирует `PRAGMA application_id`, `user_version` (1…installed), `integrity_check = ok`, `foreign_key_check` пуст.
- После изменения схемы: `dart run build_runner build`, `dart run drift_dev schema generate drift_schemas test/generated_migrations`, поднять `schemaVersion` и добавить миграцию.
