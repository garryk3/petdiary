import 'package:petdiary/core/domain/local_date.dart';

/// Вид документа питомца.
enum DocumentKind { passport, tests, receipt, other }

/// Документ питомца с опциональным файлом (фото/скан/PDF).
final class Document {
  const Document({
    required this.id,
    required this.petId,
    required this.title,
    required this.kind,
    required this.documentDate,
    required this.expiresOn,
    required this.filePath,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int petId;
  final String title;
  final DocumentKind kind;
  final LocalDate documentDate;
  final LocalDate? expiresOn;
  final String? filePath;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Document copyWith({
    int? petId,
    String? title,
    DocumentKind? kind,
    LocalDate? documentDate,
    LocalDate? expiresOn,
    bool clearExpires = false,
    String? filePath,
    bool clearFile = false,
    String? notes,
    DateTime? updatedAt,
  }) => Document(
    id: id,
    petId: petId ?? this.petId,
    title: title ?? this.title,
    kind: kind ?? this.kind,
    documentDate: documentDate ?? this.documentDate,
    expiresOn: clearExpires ? null : expiresOn ?? this.expiresOn,
    filePath: clearFile ? null : filePath ?? this.filePath,
    notes: notes ?? this.notes,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
