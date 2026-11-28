import 'package:flutter_test/flutter_test.dart';
import 'package:cube_timer/models/solve.dart';
import 'package:cube_timer/utils/averages_calculator.dart';

void main() {
  group('AveragesCalculator Tests', () {
    Solve makeSolve(int? ms, {bool dnf = false}) {
      return Solve(
        scramble: "R U R' U'",
        isDNF: dnf,
        timestamp: DateTime.now(),
        timeInMilliseconds: ms,
      );
    }

    test('returns dash if fewer solves than window', () {
      final solves = [
        makeSolve(10000),
        makeSolve(11000),
        makeSolve(12000),
      ];
      expect(AveragesCalculator.averageLabel(solves, 5), '-');
    });

    test('calculates Ao5 trimming best and worst', () {
      // Solves: 10.00, 12.00, 14.00, 16.00, 18.00
      // Trim 10.00 and 18.00 -> remaining: 12.00, 14.00, 16.00 -> Avg: 14.00
      final solves = [
        makeSolve(10000),
        makeSolve(12000),
        makeSolve(14000),
        makeSolve(16000),
        makeSolve(18000),
      ];
      expect(AveragesCalculator.averageLabel(solves, 5), '00:14.00');
    });

    test('handles 1 DNF in Ao5 as worst time', () {
      // Solves: 10.00, 12.00, 14.00, 16.00, DNF
      // Trim 10.00 (best) and DNF (worst) -> remaining: 12.00, 14.00, 16.00 -> Avg: 14.00
      final solves = [
        makeSolve(10000),
        makeSolve(12000),
        makeSolve(14000),
        makeSolve(16000),
        makeSolve(null, dnf: true),
      ];
      expect(AveragesCalculator.averageLabel(solves, 5), '00:14.00');
    });

    test('returns DNF if 2 or more DNFs in Ao5', () {
      final solves = [
        makeSolve(10000),
        makeSolve(12000),
        makeSolve(14000),
        makeSolve(null, dnf: true),
        makeSolve(null, dnf: true),
      ];
      expect(AveragesCalculator.averageLabel(solves, 5), 'DNF');
    });
  });
}
