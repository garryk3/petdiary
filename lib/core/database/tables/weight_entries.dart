import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/local_date_converter.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';
import 'package:petdiary/core/database/tables/pets.dart';

/// Измерение веса питомца с датой.
@DataClassName('WeightEntryRow')
@TableIndex(name: 'weight_entries_pet_date', columns: {#petId, #measuredOn})
class WeightEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get petId => integer().references(Pets, #id)();
  TextColumn get measuredOn => text().map(const LocalDateConverter())();
  IntColumn get weightGrams => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
}
