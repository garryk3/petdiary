// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'procedure_occurrences_dao.dart';

// ignore_for_file: type=lint
mixin _$ProcedureOccurrencesDaoMixin on DatabaseAccessor<AppDatabase> {
  $ProcedureCategoriesTable get procedureCategories =>
      attachedDatabase.procedureCategories;
  $PetsTable get pets => attachedDatabase.pets;
  $MedicinesTable get medicines => attachedDatabase.medicines;
  $ProceduresTable get procedures => attachedDatabase.procedures;
  $ProcedureOccurrencesTable get procedureOccurrences =>
      attachedDatabase.procedureOccurrences;
  ProcedureOccurrencesDaoManager get managers =>
      ProcedureOccurrencesDaoManager(this);
}

class ProcedureOccurrencesDaoManager {
  final _$ProcedureOccurrencesDaoMixin _db;
  ProcedureOccurrencesDaoManager(this._db);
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
  $$ProcedureOccurrencesTableTableManager get procedureOccurrences =>
      $$ProcedureOccurrencesTableTableManager(
        _db.attachedDatabase,
        _db.procedureOccurrences,
      );
}
