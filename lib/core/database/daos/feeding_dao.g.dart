// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feeding_dao.dart';

// ignore_for_file: type=lint
mixin _$FeedingDaoMixin on DatabaseAccessor<AppDatabase> {
  $PetsTable get pets => attachedDatabase.pets;
  $FeedingPlansTable get feedingPlans => attachedDatabase.feedingPlans;
  FeedingDaoManager get managers => FeedingDaoManager(this);
}

class FeedingDaoManager {
  final _$FeedingDaoMixin _db;
  FeedingDaoManager(this._db);
  $$PetsTableTableManager get pets =>
      $$PetsTableTableManager(_db.attachedDatabase, _db.pets);
  $$FeedingPlansTableTableManager get feedingPlans =>
      $$FeedingPlansTableTableManager(_db.attachedDatabase, _db.feedingPlans);
}
