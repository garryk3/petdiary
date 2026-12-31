import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';

import '../../generated_migrations/schema_v6.dart' as v6;

void main() {
  late Directory dir;
  late String path;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('petdiary_migration_v6_test_');
    path = '${dir.path}/petdiary.sqlite';
  });

  tearDown(() async {
    try {
      await dir.delete(recursive: true);
    } on FileSystemException {
      // best effort
    }
  });

  test('миграция v6 → v7 добавляет medicine_id/procedure_id и привязывает процедуры к питомцу', () async {
    const ts = '2026-01-01T00:00:00.000000Z';
    final old = v6.DatabaseAtV6(NativeDatabase(File(path)));
    await old.customStatement(
      'PRAGMA application_id = $appDatabaseApplicationId',
    );
    await old.customStatement(
      'INSERT INTO pets (id, name, created_at, updated_at) '
      "VALUES (1, 'Рекс', '$ts', '$ts')",
    );
    await old.customStatement(
      'INSERT INTO diary_entries '
      '(id, pet_id, kind, title, occurred_at, created_at, updated_at) '
      "VALUES (1, 1, 'vet', 'Старая запись', '$ts', '$ts', '$ts')",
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
      "(1, 1, NULL, 'Вакцинация', 'daily', '[\"09:00\"]', '2026-01-01', '$ts', '$ts')",
    );
    await old.close();

    final db = AppDatabase(executor: NativeDatabase(File(path)));
    await db.customSelect('SELECT 1').get();

    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.read<int>('user_version'), appDatabaseSchemaVersion);
    expect(appDatabaseSchemaVersion, 7);

    final columns = await db
        .customSelect('PRAGMA table_info("procedures")')
        .get();
    expect(
      columns.any((row) => row.read<String>('name') == 'medicine_id'),
      isTrue,
    );
    final diaryColumns = await db
        .customSelect('PRAGMA table_info("diary_entries")')
        .get();
    expect(
      diaryColumns.any((row) => row.read<String>('name') == 'procedure_id'),
      isTrue,
    );

    final indexNames = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'index' "
          'AND name IN (\'procedures_medicine\', \'diary_entries_procedure\')',
        )
        .get();
    expect(
      indexNames.map((row) => row.read<String>('name')),
      containsAll(['diary_entries_procedure', 'procedures_medicine']),
    );

    final procedure = (await db.proceduresDao.all()).single;
    expect(procedure.petId, 1);
    expect(procedure.medicineId, isNull);

    final entry = (await db.diaryDao.all()).single;
    expect(entry.procedureId, isNull);

    await db.close();
  });
}
