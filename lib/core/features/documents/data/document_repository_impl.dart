import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/documents_dao.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/documents/domain/document.dart';
import 'package:petdiary/core/features/documents/domain/document_repository.dart';

/// Реализация репозитория документов поверх Drift.
final class DocumentRepositoryImpl implements DocumentRepository {
  const DocumentRepositoryImpl({required this.dao, required this.db});

  final DocumentsDao dao;
  final AppDatabase db;

  @override
  Stream<List<Document>> watchAll() =>
      dao.watchAll().map((rows) => [for (final row in rows) _map(row)]);

  @override
  Future<List<Document>> getAll() async => [
    for (final row in await dao.all()) _map(row),
  ];

  @override
  Future<Document?> findById(int id) async {
    final row = await dao.findById(id);
    return row == null ? null : _map(row);
  }

  @override
  Future<int> create({
    required int petId,
    required String title,
    required DocumentKind kind,
    required LocalDate documentDate,
    LocalDate? expiresOn,
    String? filePath,
    required String notes,
  }) {
    final now = db.clock();
    return dao.insertOne(
      DocumentsCompanion.insert(
        petId: petId,
        title: title,
        kind: kind.name,
        documentDate: documentDate,
        expiresOn: Value(expiresOn),
        filePath: Value(filePath),
        notes: Value(notes),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<void> update(Document document) => dao.updateOne(
    DocumentRow(
      id: document.id,
      petId: document.petId,
      title: document.title,
      kind: document.kind.name,
      documentDate: document.documentDate,
      expiresOn: document.expiresOn,
      filePath: document.filePath,
      notes: document.notes,
      createdAt: document.createdAt,
      updatedAt: db.clock(),
    ),
  );

  @override
  Future<void> delete(int id) => dao.deleteById(id);

  static Document _map(DocumentRow row) => Document(
    id: row.id,
    petId: row.petId,
    title: row.title,
    kind: DocumentKind.values.firstWhere(
      (value) => value.name == row.kind,
      orElse: () => DocumentKind.other,
    ),
    documentDate: row.documentDate,
    expiresOn: row.expiresOn,
    filePath: row.filePath,
    notes: row.notes,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
