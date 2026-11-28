import 'package:flutter_test/flutter_test.dart';
import 'package:cube_timer/utils/time_formatter.dart';

void main() {
  group('TimeFormatter Tests', () {
    test('formats under a second correctly', () {
      final formatted = TimeFormatter.formatDuration(const Duration(milliseconds: 450));
      expect(formatted, '00:00.45');
    });

    test('formats seconds and hundredths correctly', () {
      final formatted = TimeFormatter.formatDuration(const Duration(milliseconds: 9870));
      expect(formatted, '00:09.87');
    });

    test('formats minutes and seconds correctly', () {
      final formatted = TimeFormatter.formatDuration(const Duration(milliseconds: 65430));
      expect(formatted, '01:05.43');
    });

    test('formats zero duration correctly', () {
      final formatted = TimeFormatter.formatDuration(Duration.zero);
      expect(formatted, '00:00.00');
    });

    test('formatInspection returns string of integer seconds', () {
      expect(TimeFormatter.formatInspection(15), '15');
      expect(TimeFormatter.formatInspection(3), '3');
      expect(TimeFormatter.formatInspection(0), '0');
    });

    test('formatTimestamp formats standard ISO-like date string', () {
      final date = DateTime(2026, 8, 12, 14, 30, 45);
      expect(TimeFormatter.formatTimestamp(date), '2026-08-12 14:30:45');
    });
  });
}
