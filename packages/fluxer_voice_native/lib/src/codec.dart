import 'package:flutter/foundation.dart';

enum EngineVideoCodec {
  vp8(1, 'VP8', 'VP8'),
  vp9(2, 'VP9', 'VP9'),
  h264(3, 'H264', 'H.264'),
  h265(4, 'H265', 'H.265'),
  av1(5, 'AV1', 'AV1');

  const EngineVideoCodec(this.id, this.wireName, this.label);

  final int id;
  final String wireName;
  final String label;

  static EngineVideoCodec? of(int id) =>
      values.where((EngineVideoCodec codec) => codec.id == id).firstOrNull;
}

enum EngineEncoderPreference { automatic, hardware, software }

typedef EngineVideoEncoder = ({EngineVideoCodec codec, bool hardware});

@immutable
class EngineCodecSupport {
  const EngineCodecSupport(
    this.codec, {
    this.hardwareEncoder = false,
    this.softwareEncoder = false,
    this.hardwareDecoder = false,
    this.softwareDecoder = false,
  });

  static EngineCodecSupport? parse(Map<String, Object?> json) {
    final EngineVideoCodec? codec = EngineVideoCodec.of(json['codec']! as int);
    return codec == null
        ? null
        : EngineCodecSupport(
            codec,
            hardwareEncoder: json['hardware_encoder']! as bool,
            softwareEncoder: json['software_encoder']! as bool,
            hardwareDecoder: json['hardware_decoder']! as bool,
            softwareDecoder: json['software_decoder']! as bool,
          );
  }

  final EngineVideoCodec codec;
  final bool hardwareEncoder;
  final bool softwareEncoder;
  final bool hardwareDecoder;
  final bool softwareDecoder;

  bool get encodes => hardwareEncoder || softwareEncoder;

  bool get decodes => hardwareDecoder || softwareDecoder;
}

extension EngineCodecOffer on List<EngineCodecSupport> {
  List<Map<String, Object?>> offered(EngineEncoderPreference preference) =>
      <Map<String, Object?>>[
        for (final EngineCodecSupport support in this)
          <String, Object?>{
            'name': support.codec.wireName,
            'encode': support.encodes,
            'decode': support.decodes,
            'preferred': preference == EngineEncoderPreference.software
                ? support.softwareEncoder
                : support.hardwareEncoder,
          },
      ];
}
