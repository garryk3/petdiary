import 'package:drift/drift.dart';
import 'package:petdiary/core/domain/local_date.dart';

/// Хранит [LocalDate] в TEXT как `yyyy-MM-dd`.
final class LocalDateConverter extends TypeConverter<LocalDate, String> {
  const LocalDateConverter();

  @override
  LocalDate fromSql(String fromDb) => LocalDate.parse(fromDb);

  @override
  String toSql(LocalDate value) => value.toIsoString();
}
