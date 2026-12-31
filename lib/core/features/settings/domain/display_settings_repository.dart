/// Ключ настройки темы в app_settings.
const themePreferenceSettingKey = 'themePreference';

/// Ключ настройки пропуска видеозаставки в app_settings.
const skipSplashVideoSettingKey = 'skipSplashVideo';

/// Ключ настройки беззвучных напоминаний (только уведомления).
const silentRemindersSettingKey = 'silentReminders';

/// Выбор темы оформления: системная, светлая или тёмная.
enum AppThemePreference { system, light, dark }

/// Настройки отображения: выбор темы и пропуск видеозаставки.
abstract interface class DisplaySettingsRepository {
  Stream<AppThemePreference> watchThemePreference();

  Future<AppThemePreference> getThemePreference();

  Future<void> setThemePreference(AppThemePreference preference);

  Stream<bool> watchSkipSplashVideo();

  Future<bool> getSkipSplashVideo();

  Future<void> setSkipSplashVideo(bool skip);

  Stream<bool> watchSilentReminders();

  Future<bool> getSilentReminders();

  Future<void> setSilentReminders(bool silent);
}
