import 'dart:async';

import 'package:petdiary/core/features/settings/domain/display_settings_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel настроек отображения: выбор темы.
class SettingsViewModel {
  SettingsViewModel({required this.display});

  final DisplaySettingsRepository display;

  final Signal<AppThemePreference> themePreference = signal(
    AppThemePreference.system,
  );

  StreamSubscription<AppThemePreference>? _subscription;
  bool _disposed = false;

  void init() {
    _subscription?.cancel();
    _subscription = display.watchThemePreference().listen((preference) {
      if (_disposed) return;
      themePreference.value = preference;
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

  void dispose() {
    _disposed = true;
    _subscription?.cancel();
    _subscription = null;
  }
}
