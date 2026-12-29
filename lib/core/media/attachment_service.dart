import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Хранилище вложений (фото документов, ветпаспорта, профиля питомца).
///
/// Файлы копируются в приватный каталог приложения `attachments/`, чтобы
/// выбранный системным picker временный путь не потерялся после очистки кэша.
abstract interface class AttachmentGateway {
  Future<String?> pickImage();

  Future<String?> pickFile();

  Future<Uint8List?> readBytes(String? path);

  Future<void> delete(String? path);
}

final class AttachmentService implements AttachmentGateway {
  const AttachmentService();

  @override
  Future<String?> pickImage() => _pick(FileType.image);

  @override
  Future<String?> pickFile() => _pick(FileType.any);

  Future<String?> _pick(FileType type) async {
    final result = await FilePicker.pickFiles(type: type);
    if (result.isEmpty) return null;
    final sourcePath = result.single.path;
    if (sourcePath == null) return null;
    final root = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(root.path, 'attachments'));
    if (!await dir.exists()) await dir.create(recursive: true);
    final fileName =
        '${DateTime.now().microsecondsSinceEpoch}_${p.basename(sourcePath)}';
    final target = File(p.join(dir.path, fileName));
    await File(sourcePath).copy(target.path);
    return target.path;
  }

  @override
  Future<Uint8List?> readBytes(String? path) async {
    if (path == null || path.isEmpty) return null;
    final file = File(path);
    if (!await file.exists()) return null;
    try {
      return await file.readAsBytes();
    } on FileSystemException {
      return null;
    }
  }

  @override
  Future<void> delete(String? path) async {
    if (path == null || path.isEmpty) return;
    final file = File(path);
    try {
      if (await file.exists()) await file.delete();
    } on FileSystemException {
      // best effort
    }
  }
}
