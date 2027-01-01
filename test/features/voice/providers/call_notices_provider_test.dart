import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/providers/call_notices_provider.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

void main() {
  test('the good news goes away by itself, the rest stays', () {
    fakeAsync((FakeAsync async) {
      final ProviderContainer container = ProviderContainer();
      final CallNoticesNotifier notices = container.read(
        callNoticesProvider.notifier,
      );
      CallNotices shown() => container.read(callNoticesProvider);
      notices
        ..showSoftwareEncoder(EngineVideoCodec.h264)
        ..showQuality(EngineQualityNotice.staff);
      async.elapse(const Duration(minutes: 1));
      expect(shown().quality, EngineQualityNotice.staff);
      notices.showQuality(EngineQualityNotice.restored);
      async.elapse(const Duration(seconds: 5));
      expect(shown().quality, EngineQualityNotice.restored);
      async.elapse(const Duration(seconds: 1));
      expect(shown().quality, isNull);
      expect(shown().softwareEncoder, EngineVideoCodec.h264);
      notices.clear();
      expect(shown().softwareEncoder, isNull);
      container.dispose();
    });
  });
}
