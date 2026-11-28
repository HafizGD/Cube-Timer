import 'package:flutter_test/flutter_test.dart';
import 'package:cube_timer/models/solve.dart';

void main() {
  group('Solve Model Tests', () {
    test('formattedTime returns DNF when isDNF is true', () {
      final solve = Solve(
        scramble: "R U R' U'",
        isDNF: true,
        timestamp: DateTime.now(),
        timeInMilliseconds: 12500,
      );
      expect(solve.formattedTime, 'DNF');
    });

    test('formattedTime returns DNF when timeInMilliseconds is null', () {
      final solve = Solve(
        scramble: "R U R' U'",
        isDNF: false,
        timestamp: DateTime.now(),
        timeInMilliseconds: null,
      );
      expect(solve.formattedTime, 'DNF');
    });

    test('formattedTime returns formatted string for valid solve', () {
      final solve = Solve(
        scramble: "R U R' U'",
        isDNF: false,
        timestamp: DateTime.now(),
        timeInMilliseconds: 9450,
      );
      expect(solve.formattedTime, '00:09.45');
    });

    test('toMap and fromMap serialization roundtrip', () {
      final timestamp = DateTime(2026, 5, 20, 10, 15, 30);
      final original = Solve(
        scramble: "F2 R2 U' B2 D2",
        isDNF: false,
        timestamp: timestamp,
        timeInMilliseconds: 15420,
      );

      final map = original.toMap();
      final reconstructed = Solve.fromMap(map);

      expect(reconstructed.scramble, original.scramble);
      expect(reconstructed.isDNF, original.isDNF);
      expect(reconstructed.timeInMilliseconds, original.timeInMilliseconds);
      expect(reconstructed.timestamp, original.timestamp);
      expect(reconstructed, original);
    });
  });
}
