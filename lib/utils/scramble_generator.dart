import 'dart:math';

/// Generates valid 3x3 Rubik's cube scrambles compliant with WCA move rules.
/// Prevents consecutive moves on the same face as well as redundant moves
/// on opposite faces along the same axis (e.g. R L R).
class ScrambleGenerator {
  static const List<String> _faces = ['R', 'L', 'U', 'D', 'F', 'B'];
  static const List<String> _suffixes = ['', "'", '2'];

  /// Mapping each face to its axis index:
  /// 0: R/L axis, 1: U/D axis, 2: F/B axis
  static const Map<String, int> _faceAxes = {
    'R': 0,
    'L': 0,
    'U': 1,
    'D': 1,
    'F': 2,
    'B': 2,
  };

  static final Random _random = Random.secure();

  /// Generates a standard 3x3 scramble (default 20 moves).
  static String generate3x3({int length = 20}) {
    if (length <= 0) return '';

    final moves = <String>[];
    String? lastFace;
    String? secondLastFace;

    while (moves.length < length) {
      final face = _faces[_random.nextInt(_faces.length)];

      // Disallow consecutive moves on the same face (e.g. R R')
      if (face == lastFace) {
        continue;
      }

      // Disallow moves on the same axis if separated by the opposite face (e.g. R L R)
      if (secondLastFace != null &&
          _faceAxes[face] == _faceAxes[lastFace] &&
          _faceAxes[face] == _faceAxes[secondLastFace]) {
        continue;
      }

      secondLastFace = lastFace;
      lastFace = face;

      final suffix = _suffixes[_random.nextInt(_suffixes.length)];
      moves.add('$face$suffix');
    }

    return moves.join(' ');
  }
}
