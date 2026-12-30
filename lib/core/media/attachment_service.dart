import 'dart:io';

import 'package:drift/drift.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/daos/attachments_dao.dart';

/// Хранилище вложений (фото документов, ветпаспорта, профиля питомца).
///
/// Новые файлы сохраняются в таблицу `attachments` (BLOB), поэтому переживают
/// экспорт/импорт резервной копии БД. Ссылка имеет вид `db:<id>`; старые
/// файловые пути по-прежнему читаются и удаляются как обычные файлы.
abstract interface class AttachmentGateway {
  Future<String?> pickImage();

  Future<String?> pickFile();

  Future<Uint8List?> readBytes(String? path);

  /// Человекочитаемое имя файла (для `db:<id>` — из таблицы `attachments`).
  Future<String?> displayName(String? path);

  Future<void> delete(String? path);
}

final class AttachmentService implements AttachmentGateway {
  AttachmentService({required this.dao, this.clock});

  final AttachmentsDao dao;
  final DateTime Function()? clock;

  static const String dbPrefix = 'db:';

  static bool isDatabaseRef(String? path) =>
      path != null && path.startsWith(dbPrefix);

  static int? _idOf(String path) =>
      int.tryParse(path.substring(dbPrefix.length));

  @override
  Future<String?> pickImage() => _pick(FileType.image);

  @override
  Future<String?> pickFile() => _pick(FileType.any);

  Future<String?> _pick(FileType type) async {
    final result = await FilePicker.pickFiles(type: type);
    if (result.isEmpty) return null;
    final file = result.single;
    final bytes = await file.readAsBytes();
    if (bytes.isEmpty) return null;
    final fileName = file.name.isNotEmpty
        ? file.name
        : (file.path == null ? 'attachment' : p.basename(file.path!));
    final id = await dao.insertOne(
      AttachmentsCompanion.insert(
        fileName: Value(fileName),
        mimeType: Value(_mimeOf(fileName)),
        sizeBytes: Value(bytes.length),
        bytes: bytes,
        createdAt: (clock ?? DateTime.now)().toUtc(),
      ),
    );
    return '$dbPrefix$id';
  }

  @override
  Future<Uint8List?> readBytes(String? path) async {
    if (path == null || path.isEmpty) return null;
    if (isDatabaseRef(path)) {
      final id = _idOf(path);
      if (id == null) return null;
      final row = await dao.findById(id);
      return row == null ? null : Uint8List.fromList(row.bytes);
    }
    final file = File(path);
    if (!await file.exists()) return null;
    try {
      return await file.readAsBytes();
    } on FileSystemException {
      return null;
    }
  }

  @override
  Future<String?> displayName(String? path) async {
    if (path == null || path.isEmpty) return null;
    if (isDatabaseRef(path)) {
      final id = _idOf(path);
      if (id == null) return null;
      final row = await dao.findById(id);
      return row?.fileName;
    }
    return p.basename(path);
  }

  @override
  Future<void> delete(String? path) async {
    if (path == null || path.isEmpty) return;
    if (isDatabaseRef(path)) {
      final id = _idOf(path);
      if (id != null) await dao.deleteById(id);
      return;
    }
    final file = File(path);
    try {
      if (await file.exists()) await file.delete();
    } on FileSystemException {
      // best effort
    }
  }

  static String _mimeOf(String fileName) {
    final ext = p.extension(fileName).toLowerCase();
    return switch (ext) {
      '.jpg' || '.jpeg' => 'image/jpeg',
      '.png' => 'image/png',
      '.webp' => 'image/webp',
      '.gif' => 'image/gif',
      '.pdf' => 'application/pdf',
      '.heic' => 'image/heic',
      _ => 'application/octet-stream',
    };
  }
}
