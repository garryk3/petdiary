import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';
import 'package:petdiary/core/database/tables/pets.dart';

/// Запись дневника ухода за питомцем.
@DataClassName('DiaryEntryRow')
@TableIndex(name: 'diary_entries_pet_occurred', columns: {#petId, #occurredAt})
@TableIndex(name: 'diary_entries_medicine', columns: {#medicineId})
@TableIndex(name: 'diary_entries_procedure', columns: {#procedureId})
class DiaryEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get petId => integer().references(Pets, #id)();
  TextColumn get kind => text()();
  TextColumn get title => text()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get durationMinutes => integer().nullable()();
  IntColumn get amountGrams => integer().nullable()();
  IntColumn get medicineId => integer().nullable()();
  IntColumn get procedureId => integer().nullable()();
  TextColumn get occurredAt => text().map(const UtcTimestampConverter())();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
  TextColumn get updatedAt => text().map(const UtcTimestampConverter())();
}
