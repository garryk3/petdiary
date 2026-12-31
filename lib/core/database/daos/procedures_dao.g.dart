// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'procedures_dao.dart';

// ignore_for_file: type=lint
mixin _$ProceduresDaoMixin on DatabaseAccessor<AppDatabase> {
  $ProcedureCategoriesTable get procedureCategories =>
      attachedDatabase.procedureCategories;
  $PetsTable get pets => attachedDatabase.pets;
  $MedicinesTable get medicines => attachedDatabase.medicines;
  $ProceduresTable get procedures => attachedDatabase.procedures;
  ProceduresDaoManager get managers => ProceduresDaoManager(this);
}

class ProceduresDaoManager {
  final _$ProceduresDaoMixin _db;
  ProceduresDaoManager(this._db);
  $$ProcedureCategoriesTableTableManager get procedureCategories =>
      $$ProcedureCategoriesTableTableManager(
        _db.attachedDatabase,
        _db.procedureCategories,
      );
  $$PetsTableTableManager get pets =>
      $$PetsTableTableManager(_db.attachedDatabase, _db.pets);
  $$MedicinesTableTableManager get medicines =>
      $$MedicinesTableTableManager(_db.attachedDatabase, _db.medicines);
  $$ProceduresTableTableManager get procedures =>
      $$ProceduresTableTableManager(_db.attachedDatabase, _db.procedures);
}
