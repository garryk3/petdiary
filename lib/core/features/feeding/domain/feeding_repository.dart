import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';

/// Репозиторий планов кормления.
abstract interface class FeedingRepository {
  Stream<List<FeedingPlan>> watchAll();

  Future<FeedingPlan?> findByPet(int petId);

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
  });

  Future<void> deleteByPet(int petId);
}
