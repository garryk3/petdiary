import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';

HealthRecord _record({LocalDate? nextDate, int reminderDaysBefore = 7}) =>
    HealthRecord(
      id: 1,
      petId: 1,
      kind: HealthRecordKind.vaccination,
      title: 'Вакцинация',
      performedOn: const LocalDate(2026, 1, 1),
      nextDate: nextDate,
      dose: '',
      clinic: '',
      doctor: '',
      notes: '',
      attachmentPath: null,
      reminderDaysBefore: reminderDaysBefore,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );

void main() {
  test('LocalDate.daysUntil и addDays', () {
    const start = LocalDate(2026, 12, 29);
    const next = LocalDate(2027, 1, 5);
    expect(start.daysUntil(next), 7);
    expect(start.addDays(7), next);
    expect(next.daysUntil(start), -7);
  });

  test('статусы: done, upcoming, dueSoon, overdue', () {
    const today = LocalDate(2026, 1, 10);
    expect(_record().statusOn(today), HealthStatus.done);
    expect(
      _record(nextDate: const LocalDate(2026, 2, 1)).statusOn(today),
      HealthStatus.upcoming,
    );
    expect(
      _record(nextDate: const LocalDate(2026, 1, 17)).statusOn(today),
      HealthStatus.dueSoon,
    );
    expect(
      _record(nextDate: const LocalDate(2026, 1, 9)).statusOn(today),
      HealthStatus.overdue,
    );
  });

  test('граница окна напоминания настраивается', () {
    const today = LocalDate(2026, 1, 10);
    final record = _record(
      nextDate: const LocalDate(2026, 1, 20),
      reminderDaysBefore: 10,
    );
    expect(record.statusOn(today), HealthStatus.dueSoon);
    expect(
      _record(
        nextDate: const LocalDate(2026, 1, 20),
        reminderDaysBefore: 5,
      ).statusOn(today),
      HealthStatus.upcoming,
    );
  });
}
