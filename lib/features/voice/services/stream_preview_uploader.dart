import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:clock/clock.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/providers/upload/attachment_upload_client_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/media/participant_track_resolver.dart';
import 'package:fluxer_app/features/voice/utils/media/stream_preview.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

const String kStreamPreviewContentType = 'image/jpeg';
const Duration _kUploadRetryInterval = Duration(seconds: 1);
const int kStreamPreviewUploadRetries = 10;
const Duration _kUploadInterval = Duration(minutes: 4);
const Duration _kUploadJitter = Duration(minutes: 1);
const Duration _kUploadUrlMargin = Duration(minutes: 1);
const Duration _kUploadTimeout = Duration(seconds: 30);
const int _kUploadAttempts = 2;

typedef SharedStream = ({String channelId, String streamKey});

typedef StreamPreviewEncoder =
    Future<Uint8List> Function(VideoSnapshot snapshot);

final streamPreviewEncoderProvider = Provider<StreamPreviewEncoder>(
  (Ref ref) => encodeStreamPreview,
);

final previewedStreamProvider = Provider<SharedStream?>((Ref ref) {
  final (:String? guildId, :String? channelId, :String? connectionId) = ref
      .watch(
        voiceSessionProvider.select(
          (VoiceSessionState s) => (
            guildId: s.guildId,
            channelId: s.isConnected ? s.channelId : null,
            connectionId: s.activeConnectionId,
          ),
        ),
      );
  if (channelId == null || connectionId == null) {
    return null;
  }
  final bool sharing = ref.watch(
    activeSelfVoiceStateProvider.select(
      (VoiceState? self) =>
          self != null && self.channelId == channelId && self.selfStream,
    ),
  );
  final bool hidden = ref.watch(
    advancedPreferencesProvider.select(
      (AdvancedPreferencesState preferences) =>
          preferences.disableStreamPreviews,
    ),
  );
  return sharing && !hidden
      ? (
          channelId: channelId,
          streamKey: viewerStreamKey(
            guildId: guildId,
            channelId: channelId,
            connectionId: connectionId,
          ),
        )
      : null;
});

final streamPreviewUploaderProvider = Provider<StreamPreviewUploader>((
  Ref ref,
) {
  final StreamPreviewUploader uploader = StreamPreviewUploader(ref);
  ref.onDispose(uploader.dispose);
  return uploader;
});

class StreamPreviewUploader {
  StreamPreviewUploader(this._ref) {
    _stream = _ref.container.listen<SharedStream?>(
      previewedStreamProvider,
      (_, SharedStream? stream) => _show(stream),
      fireImmediately: true,
    );
  }

  final Ref _ref;
  late final ProviderSubscription<SharedStream?> _stream;
  _StreamPreview? _preview;

  void _show(SharedStream? stream) {
    _preview?.close();
    _preview = stream == null ? null : _StreamPreview(_ref.container, stream);
  }

  void dispose() {
    _stream.close();
    _show(null);
  }
}

class _StreamPreview {
  _StreamPreview(this._container, this._stream) {
    unawaited(_update());
  }

  final ProviderContainer _container;
  final SharedStream _stream;
  final math.Random _random = math.Random();
  StreamPreviewUploadUrlResponseSchema? _target;
  Timer? _next;
  int _failures = 0;
  bool _uploaded = false;
  bool _closed = false;

  Future<void> _update() async {
    final bool uploaded = await _upload();
    if (_closed) {
      if (uploaded) {
        await _delete();
      }
      return;
    }
    if (uploaded) {
      _uploaded = true;
    } else {
      _failures++;
    }
    _next = Timer(_delay, () => unawaited(_update()));
  }

  Duration get _delay => !_uploaded && _failures < kStreamPreviewUploadRetries
      ? _kUploadRetryInterval
      : _kUploadInterval + _kUploadJitter * (_random.nextDouble() * 2 - 1);

  Future<bool> _upload() async {
    try {
      final VideoSnapshot? snapshot = await _container
          .read(voiceSessionProvider.notifier)
          .snapshotScreenShare(maxLongEdge: kStreamPreviewMaxLongEdge);
      if (snapshot == null || _closed) {
        return false;
      }
      final Uint8List image = await _container.read(
        streamPreviewEncoderProvider,
      )(snapshot);
      for (int attempt = 1; !_closed; attempt++) {
        try {
          return await _send(image);
        } on DioException {
          _target = null;
          if (attempt == _kUploadAttempts) {
            rethrow;
          }
        }
      }
    } on Object catch (error) {
      if (!_closed) {
        talker.warning('[Voice] Stream preview upload failed: $error');
      }
    }
    return false;
  }

  Future<bool> _send(Uint8List image) async {
    final StreamPreviewUploadUrlResponseSchema target = _target =
        _reusableTarget ?? await _requestTarget();
    if (_closed || image.length > target.maxBytes) {
      return false;
    }
    await _container
        .read(attachmentUploadDioProvider)
        .put<void>(
          target.uploadUrl,
          data: image,
          options: Options(
            contentType: target.contentType,
            sendTimeout: _kUploadTimeout,
            receiveTimeout: _kUploadTimeout,
            headers: <String, Object?>{
              Headers.contentLengthHeader: image.length,
            },
          ),
        );
    return true;
  }

  StreamPreviewUploadUrlResponseSchema? get _reusableTarget {
    final StreamPreviewUploadUrlResponseSchema? target = _target;
    final DateTime usableUntil = clock.now().add(_kUploadUrlMargin);
    return target != null && target.expiresAt.isAfter(usableUntil)
        ? target
        : null;
  }

  Future<StreamPreviewUploadUrlResponseSchema> _requestTarget() => _container
      .read(fluxerClientProvider)
      .channels
      .createStreamPreviewUploadUrl(
        streamKey: _stream.streamKey,
        body: StreamPreviewUploadUrlBodySchema(
          channelId: _stream.channelId,
          contentType: kStreamPreviewContentType,
        ),
      );

  Future<void> _delete() async {
    try {
      await _container
          .read(fluxerClientProvider)
          .channels
          .deleteStreamPreview(streamKey: _stream.streamKey);
    } on Object catch (error) {
      talker.debug('[Voice] Stream preview was not deleted: $error');
    }
  }

  void close() {
    _closed = true;
    _next?.cancel();
    if (_uploaded) {
      unawaited(_delete());
    }
  }
}
