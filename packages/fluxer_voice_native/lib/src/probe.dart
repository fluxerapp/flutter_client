import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:fluxer_voice_native/src/codec.dart';
import 'package:fluxer_voice_native/src/host_api.g.dart';
import 'package:fluxer_voice_native/src/native/bindings.dart';

const List<EngineCodecSupport> _kAssumedCodecs = <EngineCodecSupport>[
  EngineCodecSupport(
    EngineVideoCodec.h264,
    hardwareEncoder: true,
    hardwareDecoder: true,
  ),
];

Future<List<EngineCodecSupport>>? _codecs;

Future<List<EngineCodecSupport>> deviceVideoCodecs() =>
    _codecs ??= _probe().catchError((Object error, StackTrace stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'fluxer_voice_native',
        ),
      );
      return _kAssumedCodecs;
    });

Future<List<EngineCodecSupport>> _probe() async {
  if (Platform.isWindows || Platform.isLinux) {
    final String codecs = await Isolate.run(readVideoCodecs);
    return <EngineCodecSupport>[
      for (final Object? codec in jsonDecode(codecs) as List<Object?>)
        ?EngineCodecSupport.parse(codec! as Map<String, Object?>),
    ];
  }
  return <EngineCodecSupport>[
    for (final VideoCodecSupport support in await EngineHostApi().videoCodecs())
      if (EngineVideoCodec.of(support.codec) case final EngineVideoCodec codec)
        EngineCodecSupport(
          codec,
          hardwareEncoder: support.hardwareEncoder,
          softwareEncoder: support.softwareEncoder,
          hardwareDecoder: support.hardwareDecoder,
          softwareDecoder: support.softwareDecoder,
        ),
  ];
}
