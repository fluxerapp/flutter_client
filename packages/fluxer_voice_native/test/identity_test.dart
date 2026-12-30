import 'dart:convert';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class _ScriptedRandom implements Random {
  _ScriptedRandom(this._bytes);

  final List<int> _bytes;
  int _next = 0;

  @override
  int nextInt(int max) => _bytes[_next++ % _bytes.length];

  @override
  bool nextBool() => throw UnimplementedError();

  @override
  double nextDouble() => throw UnimplementedError();
}

void main() {
  test('a new identity key has the layout the engine imports', () {
    final List<int> key = base64.decode(
      createIdentityKey(_ScriptedRandom(<int>[7])),
    );
    expect(key, hasLength(83));
    expect(key.take(32), everyElement(7));
    expect(key.sublist(32, 39), <int>[0x30, 0x31, 2, 1, 1, 4, 0x20]);
    expect(key.sublist(39, 71), everyElement(7));
    expect(key.sublist(71).take(4), <int>[0xa0, 0x0a, 6, 8]);
  });

  test('two identity keys differ', () {
    expect(createIdentityKey(), isNot(createIdentityKey()));
  });

  test('numbers outside the curve are drawn again', () {
    final List<int> key = base64.decode(
      createIdentityKey(
        _ScriptedRandom(<int>[
          ...List<int>.filled(32, 0xff),
          ...List<int>.filled(32, 0),
          ...List<int>.filled(32, 9),
          ...List<int>.filled(32, 5),
        ]),
      ),
    );
    expect(key.sublist(39, 71), everyElement(9));
    expect(key.take(32), everyElement(5));
  });

  test('only complete keys count as identity keys', () {
    expect(isIdentityKey(createIdentityKey()), isTrue);
    expect(isIdentityKey(base64.encode(<int>[1, 2, 3])), isFalse);
    expect(isIdentityKey('not base64!'), isFalse);
  });
}
