import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';

const int kEngineIdentityKeyVersion = 2;
const int _kSecretBytes = 32;
const int _kPrivateKeyBytes = 83;
const List<int> _kCurveKeyPrefix = <int>[
  0x30,
  0x31,
  0x02,
  0x01,
  0x01,
  0x04,
  0x20,
];
const List<int> _kCurveKeySuffix = <int>[
  0xa0,
  0x0a,
  0x06,
  0x08,
  0x2a,
  0x86,
  0x48,
  0xce,
  0x3d,
  0x03,
  0x01,
  0x07,
];

@immutable
class EngineIdentity {
  const EngineIdentity({required this.publicKey, this.signature});

  final String publicKey;
  final String? signature;
}

@immutable
class EngineSavedIdentity {
  const EngineSavedIdentity({
    required this.privateKey,
    required this.sessionId,
  });

  final String privateKey;
  final String sessionId;
}

String createIdentityKey([Random? random]) {
  final Random source = random ?? Random.secure();
  List<int> secret() =>
      List<int>.generate(_kSecretBytes, (_) => source.nextInt(256));
  List<int> scalar = secret();
  while (!_isCurveScalar(scalar)) {
    scalar = secret();
  }
  return base64.encode(<int>[
    ...secret(),
    ..._kCurveKeyPrefix,
    ...scalar,
    ..._kCurveKeySuffix,
  ]);
}

bool _isCurveScalar(List<int> scalar) =>
    scalar.any((int byte) => byte != 0) &&
    scalar.take(4).any((int byte) => byte != 0xff);

bool isIdentityKey(String key) {
  try {
    return base64.decode(key).length == _kPrivateKeyBytes;
  } on FormatException {
    return false;
  }
}
