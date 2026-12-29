import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/local_date_converter.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';
import 'package:petdiary/core/database/tables/pets.dart';

/// Запись ветеринарного паспорта: прививка, дегельминтизация, обработка,
/// осмотр или иная процедура.
@DataClassName('HealthRecordRow')
@TableIndex(name: 'health_records_pet_next', columns: {#petId, #nextDate})
class HealthRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get petId => integer().references(Pets, #id)();
  TextColumn get kind => text()();
  TextColumn get title => text()();
  TextColumn get performedOn => text().map(const LocalDateConverter())();
  TextColumn get nextDate =>
      text().map(const LocalDateConverter()).nullable()();
  TextColumn get dose => text().withDefault(const Constant(''))();
  TextColumn get clinic => text().withDefault(const Constant(''))();
  TextColumn get doctor => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get attachmentPath => text().nullable()();
  IntColumn get reminderDaysBefore =>
      integer().withDefault(const Constant(7))();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
  TextColumn get updatedAt => text().map(const UtcTimestampConverter())();
}
