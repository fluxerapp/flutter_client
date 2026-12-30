import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/src/codec.dart';
import 'package:fluxer_voice_native/testing.dart';

void main() {
  Set<Object?> preferred(EngineEncoderPreference preference) => <Object?>{
    for (final Map<String, Object?> codec in testVideoCodecs.offered(
      preference,
    ))
      if (codec['preferred']! as bool) codec['name'],
  };

  test('hardware encoders are preferred unless software is chosen', () {
    expect(preferred(EngineEncoderPreference.automatic), <String>{'H264'});
    expect(preferred(EngineEncoderPreference.hardware), <String>{'H264'});
    expect(preferred(EngineEncoderPreference.software), <String>{'VP8'});
  });

  test('reads the codecs a desktop engine reports', () {
    final Map<String, Object?> report = <String, Object?>{
      'codec': 5,
      'hardware_encoder': false,
      'software_encoder': false,
      'hardware_decoder': true,
      'software_decoder': true,
    };
    final EngineCodecSupport support = EngineCodecSupport.parse(report)!;
    expect(support.codec, EngineVideoCodec.av1);
    expect(support.encodes, isFalse);
    expect(support.decodes, isTrue);
    expect(
      EngineCodecSupport.parse(<String, Object?>{...report, 'codec': 9}),
      isNull,
    );
  });
}
