import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/local_date_converter.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';
import 'package:petdiary/core/database/tables/pets.dart';

/// Документ питомца: ветпаспорт, анализы, чеки и т.п. с опциональным файлом.
@DataClassName('DocumentRow')
@TableIndex(name: 'documents_pet_date', columns: {#petId, #documentDate})
class Documents extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get petId => integer().references(Pets, #id)();
  TextColumn get title => text()();
  TextColumn get kind => text()();
  TextColumn get documentDate => text().map(const LocalDateConverter())();
  TextColumn get expiresOn =>
      text().map(const LocalDateConverter()).nullable()();
  TextColumn get filePath => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
  TextColumn get updatedAt => text().map(const UtcTimestampConverter())();
}
