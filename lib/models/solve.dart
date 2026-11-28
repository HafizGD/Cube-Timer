import '../utils/time_formatter.dart';

class Solve {
  const Solve({
    required this.scramble,
    required this.isDNF,
    required this.timestamp,
    this.timeInMilliseconds,
  });

  final String scramble;
  final bool isDNF;
  final DateTime timestamp;
  final int? timeInMilliseconds;

  /// Returns formatted time string or 'DNF' if solve was unfinished.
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

  factory Solve.fromMap(Map<String, dynamic> map) {
    final rawIsDNF = map['isDNF'];
    final timeMs = map['timeInMilliseconds'] as int?;

    return Solve(
      scramble: map['scramble'] as String? ?? '',
      isDNF: rawIsDNF is bool ? rawIsDNF : (timeMs == null),
      timestamp: DateTime.tryParse(map['timestamp'] as String? ?? '') ??
          DateTime.now(),
      timeInMilliseconds: timeMs,
    );
  }

  Solve copyWith({
    String? scramble,
    bool? isDNF,
    DateTime? timestamp,
    int? timeInMilliseconds,
  }) {
    return Solve(
      scramble: scramble ?? this.scramble,
      isDNF: isDNF ?? this.isDNF,
      timestamp: timestamp ?? this.timestamp,
      timeInMilliseconds: timeInMilliseconds ?? this.timeInMilliseconds,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Solve &&
          runtimeType == other.runtimeType &&
          scramble == other.scramble &&
          isDNF == other.isDNF &&
          timestamp == other.timestamp &&
          timeInMilliseconds == other.timeInMilliseconds;

  @override
  int get hashCode => Object.hash(
        scramble,
        isDNF,
        timestamp,
        timeInMilliseconds,
      );

  @override
  String toString() =>
      'Solve(time: $formattedTime, isDNF: $isDNF, scramble: $scramble, timestamp: $timestamp)';
}
