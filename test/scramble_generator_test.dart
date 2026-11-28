import 'package:flutter_test/flutter_test.dart';
import 'package:cube_timer/utils/scramble_generator.dart';

void main() {
  group('ScrambleGenerator Tests', () {
    test('generates scramble with requested length', () {
      final scramble = ScrambleGenerator.generate3x3(length: 20);
      final moves = scramble.split(' ');
      expect(moves.length, 20);
    });

    test('does not contain consecutive moves on the same face', () {
      for (var i = 0; i < 50; i++) {
        final scramble = ScrambleGenerator.generate3x3(length: 25);
        final moves = scramble.split(' ');
        for (var j = 0; j < moves.length - 1; j++) {
          final faceCurrent = moves[j][0];
          final faceNext = moves[j + 1][0];
          expect(faceCurrent != faceNext, isTrue,
              reason: 'Move $j ($faceCurrent) and ${j + 1} ($faceNext) share the same face');
        }
      }
    });

    test('handles zero or negative length gracefully', () {
      expect(ScrambleGenerator.generate3x3(length: 0), '');
      expect(ScrambleGenerator.generate3x3(length: -5), '');
    });
  });
}
