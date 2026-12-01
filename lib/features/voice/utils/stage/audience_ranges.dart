import 'package:fluxer_app/features/voice/domain/stage_audience.dart';

const int _kAudienceRangeSpan = 100;
const int _kAudienceMaxRanges = 3;

StageAudienceRanges buildStageAudienceRanges(
  int firstVisibleIndex,
  int lastVisibleIndex,
) {
  final StageAudienceRanges ranges = <(int, int)>[(0, _kAudienceRangeSpan - 1)];
  final int firstChunk =
      (firstVisibleIndex < 0 ? 0 : firstVisibleIndex) ~/ _kAudienceRangeSpan;
  final int lastChunk =
      (lastVisibleIndex < 0 ? 0 : lastVisibleIndex) ~/ _kAudienceRangeSpan;
  for (
    int chunk = firstChunk < 1 ? 1 : firstChunk;
    chunk <= lastChunk && ranges.length < _kAudienceMaxRanges;
    chunk++
  ) {
    ranges.add((
      chunk * _kAudienceRangeSpan,
      chunk * _kAudienceRangeSpan + _kAudienceRangeSpan - 1,
    ));
  }
  return ranges;
}
