import 'dart:convert';
import 'dart:typed_data';

import 'package:clock/clock.dart';
import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/chat/providers/upload/attachment_upload_client_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/stream_preview_uploader.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

const Duration _kLongestInterval = Duration(minutes: 5);
const Duration _kShortestInterval = Duration(minutes: 3);

VoiceState _self({String? guildId = 'g1', bool sharing = true}) => VoiceState(
  userId: 'me',
  guildId: guildId,
  channelId: 'c1',
  connectionId: 'mine',
  selfStream: sharing,
);

class _Session extends VoiceSession {
  _Session({this.guildId});

  final String? guildId;
  VideoSnapshot? snapshot = VideoSnapshot(
    width: 1,
    height: 1,
    rotation: 0,
    pixels: Uint8List(4),
  );
  int snapshots = 0;

  @override
  VoiceSessionState build() => VoiceSessionState(
    isConnected: true,
    guildId: guildId,
    channelId: 'c1',
    activeConnectionId: 'mine',
  );

  void leave() => state = const VoiceSessionState();

  @override
  Future<VideoSnapshot?> snapshotScreenShare({required int maxLongEdge}) async {
    snapshots++;
    return snapshot;
  }
}

class _Preferences extends AdvancedPreferences {
  @override
  AdvancedPreferencesState build() => const AdvancedPreferencesState();

  void hide({required bool hidden}) =>
      state = state.copyWith(disableStreamPreviews: hidden);
}

class _Server implements HttpClientAdapter {
  final List<String> log = <String>[];
  int maxBytes = 1000;
  int refusedUploads = 0;
  Duration uploadTakes = Duration.zero;

  Iterable<String> sent(String method) =>
      log.where((String line) => line.startsWith(method));

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    log.add('${options.method} ${options.uri.path}');
    if (options.method == 'PUT') {
      await Future<void>.delayed(uploadTakes);
      return ResponseBody.fromString('', refusedUploads-- > 0 ? 403 : 200);
    }
    if (options.method == 'DELETE') {
      return ResponseBody.fromString('', 204);
    }
    return ResponseBody.fromString(
      jsonEncode(<String, Object?>{
        'upload_url': 'https://uploads.example.com/preview',
        'method': 'PUT',
        'content_type': kStreamPreviewContentType,
        'expires_at': clock
            .now()
            .add(const Duration(minutes: 30))
            .toUtc()
            .toIso8601String(),
        'expires_in': 1800,
        'max_bytes': maxBytes,
      }),
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

const String _kPreview = '/streams/g1:c1:mine/preview';

void main() {
  late _Session session;
  late _Preferences preferences;
  late _Server server;
  late ProviderContainer container;

  void share({required bool sharing}) => container
      .read(voiceStatesMapProvider(readAccountUserId(container)).notifier)
      .update(_self(guildId: session.guildId, sharing: sharing));

  void run(
    void Function(FakeAsync time) body, {
    String? guildId = 'g1',
    bool sharing = true,
    void Function()? before,
  }) => fakeAsync((FakeAsync time) {
    session = _Session(guildId: guildId);
    preferences = _Preferences();
    server = _Server();
    Dio dio() =>
        Dio(BaseOptions(baseUrl: 'https://api.example.com'))
          ..httpClientAdapter = server;
    container = ProviderContainer(
      overrides: [
        voiceSessionProvider.overrideWith(() => session),
        advancedPreferencesProvider.overrideWith(() => preferences),
        fluxerClientProvider.overrideWithValue(FluxerClient(dio())),
        attachmentUploadDioProvider.overrideWithValue(dio()),
        streamPreviewEncoderProvider.overrideWithValue(
          (VideoSnapshot snapshot) async => Uint8List(100),
        ),
      ],
    );
    before?.call();
    container.read(streamPreviewUploaderProvider);
    share(sharing: sharing);
    time
      ..flushMicrotasks()
      ..elapse(const Duration(milliseconds: 100));
    body(time);
    container.dispose();
    time.flushMicrotasks();
  }, initialTime: DateTime.utc(2026, 12, 29));

  test('uploads a picture as soon as a screen is shared', () {
    run((FakeAsync time) {
      expect(server.log, <String>[
        'POST $_kPreview/upload-url',
        'PUT /preview',
      ]);
    });
  });

  test('uses the call key outside communities', () {
    run(guildId: null, (FakeAsync time) {
      expect(server.log.first, 'POST /streams/dm:c1:mine/preview/upload-url');
    });
  });

  test('sends nothing while no screen is shared', () {
    run(sharing: false, (FakeAsync time) {
      time.elapse(_kLongestInterval);
      expect(server.log, isEmpty);
      expect(session.snapshots, 0);
    });
  });

  test('keeps the picture fresh and reuses the upload address', () {
    run((FakeAsync time) {
      time.elapse(_kShortestInterval - const Duration(seconds: 1));
      expect(server.sent('PUT'), hasLength(1));
      time.elapse(_kLongestInterval - _kShortestInterval);
      expect(server.sent('PUT'), hasLength(2));
      expect(server.sent('POST'), hasLength(1));
      time.elapse(const Duration(minutes: 40));
      expect(server.sent('POST').length, greaterThan(1));
    });
  });

  test('tries again every second until the first picture arrives', () {
    run(before: () => session.snapshot = null, (FakeAsync time) {
      expect(session.snapshots, 1);
      time.elapse(const Duration(seconds: 3));
      expect(session.snapshots, 4);
      expect(server.log, isEmpty);
      time.elapse(const Duration(seconds: 60));
      expect(session.snapshots, kStreamPreviewUploadRetries);
    });
  });

  test('asks for a new address when an upload is refused', () {
    run(before: () => server.refusedUploads = 1, (FakeAsync time) {
      expect(server.sent('POST'), hasLength(2));
      expect(server.sent('PUT'), hasLength(2));
    });
  });

  test('skips a picture that is too large', () {
    run(before: () => server.maxBytes = 99, (FakeAsync time) {
      expect(server.sent('POST'), hasLength(1));
      expect(server.sent('PUT'), isEmpty);
    });
  });

  test('deletes the picture when the share ends', () {
    run((FakeAsync time) {
      share(sharing: false);
      time.elapse(const Duration(hours: 1));
      expect(server.log.last, 'DELETE $_kPreview');
      expect(server.sent('DELETE'), hasLength(1));
      expect(server.sent('PUT'), hasLength(1));
    });
  });

  test('stops and deletes the picture when the user leaves', () {
    run((FakeAsync time) {
      session.leave();
      time.elapse(const Duration(hours: 1));
      expect(server.sent('DELETE'), hasLength(1));
      expect(server.sent('PUT'), hasLength(1));
    });
  });

  test('follows the hide preview setting during a share', () {
    run((FakeAsync time) {
      preferences.hide(hidden: true);
      time.elapse(const Duration(hours: 1));
      expect(server.log.last, 'DELETE $_kPreview');
      expect(server.sent('PUT'), hasLength(1));

      preferences.hide(hidden: false);
      time.elapse(const Duration(milliseconds: 100));
      expect(server.sent('PUT'), hasLength(2));
    });
  });

  test('deletes a picture that finished uploading after the share ended', () {
    run(before: () => server.uploadTakes = const Duration(seconds: 5), (
      FakeAsync time,
    ) {
      share(sharing: false);
      time.elapse(const Duration(seconds: 1));
      expect(server.sent('DELETE'), isEmpty);
      time.elapse(const Duration(seconds: 10));
      expect(server.log.last, 'DELETE $_kPreview');
    });
  });
}
