import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/local_date_converter.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';

/// Лента событий приложения. Тексты формируются в UI по типу и payload;
/// [dedupeKey] уникален — повторная синхронизация не создаёт дублей.
@DataClassName('NotificationRow')
@TableIndex(name: 'notifications_read_at', columns: {#readAt})
class Notifications extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => text()();
  TextColumn get occurredOn => text().map(const LocalDateConverter())();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
  TextColumn get readAt =>
      text().map(const UtcTimestampConverter()).nullable()();
  TextColumn get clearedAt =>
      text().map(const UtcTimestampConverter()).nullable()();
  TextColumn get dedupeKey => text().unique()();
  TextColumn get payloadJson => text()();
}
