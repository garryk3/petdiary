import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/procedure_categories_dao.dart';
import 'package:petdiary/core/database/daos/procedures_dao.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/presentation/procedure_category_icons.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';

/// Реализация репозитория категорий процедур.
final class ProcedureCategoryRepositoryImpl
    implements ProcedureCategoryRepository {
  const ProcedureCategoryRepositoryImpl({
    required this.categories,
    required this.procedures,
    required this.db,
  });

  final ProcedureCategoriesDao categories;
  final ProceduresDao procedures;
  final AppDatabase db;

  @override
  Stream<List<ProcedureCategory>> watchAll() =>
      categories.watchAll().map((rows) => [for (final row in rows) _map(row)]);

  @override
  Future<List<ProcedureCategory>> getAll() async => [
    for (final row in await categories.all()) _map(row),
  ];

  @override
  Future<ProcedureCategory?> findById(int id) async {
    final row = await categories.findById(id);
    return row == null ? null : _map(row);
  }

  @override
  Future<int> create({
    required String name,
    required String iconKey,
    ProcedureCategoryKind kind = ProcedureCategoryKind.other,
  }) {
    final now = db.clock();
    return categories.insertOne(
      ProcedureCategoriesCompanion.insert(
        name: name,
        emoji: Value(ProcedureCategoryIcons.normalize(iconKey)),
        kind: Value(kind.name),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<void> update(ProcedureCategory category) => categories.updateOne(
    ProcedureCategoryRow(
      id: category.id,
      name: category.name,
      emoji: ProcedureCategoryIcons.normalize(category.iconKey),
      kind: category.kind.name,
      systemKey: category.systemKey,
      createdAt: category.createdAt,
      updatedAt: db.clock(),
    ),
  );

  @override
  Future<int> countProcedures(int categoryId) async =>
      (await procedures.byCategory(categoryId)).length;

  @override
  Future<void> delete(int id) async {
    final category = await categories.findById(id);
    if (category?.systemKey != null) {
      throw const ProcedureCategorySystemException();
    }
    final used = await countProcedures(id);
    if (used > 0) throw ProcedureCategoryInUseException(used);
    await categories.deleteById(id);
  }

  static ProcedureCategory _map(ProcedureCategoryRow row) => ProcedureCategory(
    id: row.id,
    name: row.name,
    iconKey: ProcedureCategoryIcons.normalize(row.emoji),
    kind: ProcedureCategoryKind.values.firstWhere(
      (value) => value.name == row.kind,
      orElse: () => ProcedureCategoryKind.other,
    ),
    systemKey: row.systemKey,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
