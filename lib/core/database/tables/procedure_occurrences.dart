import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/local_date_converter.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';
import 'package:petdiary/core/database/tables/procedures.dart';

/// Конкретное вхождение (слот) периодической процедуры.
@DataClassName('ProcedureOccurrenceRow')
@TableIndex(
  name: 'procedure_occurrences_unique',
  columns: {#procedureId, #scheduledAt},
  unique: true,
)
@TableIndex(name: 'procedure_occurrences_scheduled', columns: {#scheduledAt})
class ProcedureOccurrences extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get procedureId => integer().references(Procedures, #id)();
  TextColumn get scheduledAt => text().map(const UtcTimestampConverter())();
  TextColumn get dueDate => text().map(const LocalDateConverter())();
  IntColumn get slotIndex => integer()();

  /// `planned | done | skipped`.
  TextColumn get status => text().withDefault(const Constant('planned'))();
  TextColumn get completedAt =>
      text().map(const UtcTimestampConverter()).nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();

  /// Введено при выполнении прогулки (минуты).
  IntColumn get durationMinutes => integer().nullable()();

  /// Введено при выполнении кормления (граммы).
  IntColumn get amountGrams => integer().nullable()();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
}
