import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';
import 'package:petdiary/core/database/tables/pets.dart';

/// План кормления питомца (один активный план на питомца).
@DataClassName('FeedingPlanRow')
@TableIndex(name: 'feeding_plans_pet', columns: {#petId})
class FeedingPlans extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get petId => integer().references(Pets, #id)();
  TextColumn get foodKind => text().withDefault(const Constant('dry'))();
  TextColumn get brand => text().withDefault(const Constant(''))();
  IntColumn get caloriesPer100g => integer().nullable()();
  IntColumn get packageWeightGrams => integer().nullable()();
  TextColumn get activityLevel =>
      text().withDefault(const Constant('normal'))();
  IntColumn get manualNormGramsPerDay => integer().nullable()();

  /// Сколько раз в день кормить.
  IntColumn get mealsPerDay => integer().withDefault(const Constant(1))();

  /// Размеры разовых порций в граммах JSON `[120, 80]`.
  TextColumn get portionGramsJson => text().withDefault(const Constant('[]'))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get createdAt => text().map(const UtcTimestampConverter())();
  TextColumn get updatedAt => text().map(const UtcTimestampConverter())();
}
