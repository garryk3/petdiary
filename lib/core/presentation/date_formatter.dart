import 'package:petdiary/core/domain/local_date.dart';

/// Однозначное отображение дат и времени в русской локали.
final class DateFormatter {
  const DateFormatter();

  String format(LocalDate date) =>
      '${_two(date.day)}.${_two(date.month)}.${date.year}';

  String formatDateTime(DateTime value) {
    final local = value.toLocal();
    return '${format(LocalDate.fromDateTime(local))} '
        '${_two(local.hour)}:${_two(local.minute)}';
  }

  String formatTime(DateTime value) {
    final local = value.toLocal();
    return '${_two(local.hour)}:${_two(local.minute)}';
  }

  String formatTimeValue(int hour, int minute) =>
      '${_two(hour)}:${_two(minute)}';

  static String _two(int value) => value.toString().padLeft(2, '0');
}
