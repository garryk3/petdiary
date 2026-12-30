import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';

/// Категория процедур ухода (прогулка, кормление, мытьё и т.п.).
@DataClassName('ProcedureCategoryRow')
class ProcedureCategories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get emoji => text().withDefault(const Constant('📋'))();

  /// Тип для аналитики и выполнения: `walk | feeding | other`.
  TextColumn get kind => text().withDefault(const Constant('other'))();

  /// Ключ предустановленной категории: `walk | feeding | health`; null у кастомных.
  TextColumn get systemKey => text().nullable()();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
  TextColumn get updatedAt => text().map(const UtcTimestampConverter())();
}
