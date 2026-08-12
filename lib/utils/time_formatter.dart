class TimeFormatter {
  static String formatDuration(Duration duration) {
    final totalHundredths = duration.inMilliseconds ~/ 10;
    final minutes = totalHundredths ~/ 6000;
    final seconds = (totalHundredths % 6000) ~/ 100;
    final hundredths = totalHundredths % 100;

    final minutesStr = minutes.toString().padLeft(2, '0');
    final secondsStr = seconds.toString().padLeft(2, '0');
    final hundredthsStr = hundredths.toString().padLeft(2, '0');

    return '$minutesStr:$secondsStr.$hundredthsStr';
  }

  static String formatTimestamp(DateTime timestamp) {
    final year = timestamp.year.toString().padLeft(4, '0');
    final month = timestamp.month.toString().padLeft(2, '0');
    final day = timestamp.day.toString().padLeft(2, '0');
    final hour = timestamp.hour.toString().padLeft(2, '0');
    final minute = timestamp.minute.toString().padLeft(2, '0');
    final second = timestamp.second.toString().padLeft(2, '0');
    return '$year-$month-$day $hour:$minute:$second';
  }
}

