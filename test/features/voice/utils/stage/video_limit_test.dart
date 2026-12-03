import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/stage/video_limit.dart';

void main() {
  test('video follows the server flag first', () {
    expect(
      resolveStageVideoAllowed(
        videoEnabled: true,
        speakers: 1,
        listeners: 10000,
        maxVideoUsers: 300,
      ),
      isTrue,
    );
    expect(
      resolveStageVideoAllowed(
        videoEnabled: false,
        speakers: 1,
        listeners: 1,
        maxVideoUsers: 300,
      ),
      isFalse,
    );
  });

  test('without a server flag, exact counts are compared to the limit', () {
    expect(
      resolveStageVideoAllowed(
        videoEnabled: null,
        speakers: 5,
        listeners: 295,
        maxVideoUsers: 300,
      ),
      isTrue,
    );
    expect(
      resolveStageVideoAllowed(
        videoEnabled: null,
        speakers: 5,
        listeners: 296,
        maxVideoUsers: 300,
      ),
      isFalse,
    );
  });
}
