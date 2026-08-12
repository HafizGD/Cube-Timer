import '../utils/time_formatter.dart';

class Solve {
  Solve({
    required this.scramble,
    required this.isDNF,
    required this.timestamp,
    this.timeInMilliseconds,
  });

  final String scramble;
  final bool isDNF;
  final DateTime timestamp;
  final int? timeInMilliseconds;

  String get formattedTime =>
      isDNF || timeInMilliseconds == null
          ? 'DNF'
          : TimeFormatter.formatDuration(
              Duration(milliseconds: timeInMilliseconds!),
            );

  Map<String, dynamic> toMap() => {
        'scramble': scramble,
        'isDNF': isDNF,
        'timestamp': timestamp.toIso8601String(),
        'timeInMilliseconds': timeInMilliseconds,
      };

  factory Solve.fromMap(Map<String, dynamic> map) => Solve(
        scramble: map['scramble'] as String? ?? '',
        isDNF: map['isDNF'] as bool? ?? true,
        timestamp: DateTime.tryParse(map['timestamp'] as String? ?? '') ??
            DateTime.now(),
        timeInMilliseconds: map['timeInMilliseconds'] as int?,
      );
}

