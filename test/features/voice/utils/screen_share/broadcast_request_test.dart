// ignore_for_file: document_ignores

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/broadcast_request.dart';
import 'package:livekit_client/src/managers/broadcast_manager.dart';

const MethodChannel _liveKit = MethodChannel('livekit_client');

Future<void> _broadcasting({required bool active}) =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
          _liveKit.name,
          _liveKit.codec.encodeMethodCall(
            MethodCall('broadcastStateChanged', active),
          ),
          null,
        );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_liveKit, (MethodCall call) async => null);
  });

  tearDown(() async {
    BroadcastRequest.cancelPending();
    await _broadcasting(active: false);
  });

  testWidgets('starts once the broadcast is live', (WidgetTester tester) async {
    int starts = 0;
    await BroadcastRequest.start(() => starts++);
    expect(BroadcastManager().shouldPublishTrack, isFalse);
    expect(starts, 0);
    await _broadcasting(active: true);
    await _broadcasting(active: true);
    expect(starts, 1);
    expect(BroadcastManager().shouldPublishTrack, isTrue);
  });

  testWidgets('a newer request replaces the one before it', (
    WidgetTester tester,
  ) async {
    final List<String> started = <String>[];
    await BroadcastRequest.start(() => started.add('first'));
    await BroadcastRequest.start(() => started.add('second'));
    await _broadcasting(active: true);
    expect(started, <String>['second']);
  });

  testWidgets('gives up after its timeout', (WidgetTester tester) async {
    int starts = 0;
    await BroadcastRequest.start(
      () => starts++,
      timeout: const Duration(minutes: 1),
    );
    await tester.pump(const Duration(minutes: 1));
    expect(BroadcastManager().shouldPublishTrack, isTrue);
    await _broadcasting(active: true);
    expect(starts, 0);
  });
}
