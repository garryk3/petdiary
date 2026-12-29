import 'package:drift/drift.dart';

/// Хранит UTC timestamp как ISO-8601 TEXT с микросекундами.
final class UtcTimestampConverter extends TypeConverter<DateTime, String> {
  const UtcTimestampConverter();

  @override
  DateTime fromSql(String fromDb) => DateTime.parse(fromDb).toUtc();

  @override
  String toSql(DateTime value) {
    final iso = value.toUtc().toIso8601String();
    final dot = iso.indexOf('.');
    if (dot < 0) return '${iso.substring(0, iso.length - 1)}.000000Z';
    final fraction = iso.substring(dot + 1, iso.length - 1);
    return '${iso.substring(0, dot + 1)}${fraction.padRight(6, '0')}Z';
  }
}
