import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/media/gif_preview_playback_policy.dart';

void main() {
  const List<GifPreviewPlaybackCandidate> candidates =
      <GifPreviewPlaybackCandidate>[
        GifPreviewPlaybackCandidate(index: 0, top: -120, bottom: -20),
        GifPreviewPlaybackCandidate(index: 1, top: 0, bottom: 100),
        GifPreviewPlaybackCandidate(index: 2, top: 0, bottom: 100),
        GifPreviewPlaybackCandidate(index: 3, top: 140, bottom: 240),
        GifPreviewPlaybackCandidate(index: 4, top: 260, bottom: 360),
      ];

  test('plays every preview inside the viewport', () {
    expect(
      visibleGifPreviewIndexes(
        candidates: candidates,
        viewportTop: 0,
        viewportBottom: 250,
      ),
      <int>{1, 2, 3},
    );
  });

  test('ignores previews outside the viewport', () {
    expect(
      visibleGifPreviewIndexes(
        candidates: candidates,
        viewportTop: 250,
        viewportBottom: 420,
      ),
      <int>{4},
    );
  });
}
