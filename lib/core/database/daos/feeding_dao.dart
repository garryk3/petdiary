import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/feeding_plans.dart';

part 'feeding_dao.g.dart';

/// Доступ к планам кормления.
@DriftAccessor(tables: [FeedingPlans])
class FeedingDao extends DatabaseAccessor<AppDatabase> with _$FeedingDaoMixin {
  FeedingDao(super.db);

  Stream<List<FeedingPlanRow>> watchAll() =>
      (select(feedingPlans)..orderBy([(p) => OrderingTerm.asc(p.id)])).watch();

  Future<List<FeedingPlanRow>> all() => select(feedingPlans).get();

  Future<FeedingPlanRow?> findByPet(int petId) =>
      (select(feedingPlans)
            ..where((p) => p.petId.equals(petId))
            ..orderBy([(p) => OrderingTerm.asc(p.id)])
            ..limit(1))
          .getSingleOrNull();

  Future<int> insertOne(FeedingPlansCompanion value) =>
      into(feedingPlans).insert(value);

  Future<void> updateOne(FeedingPlanRow row) =>
      (update(feedingPlans)..where((p) => p.id.equals(row.id))).write(row);

  Future<void> deleteByPet(int petId) =>
      (delete(feedingPlans)..where((p) => p.petId.equals(petId))).go();

  Future<void> deleteForPet(int petId) => deleteByPet(petId);
}
