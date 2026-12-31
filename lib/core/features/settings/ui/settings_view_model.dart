import 'dart:async';

import 'package:petdiary/core/features/settings/domain/display_settings_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel настроек отображения: выбор темы, пропуск видеозаставки и
/// беззвучные напоминания.
class SettingsViewModel {
  SettingsViewModel({required this.display});

  final DisplaySettingsRepository display;

  final Signal<AppThemePreference> themePreference = signal(
    AppThemePreference.system,
  );
  final Signal<bool> skipSplashVideo = signal(false);
  final Signal<bool> silentReminders = signal(false);

  StreamSubscription<AppThemePreference>? _subscription;
  StreamSubscription<bool>? _skipSplashSubscription;
  StreamSubscription<bool>? _silentRemindersSubscription;
  bool _disposed = false;

  void init() {
    _subscription?.cancel();
    _skipSplashSubscription?.cancel();
    _silentRemindersSubscription?.cancel();
    _subscription = display.watchThemePreference().listen((preference) {
      if (_disposed) return;
      themePreference.value = preference;
    }, onError: (Object _) {});
    _skipSplashSubscription = display.watchSkipSplashVideo().listen((skip) {
      if (_disposed) return;
      skipSplashVideo.value = skip;
    }, onError: (Object _) {});
    _silentRemindersSubscription = display.watchSilentReminders().listen((
      silent,
    ) {
      if (_disposed) return;
      silentReminders.value = silent;
    }, onError: (Object _) {});
  }

  Future<void> setThemePreference(AppThemePreference preference) async {
    if (_disposed) return;
    themePreference.value = preference;
    try {
      await display.setThemePreference(preference);
    } on Object {
      // Значение уже показано; подписка вернёт фактическое состояние.
    }
  }

  Future<void> setSkipSplashVideo(bool skip) async {
    if (_disposed) return;
    skipSplashVideo.value = skip;
    try {
      await display.setSkipSplashVideo(skip);
    } on Object {
      // Значение уже показано; подписка вернёт фактическое состояние.
    }
  }

  Future<void> setSilentReminders(bool silent) async {
    if (_disposed) return;
    silentReminders.value = silent;
    try {
      await display.setSilentReminders(silent);
    } on Object {
      // Значение уже показано; подписка вернёт фактическое состояние.
    }
  }

  void dispose() {
    _disposed = true;
    _subscription?.cancel();
    _skipSplashSubscription?.cancel();
    _silentRemindersSubscription?.cancel();
    _subscription = null;
    _skipSplashSubscription = null;
    _silentRemindersSubscription = null;
  }
}
