import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/domain/stage_counts.dart';
import 'package:fluxer_app/features/voice/utils/stage/video_limit.dart';

void main() {
  test('video follows the server flag, then the rounded audience size', () {
    expect(
      resolveStageVideoAllowed(
        counts: const StageCounts(
          listenerCount: 10000,
          speakerCount: 1,
          requestCount: 0,
          videoEnabled: true,
        ),
        maxVideoUsers: 300,
      ),
      isTrue,
    );
    expect(
      resolveStageVideoAllowed(
        counts: const StageCounts(
          listenerCount: 290,
          speakerCount: 5,
          requestCount: 0,
        ),
        maxVideoUsers: 300,
      ),
      isFalse,
    );
    expect(
      resolveStageVideoAllowed(
        counts: const StageCounts(
          listenerCount: 90,
          speakerCount: 5,
          requestCount: 0,
        ),
        maxVideoUsers: 300,
      ),
      isTrue,
    );
  });
}
