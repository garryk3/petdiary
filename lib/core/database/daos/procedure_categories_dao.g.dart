// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'procedure_categories_dao.dart';

// ignore_for_file: type=lint
mixin _$ProcedureCategoriesDaoMixin on DatabaseAccessor<AppDatabase> {
  $ProcedureCategoriesTable get procedureCategories =>
      attachedDatabase.procedureCategories;
  ProcedureCategoriesDaoManager get managers =>
      ProcedureCategoriesDaoManager(this);
}

class ProcedureCategoriesDaoManager {
  final _$ProcedureCategoriesDaoMixin _db;
  ProcedureCategoriesDaoManager(this._db);
  $$ProcedureCategoriesTableTableManager get procedureCategories =>
      $$ProcedureCategoriesTableTableManager(
        _db.attachedDatabase,
        _db.procedureCategories,
      );
}
