import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/documents.dart';

part 'documents_dao.g.dart';

/// Доступ к документам питомца.
@DriftAccessor(tables: [Documents])
class DocumentsDao extends DatabaseAccessor<AppDatabase>
    with _$DocumentsDaoMixin {
  DocumentsDao(super.db);

  Stream<List<DocumentRow>> watchAll() =>
      (select(documents)..orderBy([
            (d) => OrderingTerm.desc(d.documentDate),
            (d) => OrderingTerm.desc(d.id),
          ]))
          .watch();

  Future<List<DocumentRow>> all() =>
      (select(documents)..orderBy([
            (d) => OrderingTerm.desc(d.documentDate),
            (d) => OrderingTerm.desc(d.id),
          ]))
          .get();

  Future<DocumentRow?> findById(int id) =>
      (select(documents)..where((d) => d.id.equals(id))).getSingleOrNull();

  Future<int> insertOne(DocumentsCompanion value) =>
      into(documents).insert(value);

  Future<void> updateOne(DocumentRow row) =>
      (update(documents)..where((d) => d.id.equals(row.id))).write(row);

  Future<void> deleteById(int id) =>
      (delete(documents)..where((d) => d.id.equals(id))).go();

  Future<void> deleteForPet(int petId) =>
      (delete(documents)..where((d) => d.petId.equals(petId))).go();
}
