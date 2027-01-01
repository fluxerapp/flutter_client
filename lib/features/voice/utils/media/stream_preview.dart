import 'dart:isolate';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:image/image.dart' as img;

const Duration kStreamPreviewRefreshInterval = Duration(seconds: 60);
const Duration kStreamPreviewInitialRetryInterval = Duration(seconds: 1);
const int kStreamPreviewInitialRetryMaxAttempts = 10;

const int kStreamPreviewMaxLongEdge = 640;
const int _kStreamPreviewJpegQuality = 70;
const int _kPixelChannels = 4;

const ColorFilter kStreamPreviewBrightnessFilter = ColorFilter.matrix(<double>[
  0.4,
  0,
  0,
  0,
  0,
  0,
  0.4,
  0,
  0,
  0,
  0,
  0,
  0.4,
  0,
  0,
  0,
  0,
  0,
  1,
  0,
]);

Future<Uint8List?> fetchStreamPreviewBytes({
  required Dio dio,
  required String previewUrl,
  CancelToken? cancelToken,
}) async {
  if (previewUrl.isEmpty) {
    return null;
  }
  try {
    final Response<List<int>> response = await dio.get<List<int>>(
      previewUrl,
      cancelToken: cancelToken,
      options: Options(
        responseType: ResponseType.bytes,
        validateStatus: (int? status) => status == 200,
      ),
    );
    final List<int>? data = response.data;
    if (data == null || data.isEmpty) {
      return null;
    }
    if (data is Uint8List) {
      return data;
    }
    return Uint8List.fromList(data);
  } on DioException {
    return null;
  }
}

Future<Uint8List> encodeStreamPreview(VideoSnapshot snapshot) =>
    Isolate.run(() {
      final img.Image image = img.Image.fromBytes(
        width: snapshot.width,
        height: snapshot.height,
        bytes: snapshot.pixels.buffer,
        bytesOffset: snapshot.pixels.offsetInBytes,
        numChannels: _kPixelChannels,
      );
      return img.encodeJpg(
        snapshot.rotation == 0
            ? image
            : img.copyRotate(image, angle: snapshot.rotation),
        quality: _kStreamPreviewJpegQuality,
      );
    });
