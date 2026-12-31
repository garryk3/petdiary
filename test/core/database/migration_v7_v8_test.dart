import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';

import '../../generated_migrations/schema_v7.dart' as v7;

void main() {
  late Directory dir;
  late String path;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('petdiary_migration_v7_test_');
    path = '${dir.path}/petdiary.sqlite';
  });

  tearDown(() async {
    try {
      await dir.delete(recursive: true);
    } on FileSystemException {
      // best effort
    }
  });

  test('миграция v7 → v8 добавляет health_kind процедуры', () async {
    const ts = '2026-01-01T00:00:00.000000Z';
    final old = v7.DatabaseAtV7(NativeDatabase(File(path)));
    await old.customStatement(
      'PRAGMA application_id = $appDatabaseApplicationId',
    );
    await old.customStatement(
      'INSERT INTO pets (id, name, created_at, updated_at) '
      "VALUES (1, 'Рекс', '$ts', '$ts')",
    );
    await old.customStatement(
      'INSERT INTO procedure_categories '
      '(id, name, emoji, kind, system_key, created_at, updated_at) '
      "VALUES (1, 'Здоровье', 'stethoscope', 'other', 'health', '$ts', '$ts')",
    );
    await old.customStatement(
      'INSERT INTO procedures '
      '(id, category_id, pet_id, title, schedule_type, times_json, '
      'start_date, created_at, updated_at) VALUES '
      "(1, 1, 1, 'Прививка', 'once', '[\"09:00\"]', '2026-01-01', '$ts', '$ts')",
    );
    await old.close();

    final db = AppDatabase(executor: NativeDatabase(File(path)));
    await db.customSelect('SELECT 1').get();
    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.read<int>('user_version'), appDatabaseSchemaVersion);
    expect(appDatabaseSchemaVersion, 8);
    final columns = await db
        .customSelect('PRAGMA table_info("procedures")')
        .get();
    expect(
      columns.any((row) => row.read<String>('name') == 'health_kind'),
      isTrue,
    );
    expect((await db.proceduresDao.all()).single.healthKind, isNull);
    await db.close();
  });
}
