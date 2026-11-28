import '../models/solve.dart';
import 'time_formatter.dart';

/// Calculates trimmed averages (Ao5, Ao12, Ao50, Ao100) according to WCA regulations:
/// - Best and worst times are trimmed (5% on each side for larger windows, 1 for small windows).
/// - Single DNF is treated as worst time.
/// - Returns 'DNF' if DNF count exceeds the allowed trim limit.
class AveragesCalculator {
  static String averageLabel(List<Solve> solves, int window) {
    if (solves.length < window || window <= 2) {
      return '-';
    }

    final recent = solves.take(window).toList();

    // Determine how many solves to trim from both fastest and slowest ends.
    // For Ao5 and Ao12, exactly 1 best and 1 worst are trimmed.
    // For >= 20 solves, standard WCA trimmed mean trims 5% from each side.
    final trimCount = window < 20 ? 1 : (window * 0.05).ceil();

    final dnfCount = recent.where((s) => s.isDNF).length;
    // If DNFs exceed the number of worst times trimmed, the average is DNF.
    if (dnfCount > trimCount) {
      return 'DNF';
    }

    final sortable = recent
        .map(
          (solve) => _SortableSolve(
            milliseconds: solve.timeInMilliseconds,
            isDNF: solve.isDNF,
          ),
        )
        .toList()
      ..sort();

    // Trim best from front and worst from back
    final trimmed = sortable.sublist(trimCount, sortable.length - trimCount);

    final validTimes = trimmed
        .where((entry) => !entry.isDNF && entry.milliseconds != null)
        .map((entry) => entry.milliseconds!)
        .toList();

    if (validTimes.isEmpty || validTimes.length != trimmed.length) {
      return 'DNF';
    }

    final total = validTimes.fold<int>(0, (sum, val) => sum + val);
    final average = total ~/ validTimes.length;

    return TimeFormatter.formatDuration(Duration(milliseconds: average));
  }
}

class _SortableSolve implements Comparable<_SortableSolve> {
  const _SortableSolve({
    required this.milliseconds,
    required this.isDNF,
  });

  final int? milliseconds;
  final bool isDNF;

  @override
  int compareTo(_SortableSolve other) {
    if (isDNF && other.isDNF) return 0;
    if (isDNF) return 1; // DNFs are sorted to the end (treated as infinite time)
    if (other.isDNF) return -1;
    return (milliseconds ?? 0).compareTo(other.milliseconds ?? 0);
  }
}
