import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/local_date_converter.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';

/// Питомец (собака): профиль, ветеринарный паспорт и параметры ухода.
@DataClassName('PetRow')
class Pets extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get breed => text().withDefault(const Constant(''))();
  TextColumn get birthDate =>
      text().map(const LocalDateConverter()).nullable()();
  IntColumn get weightGrams => integer().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get emoji => text().withDefault(const Constant('🐶'))();
  TextColumn get sex => text().withDefault(const Constant('unknown'))();
  TextColumn get chipNumber => text().withDefault(const Constant(''))();
  TextColumn get vetPassportNumber => text().withDefault(const Constant(''))();
  TextColumn get color => text().withDefault(const Constant(''))();
  BoolColumn get sterilized => boolean().withDefault(const Constant(false))();
  TextColumn get allergies => text().withDefault(const Constant(''))();
  TextColumn get chronicDiseases => text().withDefault(const Constant(''))();
  TextColumn get feedingNotes => text().withDefault(const Constant(''))();
  TextColumn get ownerContact => text().withDefault(const Constant(''))();
  TextColumn get vetContact => text().withDefault(const Constant(''))();
  IntColumn get birthWeightGrams => integer().nullable()();
  IntColumn get targetWeightGrams => integer().nullable()();
  IntColumn get heightCm => integer().nullable()();
  IntColumn get chestCm => integer().nullable()();
  IntColumn get neckCm => integer().nullable()();
  IntColumn get backLengthCm => integer().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
  TextColumn get updatedAt => text().map(const UtcTimestampConverter())();
}
