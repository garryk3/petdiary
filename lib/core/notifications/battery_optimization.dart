import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';

/// Доступ к исключению приложения из оптимизации батареи (Android).
abstract class BatteryOptimizationGateway {
  /// Исключено ли приложение из оптимизации батареи сейчас.
  ///
  /// `null` — статуса нет (не Android, канал не ответил): вызывающий
  /// показывает «неизвестно», а не выдумывает значение.
  Future<bool?> isIgnoring();

  /// Открывает системный диалог исключения и возвращает актуальный статус.
  Future<bool?> request();
}

/// Реализация через `MethodChannel` к `MainActivity` (Android).
class MethodChannelBatteryOptimization implements BatteryOptimizationGateway {
  const MethodChannelBatteryOptimization();

  static const MethodChannel channel = MethodChannel(
    'com.example.petdiary/battery',
  );

  static const Duration _timeout = Duration(seconds: 10);
  static const Duration _requestTimeout = Duration(minutes: 2);

  @override
  Future<bool?> isIgnoring() async {
    if (!Platform.isAndroid) return null;
    try {
      return await channel
          .invokeMethod<bool>('isIgnoringBatteryOptimizations')
          .timeout(_timeout);
    } on TimeoutException {
      return null;
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Future<bool?> request() async {
    if (!Platform.isAndroid) return null;
    return channel
        .invokeMethod<bool>('requestIgnoreBatteryOptimizations')
        .timeout(_requestTimeout);
  }
}
