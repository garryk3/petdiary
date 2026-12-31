import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/local_date_converter.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';
import 'package:petdiary/core/database/tables/medicines.dart';
import 'package:petdiary/core/database/tables/pets.dart';
import 'package:petdiary/core/database/tables/procedure_categories.dart';

/// Периодическая процедура ухода с правилом расписания.
@DataClassName('ProcedureRow')
@TableIndex(name: 'procedures_category', columns: {#categoryId})
@TableIndex(name: 'procedures_pet', columns: {#petId})
@TableIndex(name: 'procedures_medicine', columns: {#medicineId})
class Procedures extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoryId => integer().references(ProcedureCategories, #id)();
  IntColumn get petId => integer().nullable().references(Pets, #id)();
  IntColumn get medicineId => integer().nullable().references(Medicines, #id)();

  /// Подкатегория процедуры здоровья: `vaccination | deworming | parasite | checkup | other`.
  TextColumn get healthKind => text().nullable()();
  TextColumn get title => text()();
  TextColumn get notes => text().withDefault(const Constant(''))();

  /// `daily | weekly | interval`.
  TextColumn get scheduleType => text()();

  /// Интервал: каждые N дней/недель/месяцев.
  IntColumn get intervalValue => integer().nullable()();
  TextColumn get intervalUnit => text().nullable()();

  /// Для интервала: `fixed` (от даты старта) или `completion` (от выполнения).
  TextColumn get intervalAnchor => text().nullable()();

  /// Битовая маска дней недели для `weekly` (бит 0 — пн … бит 6 — вс).
  IntColumn get weekdaysMask => integer().withDefault(const Constant(0))();

  /// Времена слотов в формате JSON `["08:00","14:00"]`.
  TextColumn get timesJson => text().withDefault(const Constant('[]'))();
  TextColumn get startDate => text().map(const LocalDateConverter())();
  TextColumn get endDate => text().map(const LocalDateConverter()).nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  BoolColumn get requiresData => boolean().withDefault(const Constant(false))();
  BoolColumn get showOnHome => boolean().withDefault(const Constant(true))();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
  TextColumn get updatedAt => text().map(const UtcTimestampConverter())();
}
