import 'package:petdiary/core/domain/local_date.dart';

/// Непрерывный период с включительными границами.
final class DateRange {
  const DateRange({required this.start, required this.end});

  final LocalDate start;
  final LocalDate end;

  bool contains(LocalDate date) =>
      date.compareTo(start) >= 0 && date.compareTo(end) <= 0;

  /// Упорядочивает границы: start <= end.
  static DateRange between(LocalDate a, LocalDate b) => a.compareTo(b) <= 0
      ? DateRange(start: a, end: b)
      : DateRange(start: b, end: a);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DateRange && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => '$start..$end';
}
