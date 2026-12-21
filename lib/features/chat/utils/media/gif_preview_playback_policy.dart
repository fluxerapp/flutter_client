class GifPreviewPlaybackCandidate {
  const GifPreviewPlaybackCandidate({
    required this.index,
    required this.top,
    required this.bottom,
  });

  final int index;
  final double top;
  final double bottom;
}

Set<int> visibleGifPreviewIndexes({
  required Iterable<GifPreviewPlaybackCandidate> candidates,
  required double viewportTop,
  required double viewportBottom,
}) => <int>{
  for (final GifPreviewPlaybackCandidate candidate in candidates)
    if (candidate.bottom >= viewportTop && candidate.top <= viewportBottom)
      candidate.index,
};
