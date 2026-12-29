import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Пишет диагностику уведомлений в лог, доступный и в release-сборке.
///
/// [developer.log] вырезается из AOT, поэтому в release ошибка планирования
/// выглядела бы как «ничего не произошло»; [debugPrint] доходит до logcat.
void logNotificationIssue(
  String message, {
  Object? error,
  StackTrace? stackTrace,
  String name = 'SystemNotificationService',
}) {
  developer.log(message, error: error, stackTrace: stackTrace, name: name);
  debugPrint(error == null ? '[$name] $message' : '[$name] $message: $error');
}
