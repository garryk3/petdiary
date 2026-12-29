import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';

/// Key-value настройки приложения.
@DataClassName('AppSettingRow')
class AppSettings extends Table {
  TextColumn get key => text().customConstraint('NOT NULL')();
  TextColumn get value => text()();
  TextColumn get updatedAt => text().map(const UtcTimestampConverter())();

  @override
  Set<Column> get primaryKey => {key};
}
