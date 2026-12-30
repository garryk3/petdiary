import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/attachments.dart';

part 'attachments_dao.g.dart';

/// Доступ к бинарным вложениям.
@DriftAccessor(tables: [Attachments])
class AttachmentsDao extends DatabaseAccessor<AppDatabase>
    with _$AttachmentsDaoMixin {
  AttachmentsDao(super.db);

  Future<int> insertOne(AttachmentsCompanion value) =>
      into(attachments).insert(value);

  Future<AttachmentRow?> findById(int id) =>
      (select(attachments)..where((a) => a.id.equals(id))).getSingleOrNull();

  Future<void> deleteById(int id) =>
      (delete(attachments)..where((a) => a.id.equals(id))).go();
}
