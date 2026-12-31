import 'package:drift/drift.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/tables/app_settings.dart';
import 'package:petdiary/core/features/settings/domain/display_settings_repository.dart';

part 'settings_dao.g.dart';

/// Key-value настройки приложения.
@DriftAccessor(tables: [AppSettings])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  Future<String?> getValue(String key) async {
    final row = await (select(
      appSettings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Stream<String?> watchValue(String key) =>
      (select(appSettings)..where((s) => s.key.equals(key)))
          .watchSingleOrNull()
          .map((row) => row?.value);

  Future<void> setValue(String key, String value) =>
      into(appSettings).insertOnConflictUpdate(
        AppSettingsCompanion.insert(
          key: key,
          value: value,
          updatedAt: attachedDatabase.clock(),
        ),
      );

  Stream<AppThemePreference> watchThemePreference() =>
      watchValue(themePreferenceSettingKey).map(_parseThemePreference);

  Future<AppThemePreference> getThemePreference() async =>
      _parseThemePreference(await getValue(themePreferenceSettingKey));

  Future<void> setThemePreference(AppThemePreference preference) =>
      setValue(themePreferenceSettingKey, preference.name);

  Stream<bool> watchSkipSplashVideo() =>
      watchValue(skipSplashVideoSettingKey).map(_parseSkipSplashVideo);

  Future<bool> getSkipSplashVideo() async =>
      _parseSkipSplashVideo(await getValue(skipSplashVideoSettingKey));

  Future<void> setSkipSplashVideo(bool skip) =>
      setValue(skipSplashVideoSettingKey, skip ? 'true' : 'false');

  Stream<bool> watchSilentReminders() =>
      watchValue(silentRemindersSettingKey).map(_parseBool);

  Future<bool> getSilentReminders() async =>
      _parseBool(await getValue(silentRemindersSettingKey));

  Future<void> setSilentReminders(bool silent) =>
      setValue(silentRemindersSettingKey, silent ? 'true' : 'false');

  static AppThemePreference _parseThemePreference(String? value) =>
      switch (value) {
        'light' => AppThemePreference.light,
        'dark' => AppThemePreference.dark,
        _ => AppThemePreference.system,
      };

  static bool _parseSkipSplashVideo(String? value) => value == 'true';

  static bool _parseBool(String? value) => value == 'true';
}
