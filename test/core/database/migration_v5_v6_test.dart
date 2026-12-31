import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';

import '../../generated_migrations/schema_v5.dart' as v5;

void main() {
  late Directory dir;
  late String path;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('petdiary_migration_v5_test_');
    path = '${dir.path}/petdiary.sqlite';
  });

  tearDown(() async {
    try {
      await dir.delete(recursive: true);
    } on FileSystemException {
      // best effort
    }
  });

  test(
    'миграция v5 → v6 сохраняет данные, добавляет лекарства и «Здоровье»',
    () async {
      const ts = '2026-01-01T00:00:00.000000Z';
      final old = v5.DatabaseAtV5(NativeDatabase(File(path)));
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
        "VALUES (1, 1, 'medication', 'Старая таблетка', '$ts', '$ts', '$ts')",
      );
      await old.customStatement(
        'INSERT INTO procedure_categories '
        '(id, name, emoji, kind, system_key, created_at, updated_at) '
        "VALUES (1, 'Прогулка', '🦮', 'walk', 'walk', '$ts', '$ts')",
      );
      await old.close();

      final db = AppDatabase(executor: NativeDatabase(File(path)));
      await db.customSelect('SELECT 1').get();

      final version = await db.customSelect('PRAGMA user_version').getSingle();
      expect(version.read<int>('user_version'), appDatabaseSchemaVersion);
      expect(appDatabaseSchemaVersion, 7);

      final entry = (await db.diaryDao.all()).single;
      expect(entry.title, 'Старая таблетка');
      expect(entry.medicineId, isNull);

      final medicinesTable = await db
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'medicines'",
          )
          .get();
      expect(medicinesTable, hasLength(1));

      final index = await db
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type = 'index' "
            "AND name = 'diary_entries_medicine'",
          )
          .get();
      expect(index, hasLength(1));

      final categories = await db.procedureCategoriesDao.all();
      expect(
        categories.map((category) => category.systemKey),
        containsAll(['walk', 'feeding', 'health']),
      );
      final health = categories.firstWhere(
        (category) => category.systemKey == 'health',
      );
      expect(health.name, 'Здоровье');
      expect(health.kind, 'other');

      final medicineId = await db.medicinesDao.insertOne(
        MedicinesCompanion.insert(
          name: 'Антигистамин',
          createdAt: DateTime.parse(ts),
          updatedAt: DateTime.parse(ts),
        ),
      );
      expect(
        (await db.medicinesDao.findById(medicineId))?.name,
        'Антигистамин',
      );

      await db.close();
    },
  );
}
