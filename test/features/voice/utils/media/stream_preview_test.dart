import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/features/voice/utils/media/stream_preview.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:image/image.dart' as img;

class _BytesAdapter implements HttpClientAdapter {
  _BytesAdapter({required this.statusCode, this.bytes});

  final int statusCode;
  final List<int>? bytes;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (statusCode != 200 || bytes == null) {
      return ResponseBody.fromBytes(const <int>[], statusCode);
    }
    return ResponseBody.fromBytes(
      bytes!,
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>['image/jpeg'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('buildViewerStreamPreviewUrl', () {
    test('builds guild stream preview path', () {
      expect(
        buildViewerStreamPreviewUrl(
          baseUrl: 'https://api.example/v1',
          voice: const VoiceState(
            userId: 'u1',
            guildId: 'g1',
            channelId: 'c1',
            connectionId: 'conn1',
          ),
          isScreenShareTile: true,
        ),
        'https://api.example/v1/streams/g1:c1:conn1/preview',
      );
    });

    test('builds dm stream preview path', () {
      expect(
        buildViewerStreamPreviewUrl(
          baseUrl: 'https://api.example/v1',
          voice: const VoiceState(
            userId: 'u1',
            channelId: 'c1',
            connectionId: 'conn1',
          ),
          isScreenShareTile: true,
        ),
        'https://api.example/v1/streams/dm:c1:conn1/preview',
      );
    });

    test('returns null for camera tiles', () {
      expect(
        buildViewerStreamPreviewUrl(
          baseUrl: 'https://api.example/v1',
          voice: const VoiceState(
            userId: 'u1',
            guildId: 'g1',
            channelId: 'c1',
            connectionId: 'conn1',
          ),
          isScreenShareTile: false,
        ),
        isNull,
      );
    });
  });

  group('fetchStreamPreviewBytes', () {
    test('returns jpeg bytes on 200', () async {
      final Dio dio = Dio()
        ..httpClientAdapter = _BytesAdapter(
          statusCode: 200,
          bytes: const <int>[1, 2, 3],
        );
      final Uint8List? bytes = await fetchStreamPreviewBytes(
        dio: dio,
        previewUrl: 'https://api.example/v1/streams/g1:c1:conn1/preview',
      );
      expect(bytes, Uint8List.fromList(const <int>[1, 2, 3]));
    });

    test('returns null on 404', () async {
      final Dio dio = Dio()..httpClientAdapter = _BytesAdapter(statusCode: 404);
      final Uint8List? bytes = await fetchStreamPreviewBytes(
        dio: dio,
        previewUrl: 'https://api.example/v1/streams/g1:c1:conn1/preview',
      );
      expect(bytes, isNull);
    });
  });

  group('encodeStreamPreview', () {
    VideoSnapshot redThenBlue({required int rotation}) => VideoSnapshot(
      width: 32,
      height: 16,
      rotation: rotation,
      pixels: Uint8List.fromList(<int>[
        for (int row = 0; row < 16; row++)
          for (int column = 0; column < 32; column++)
            ...column < 16
                ? const <int>[255, 0, 0, 255]
                : const <int>[0, 0, 255, 255],
      ]),
    );

    Future<img.Image> encoded({required int rotation}) async => img.decodeJpg(
      await encodeStreamPreview(redThenBlue(rotation: rotation)),
    )!;

    test('keeps the size and colours', () async {
      final img.Image image = await encoded(rotation: 0);
      expect((image.width, image.height), (32, 16));
      expect(image.getPixel(4, 8).r, greaterThan(200));
      expect(image.getPixel(4, 8).b, lessThan(60));
      expect(image.getPixel(28, 8).b, greaterThan(200));
      expect(image.getPixel(28, 8).r, lessThan(60));
    });

    test('turns a sideways picture upright', () async {
      final img.Image quarter = await encoded(rotation: 90);
      expect((quarter.width, quarter.height), (16, 32));
      expect(quarter.getPixel(8, 4).r, greaterThan(200));
      expect(quarter.getPixel(8, 28).b, greaterThan(200));

      final img.Image threeQuarters = await encoded(rotation: 270);
      expect(threeQuarters.getPixel(8, 4).b, greaterThan(200));
    });
  });
}
