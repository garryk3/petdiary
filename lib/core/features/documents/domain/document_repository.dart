import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/documents/domain/document.dart';

/// Репозиторий документов питомца.
abstract interface class DocumentRepository {
  Stream<List<Document>> watchAll();

  Future<List<Document>> getAll();

  Future<Document?> findById(int id);

  Future<int> create({
    required int petId,
    required String title,
    required DocumentKind kind,
    required LocalDate documentDate,
    LocalDate? expiresOn,
    String? filePath,
    required String notes,
  });

  Future<void> update(Document document);

  Future<void> delete(int id);
}
