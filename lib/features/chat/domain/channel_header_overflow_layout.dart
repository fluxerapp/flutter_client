import 'package:fluxer_app/features/chat/domain/channel_header_overflow_slot.dart';
import 'package:fluxer_app/features/chat/domain/channel_header_search_size.dart';

class ChannelHeaderOverflowLayout {
  const ChannelHeaderOverflowLayout({
    required this.slots,
    required this.fixedCount,
    required this.headerWidth,
  });

  static const double _kBaseWidth = 320;
  static const double _kStepWidth = 40;
  static const int _kMediumSearchRankOffset = 2;
  static const int _kFullSearchRankOffset = 5;

  final List<ChannelHeaderOverflowSlot> slots;
  final int fixedCount;
  final double? headerWidth;

  int get rank => fixedCount + slots.length;

  bool _narrowerThanRank(int rank) {
    final double? width = headerWidth;
    return width != null && width < _kBaseWidth + _kStepWidth * rank;
  }

  bool isHidden(ChannelHeaderOverflowSlot slot) {
    final int index = slots.indexOf(slot);
    return index >= 0 && _narrowerThanRank(fixedCount + index + 1);
  }

  bool isShown(ChannelHeaderOverflowSlot slot) =>
      slots.contains(slot) && !isHidden(slot);

  List<ChannelHeaderOverflowSlot> get hiddenSlots =>
      slots.where(isHidden).toList(growable: false);

  bool get showsMoreButton => slots.isNotEmpty && _narrowerThanRank(rank);

  ChannelHeaderSearchSize get searchSize {
    if (!_narrowerThanRank(rank + _kFullSearchRankOffset)) {
      return ChannelHeaderSearchSize.full;
    }
    if (!_narrowerThanRank(rank + _kMediumSearchRankOffset)) {
      return ChannelHeaderSearchSize.medium;
    }
    return ChannelHeaderSearchSize.icon;
  }
}
