import 'package:fluxer_app/features/members/domain/member_list_viewport_state.dart';
import 'package:fluxer_app/features/members/presentation/widgets/motion/row_layout.dart';
import 'package:fluxer_dart/gateway.dart';

class MemberListRowTracker {
  static const Duration _kSettle = Duration(milliseconds: 220);
  static const int _kAnchorCandidates = 3;
  static const int _kAnchorMaxRowShift = 3;

  int _seq = -1;
  Map<int, MemberListViewportRow>? _rows;
  List<MemberListGroup>? _groups;
  MemberListRowLayout _layout = MemberListRowLayout.empty;
  Map<String, double> _slides = const <String, double>{};
  Set<String> _entering = const <String>{};
  DateTime? _startedAt;

  int get seq => _seq;

  MemberListRowLayout get layout => _layout;

  double update({
    required MemberListViewportListState list,
    required MemberListRowExtents extents,
    required double scrollOffset,
    required bool animates,
  }) {
    final MemberListMotion motion = list.motion;
    final bool sameSource =
        identical(list.rows, _rows) && identical(list.groups, _groups);
    if (motion.seq == _seq && sameSource) {
      return 0;
    }
    final MemberListRowLayout previous = _layout;
    final MemberListRowLayout next = MemberListRowLayout.of(list);
    final bool newMotion = motion.seq != _seq;
    _seq = motion.seq;
    _rows = list.rows;
    _groups = list.groups;
    _layout = next;
    if (!newMotion) {
      return 0;
    }
    _slides = const <String, double>{};
    _entering = const <String>{};
    if (previous.isEmpty) {
      return 0;
    }
    final double shift = motion.anchor && scrollOffset > 0
        ? _anchorShift(previous, next, extents, scrollOffset)
        : 0;
    if (!motion.animate || !animates) {
      return shift;
    }
    final Map<String, double> slides = <String, double>{};
    final Set<String> entering = <String>{};
    for (final MapEntry<String, int> entry in next.indexByKey.entries) {
      final int? previousIndex = previous.indexByKey[entry.key];
      if (previousIndex == null) {
        entering.add(entry.key);
        continue;
      }
      if (shift != 0) {
        continue;
      }
      final double delta =
          previous.topOf(previousIndex, extents) -
          next.topOf(entry.value, extents);
      if (delta != 0) {
        slides[entry.key] = delta;
      }
    }
    _slides = slides;
    _entering = entering;
    _startedAt = DateTime.now();
    return shift;
  }

  double slideFor(String key) => _isSettling ? _slides[key] ?? 0 : 0;

  bool isEntering(String key) => _isSettling && _entering.contains(key);

  bool get _isSettling {
    final DateTime? startedAt = _startedAt;
    return startedAt != null && DateTime.now().difference(startedAt) < _kSettle;
  }

  double _anchorShift(
    MemberListRowLayout previous,
    MemberListRowLayout next,
    MemberListRowExtents extents,
    double scrollOffset,
  ) {
    final List<MapEntry<String, int>> anchors =
        previous.indexByKey.entries
            .where(
              (MapEntry<String, int> entry) =>
                  previous.topOf(entry.value, extents) >= scrollOffset,
            )
            .toList()
          ..sort(
            (MapEntry<String, int> a, MapEntry<String, int> b) =>
                a.value.compareTo(b.value),
          );
    final List<double> shifts = <double>[
      for (final MapEntry<String, int> anchor in anchors.take(
        _kAnchorCandidates,
      ))
        if (next.indexByKey[anchor.key] case final int index)
          next.topOf(index, extents) - previous.topOf(anchor.value, extents),
    ];
    final double limit = _kAnchorMaxRowShift * extents.row;
    for (int index = 0; index < shifts.length; index += 1) {
      final double shift = shifts[index];
      if (shift.abs() <= limit ||
          (index + 1 < shifts.length && shift == shifts[index + 1])) {
        return shift;
      }
    }
    return 0;
  }
}
