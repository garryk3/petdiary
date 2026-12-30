import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/feeding_dao.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';

/// Реализация репозитория планов кормления поверх Drift.
final class FeedingRepositoryImpl implements FeedingRepository {
  const FeedingRepositoryImpl({required this.dao, required this.db});

  final FeedingDao dao;
  final AppDatabase db;

  @override
  Stream<List<FeedingPlan>> watchAll() =>
      dao.watchAll().map((rows) => [for (final row in rows) _map(row)]);

  @override
  Future<FeedingPlan?> findByPet(int petId) async {
    final row = await dao.findByPet(petId);
    return row == null ? null : _map(row);
  }

  @override
  Future<void> save({
    required int petId,
    required FeedingFoodKind foodKind,
    required String brand,
    int? caloriesPer100g,
    int? packageWeightGrams,
    required FeedingActivityLevel activityLevel,
    int? manualNormGramsPerDay,
    int mealsPerDay = 1,
    List<int> portionGrams = const [],
    required String notes,
  }) async {
    final now = db.clock();
    final existing = await dao.findByPet(petId);
    if (existing == null) {
      await dao.insertOne(
        FeedingPlansCompanion.insert(
          petId: petId,
          foodKind: Value(foodKind.name),
          brand: Value(brand),
          caloriesPer100g: Value(caloriesPer100g),
          packageWeightGrams: Value(packageWeightGrams),
          activityLevel: Value(activityLevel.name),
          manualNormGramsPerDay: Value(manualNormGramsPerDay),
          mealsPerDay: Value(mealsPerDay),
          portionGramsJson: Value(jsonEncode(portionGrams)),
          notes: Value(notes),
          createdAt: now,
          updatedAt: now,
        ),
      );
      return;
    }
    await dao.updateOne(
      FeedingPlanRow(
        id: existing.id,
        petId: petId,
        foodKind: foodKind.name,
        brand: brand,
        caloriesPer100g: caloriesPer100g,
        packageWeightGrams: packageWeightGrams,
        activityLevel: activityLevel.name,
        manualNormGramsPerDay: manualNormGramsPerDay,
        mealsPerDay: mealsPerDay,
        portionGramsJson: jsonEncode(portionGrams),
        notes: notes,
        createdAt: existing.createdAt,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<void> deleteByPet(int petId) => dao.deleteByPet(petId);

  static FeedingPlan _map(FeedingPlanRow row) => FeedingPlan(
    id: row.id,
    petId: row.petId,
    foodKind: FeedingFoodKind.values.firstWhere(
      (value) => value.name == row.foodKind,
      orElse: () => FeedingFoodKind.dry,
    ),
    brand: row.brand,
    caloriesPer100g: row.caloriesPer100g,
    packageWeightGrams: row.packageWeightGrams,
    activityLevel: FeedingActivityLevel.values.firstWhere(
      (value) => value.name == row.activityLevel,
      orElse: () => FeedingActivityLevel.normal,
    ),
    manualNormGramsPerDay: row.manualNormGramsPerDay,
    mealsPerDay: row.mealsPerDay < 1 ? 1 : row.mealsPerDay,
    portionGrams: _decodePortions(row.portionGramsJson),
    notes: row.notes,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  static List<int> _decodePortions(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return [
          for (final item in decoded)
            if (item is int && item >= 0) item,
        ];
      }
    } on FormatException {
      // повреждённый JSON не роняет план
    }
    return const [];
  }
}
