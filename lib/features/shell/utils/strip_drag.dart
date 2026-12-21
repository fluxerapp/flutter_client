import 'dart:math' as math;

import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/strip_item.dart';
import 'package:fluxer_app/features/shell/domain/tab_arrangement.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';

typedef StripBox = ({String id, double start, double width});

List<StripBox> layOutStrip(
  List<StripItem> items, {
  required double Function(StripItem item) widthOf,
  required double gap,
  String? joinedAfterId,
}) {
  final List<StripBox> boxes = <StripBox>[];
  double edge = 0;
  for (final StripItem item in items) {
    final double width = widthOf(item);
    boxes.add((id: item.id, start: edge, width: width));
    edge += width + (item.id == joinedAfterId ? 0 : gap);
  }
  return boxes;
}

class StripDrag {
  StripDrag._({
    required this.id,
    required this.isGroup,
    required this.gap,
    required List<StripBox> members,
    required this._others,
    required this._slots,
    required int current,
    required this._collapsed,
  }) : _members = members,
       _current = current,
       _target = current,
       _start = members.map((StripBox box) => box.start).reduce(math.min),
       _width =
           members
               .map((StripBox box) => box.start + box.width)
               .reduce(math.max) -
           members.map((StripBox box) => box.start).reduce(math.min);

  static StripDrag? begin(
    LocationTabsState state,
    String id, {
    required List<StripBox> boxes,
    required double gap,
  }) {
    final bool isGroup = state.groupWithId(id) != null;
    final Set<String> block = <String>{
      for (final StripItem item in state.stripItems)
        if (isGroup ? item.groupId == id : item.id == id) item.id,
    };
    final List<StripBox> members = boxes
        .where((StripBox box) => block.contains(box.id))
        .toList();
    if (members.isEmpty) {
      return null;
    }
    final StripSlots options = state.slotsFor(id);
    return StripDrag._(
      id: id,
      isGroup: isGroup,
      gap: gap,
      members: members,
      others: boxes.where((StripBox box) => !block.contains(box.id)).toList(),
      slots: options.slots,
      current: options.current,
      collapsed: <String>{
        for (final TabGroup group in state.groups)
          if (group.collapsed) group.id,
      },
    );
  }

  final String id;
  final bool isGroup;
  final double gap;
  final List<StripBox> _members;
  final List<StripBox> _others;
  final List<StripSlot> _slots;
  final int _current;
  final Set<String> _collapsed;
  final double _start;
  final double _width;

  int _target;
  double _offset = 0;
  String? _dropGroupId;
  Map<String, double> _starts = const <String, double>{};

  String? get dropGroupId => _dropGroupId;

  StripSlot? get slot => _target < 0 ? null : _slots[_target];

  StripSlot? get change => _target == _current ? null : slot;

  bool moves(String itemId) => _members.any((StripBox box) => box.id == itemId);

  double startOf(StripBox box) =>
      moves(box.id) ? box.start + _offset : _starts[box.id] ?? box.start;

  void follow(double delta) {
    final double wanted = _start + delta;
    final int into = _collapsedGroupAt(wanted + _width / 2);
    if (into >= 0) {
      _target = into;
      _offset = delta;
      _dropGroupId = _slots[into].groupId;
      _starts = const <String, double>{};
      return;
    }
    _dropGroupId = null;
    double nearest = double.infinity;
    double lowest = double.infinity;
    double highest = double.negativeInfinity;
    for (final (int position, StripSlot slot) in _slots.indexed) {
      final (double own, Map<String, double> starts) = _arranged(slot.index);
      lowest = math.min(lowest, own);
      highest = math.max(highest, own);
      final double distance = (own + _bias(position) - wanted).abs();
      if (distance < nearest) {
        nearest = distance;
        _target = position;
        _starts = starts;
      }
    }
    _offset = wanted.clamp(lowest, highest) - _start;
  }

  int _collapsedGroupAt(double center) {
    if (isGroup) {
      return -1;
    }
    final int index = _others.indexWhere(
      (StripBox box) =>
          _collapsed.contains(box.id) &&
          center >= box.start &&
          center <= box.start + box.width,
    );
    return index < 0
        ? -1
        : _slots.indexOf((index: index + 1, groupId: _others[index].id));
  }

  (double, Map<String, double>) _arranged(int index) {
    final Map<String, double> starts = <String, double>{};
    double edge = 0;
    double own = 0;
    for (int i = 0; i <= _others.length; i++) {
      if (i == index) {
        own = edge;
        edge += _width + gap;
      }
      if (i < _others.length) {
        starts[_others[i].id] = edge;
        edge += _others[i].width + gap;
      }
    }
    return (own, starts);
  }

  double _bias(int position) {
    final StripSlot slot = _slots[position];
    final bool shared =
        (position > 0 && _slots[position - 1].index == slot.index) ||
        (position + 1 < _slots.length &&
            _slots[position + 1].index == slot.index);
    if (!shared) {
      return 0;
    }
    return (slot.groupId == null ? 1 : -1) * _width / 4;
  }
}
