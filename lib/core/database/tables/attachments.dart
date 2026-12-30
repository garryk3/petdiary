import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';

/// Бинарное вложение в БД (фото питомца, документы, сканы ветпаспорта).
///
/// Хранится в SQLite, чтобы переживать экспорт/импорт резервной копии.
@DataClassName('AttachmentRow')
class Attachments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fileName => text().withDefault(const Constant(''))();
  TextColumn get mimeType => text().withDefault(const Constant(''))();
  IntColumn get sizeBytes => integer().withDefault(const Constant(0))();
  BlobColumn get bytes => blob()();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
}
