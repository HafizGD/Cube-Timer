import '../models/solve.dart';
import 'time_formatter.dart';

class AveragesCalculator {
  static String averageLabel(List<Solve> solves, int window) {
    if (solves.length < window) {
      return '-';
    }
    final recent = solves.take(window).toList();
    final dnfCount = recent.where((s) => s.isDNF).length;
    if (dnfCount >= 2) {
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

    if (sortable.length <= 2) {
      return '-';
    }

    final trimmed = sortable.sublist(1, sortable.length - 1);
    final validTimes = trimmed
        .where((entry) => !entry.isDNF && entry.milliseconds != null)
        .map((entry) => entry.milliseconds!)
        .toList();

    if (validTimes.isEmpty) {
      return 'DNF';
    }

    final average =
        validTimes.reduce((a, b) => a + b) ~/ validTimes.length;
    return TimeFormatter.formatDuration(
      Duration(milliseconds: average),
    );
  }
}

class _SortableSolve implements Comparable<_SortableSolve> {
  _SortableSolve({
    required this.milliseconds,
    required this.isDNF,
  });

  final int? milliseconds;
  final bool isDNF;

  @override
  int compareTo(_SortableSolve other) {
    if (isDNF && other.isDNF) return 0;
    if (isDNF) return 1;
    if (other.isDNF) return -1;
    return (milliseconds ?? 0).compareTo(other.milliseconds ?? 0);
  }
}

