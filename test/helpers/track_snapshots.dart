import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/src/host_api.g.dart';

const String _kChannel =
    'dev.flutter.pigeon.fluxer_voice_native.EngineHostApi.snapshotTrack';

List<String> recordTrackSnapshots() {
  final List<String> requests = <String>[];
  final TestDefaultBinaryMessenger messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        ..setMockMessageHandler(_kChannel, (ByteData? message) async {
          final List<Object?> arguments =
              EngineHostApi.pigeonChannelCodec.decodeMessage(message)!
                  as List<Object?>;
          requests.add(arguments.join(':'));
          return EngineHostApi.pigeonChannelCodec.encodeMessage(<Object?>[
            VideoSnapshot(
              width: 1,
              height: 1,
              rotation: 0,
              pixels: Uint8List(4),
            ),
          ]);
        });
  addTearDown(() => messenger.setMockMessageHandler(_kChannel, null));
  return requests;
}
