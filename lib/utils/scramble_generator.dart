import 'dart:math';

class ScrambleGenerator {
  static final List<String> _faces = ['R', 'L', 'U', 'D', 'F', 'B'];
  static final List<String> _suffixes = ['', '\'', '2'];
  static final Random _random = Random.secure();

  static String generate3x3({int length = 20}) {
    final buffer = <String>[];
    String? lastFace;

    while (buffer.length < length) {
      final face = _faces[_random.nextInt(_faces.length)];
      if (face == lastFace) {
        continue;
      }
      lastFace = face;
      final suffix = _suffixes[_random.nextInt(_suffixes.length)];
      buffer.add('$face$suffix');
    }

    return buffer.join(' ');
  }
}

