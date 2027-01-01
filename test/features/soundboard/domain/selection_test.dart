import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/soundboard/domain/selection.dart';

Duration _s(double seconds) => Duration(milliseconds: (seconds * 1000).round());

(double, double) _range(SoundSelection selection) => (
  selection.start.inMilliseconds / 1000,
  selection.end.inMilliseconds / 1000,
);

void main() {
  test('starts with as much as a sound may hold', () {
    expect(_range(SoundSelection.initial(_s(9))), (0, 5.2));
    expect(_range(SoundSelection.initial(_s(3))), (0, 3));
    expect(SoundSelection.initial(_s(0.05)).isValid, isFalse);
  });

  test('the handles keep the selection between the limits', () {
    final SoundSelection selection = SoundSelection(
      start: _s(2),
      end: _s(6),
      total: _s(9),
    );
    expect(_range(selection.moveStart(_s(-9))), (0.8, 6));
    expect(_range(selection.moveStart(_s(9))), (5.9, 6));
    expect(_range(selection.moveEnd(_s(9))), (2, 7.2));
    expect(_range(selection.moveEnd(_s(-9))), (2, 2.1));
  });

  test('moving the selection keeps its length', () {
    final SoundSelection selection = SoundSelection(
      start: _s(2),
      end: _s(6),
      total: _s(9),
    );
    expect(_range(selection.shift(_s(1))), (3, 7));
    expect(_range(selection.shift(_s(9))), (5, 9));
    expect(_range(selection.shift(_s(-9))), (0, 4));
  });
}
