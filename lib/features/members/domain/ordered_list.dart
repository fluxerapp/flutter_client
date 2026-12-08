import 'dart:convert';
import 'dart:math' as math;

import 'package:fluxer_app/features/members/domain/member_list_range_utils.dart';
import 'package:fluxer_dart/gateway.dart';

const int kMemberListOpsProtocol = 1;

const int _kFrameMaxRanges = 10;
const int _kFnvOffsetBasis = 0x811c9dc5;
const int _kFnvPrime = 0x01000193;
const int _kMaxDigest = 0xffffffff;
const int _kMaxCounter = 9007199254740991;
const List<int> _kHiddenCountNudges = <int>[1, -1, 2, -2];

class OrderedEntry {
  const OrderedEntry(this.index, this.item);

  final int index;
  final MemberListItem? item;

  OrderedEntry shifted(int delta) => OrderedEntry(index + delta, item);
}

class OrderedWindow {
  const OrderedWindow({
    required this.version,
    required this.ranges,
    required this.entries,
    required this.groups,
  });

  final int version;
  final List<MemberListRange> ranges;
  final List<OrderedEntry> entries;
  final List<MemberListGroup> groups;
}

sealed class OrderedOp {
  const OrderedOp();
}

final class OrderedSyncOp extends OrderedOp {
  const OrderedSyncOp(this.start, this.end, this.items);

  final int start;
  final int end;
  final List<MemberListItem?> items;
}

final class OrderedInsertOp extends OrderedOp {
  const OrderedInsertOp(this.index, this.item);

  final int index;
  final MemberListItem? item;
}

final class OrderedUpdateOp extends OrderedOp {
  const OrderedUpdateOp(this.index, this.item);

  final int index;
  final MemberListItem? item;
}

final class OrderedDeleteOp extends OrderedOp {
  const OrderedDeleteOp(this.index);

  final int index;
}

final class OrderedInvalidateOp extends OrderedOp {
  const OrderedInvalidateOp(this.start, this.end);

  final int start;
  final int end;
}

typedef OrderedStep = List<OrderedOp>;

enum OrderedFrameFailure { malformed, base, rows, digest }

sealed class OrderedFrameResult {
  const OrderedFrameResult();
}

final class OrderedFrameApplied extends OrderedFrameResult {
  const OrderedFrameApplied({
    required this.diff,
    required this.window,
    required this.steps,
    required this.lastStepForUser,
  });

  final bool diff;
  final OrderedWindow window;
  final List<OrderedStep> steps;
  final int lastStepForUser;
}

final class OrderedFrameRejected extends OrderedFrameResult {
  const OrderedFrameRejected(this.reason);

  final OrderedFrameFailure reason;
}

class _MalformedFrame implements Exception {
  const _MalformedFrame();
}

bool _isIndex(int? value) =>
    value != null &&
    value >= 0 &&
    value <= GatewayConstants.memberListRangeMaxEnd;

MemberListRange _parseRange(List<int>? value) {
  if (value == null || value.length != 2) {
    throw const _MalformedFrame();
  }
  final int start = value[0];
  final int end = value[1];
  if (!_isIndex(start) ||
      !_isIndex(end) ||
      end < start ||
      end - start > GatewayConstants.memberListRangeMaxSpan) {
    throw const _MalformedFrame();
  }
  return <int>[start, end];
}

List<MemberListRange> _parseRanges(List<List<int>>? value) {
  if (value == null || value.length > _kFrameMaxRanges) {
    throw const _MalformedFrame();
  }
  final List<MemberListRange> ranges = <MemberListRange>[];
  for (final List<int> raw in value) {
    final MemberListRange range = _parseRange(raw);
    if (ranges.isNotEmpty && range[0] <= ranges.last[1]) {
      throw const _MalformedFrame();
    }
    ranges.add(range);
  }
  return ranges;
}

int _parseCounter(int? value, int max) {
  if (value == null || value < 0 || value > max) {
    throw const _MalformedFrame();
  }
  return value;
}

int? _parseOptionalCounter(int? value, int max) =>
    value == null ? null : _parseCounter(value, max);

List<MemberListGroup> _parseGroups(List<MemberListGroup> value) {
  final Set<String> seen = <String>{};
  for (final MemberListGroup group in value) {
    if (group.id.isEmpty || !seen.add(group.id) || group.count < 0) {
      throw const _MalformedFrame();
    }
  }
  return value;
}

MemberListItem? _parseItem(MemberListItem? item) {
  if (item == null) {
    throw const _MalformedFrame();
  }
  final MemberListGroup? group = item.group;
  final MemberListMember? member = item.member;
  if (group != null && member != null) {
    throw const _MalformedFrame();
  }
  if (group != null) {
    if (group.id.isEmpty || group.count < 1) {
      throw const _MalformedFrame();
    }
    return item;
  }
  if (member != null) {
    if (member.member.user.id.isEmpty) {
      throw const _MalformedFrame();
    }
    return item;
  }
  return null;
}

int _parseIndex(int? value) {
  if (!_isIndex(value)) {
    throw const _MalformedFrame();
  }
  return value!;
}

List<OrderedOp> _parseOps(List<MemberListOp> value) {
  return <OrderedOp>[
    for (final MemberListOp raw in value)
      switch (raw.op) {
        'SYNC' => _parseSyncOp(raw),
        'INSERT' => OrderedInsertOp(
          _parseIndex(raw.index),
          _parseItem(raw.item),
        ),
        'UPDATE' => OrderedUpdateOp(
          _parseIndex(raw.index),
          _parseItem(raw.item),
        ),
        'DELETE' => OrderedDeleteOp(_parseIndex(raw.index)),
        'INVALIDATE' => _parseInvalidateOp(raw),
        _ => throw const _MalformedFrame(),
      },
  ];
}

OrderedSyncOp _parseSyncOp(MemberListOp raw) {
  final MemberListRange range = _parseRange(raw.range);
  final List<MemberListItem>? items = raw.items;
  if (items == null || items.length > range[1] - range[0] + 1) {
    throw const _MalformedFrame();
  }
  return OrderedSyncOp(range[0], range[1], items.map(_parseItem).toList());
}

OrderedInvalidateOp _parseInvalidateOp(MemberListOp raw) {
  final MemberListRange range = _parseRange(raw.range);
  return OrderedInvalidateOp(range[0], range[1]);
}

List<OrderedStep> _splitSteps(
  List<OrderedOp> ops,
  List<int>? value,
  bool diff,
) {
  if (!diff || value == null) {
    return ops.isEmpty ? <OrderedStep>[] : <OrderedStep>[ops];
  }
  final List<OrderedStep> steps = <OrderedStep>[];
  int cursor = 0;
  for (final int count in value) {
    if (count < 1 || cursor + count > ops.length) {
      throw const _MalformedFrame();
    }
    steps.add(ops.sublist(cursor, cursor + count));
    cursor += count;
  }
  if (cursor != ops.length) {
    throw const _MalformedFrame();
  }
  return steps;
}

int _lowerBound(List<OrderedEntry> entries, int index) {
  int low = 0;
  int high = entries.length;
  while (low < high) {
    final int middle = (low + high) >> 1;
    if (entries[middle].index < index) {
      low = middle + 1;
    } else {
      high = middle;
    }
  }
  return low;
}

void _shiftFrom(List<OrderedEntry> entries, int position, int delta) {
  for (int cursor = position; cursor < entries.length; cursor += 1) {
    entries[cursor] = entries[cursor].shifted(delta);
  }
}

void _applyOp(List<OrderedEntry> entries, OrderedOp op) {
  switch (op) {
    case OrderedSyncOp(:final int start, :final int end, :final items):
      entries.replaceRange(
        _lowerBound(entries, start),
        _lowerBound(entries, end + 1),
        <OrderedEntry>[
          for (int offset = 0; offset < items.length; offset += 1)
            OrderedEntry(start + offset, items[offset]),
        ],
      );
    case OrderedInvalidateOp(:final int start, :final int end):
      entries.removeRange(
        _lowerBound(entries, start),
        _lowerBound(entries, end + 1),
      );
    case OrderedInsertOp(:final int index, :final MemberListItem? item):
      final int position = _lowerBound(entries, index);
      _shiftFrom(entries, position, 1);
      entries.insert(position, OrderedEntry(index, item));
    case OrderedDeleteOp(:final int index):
      final int position = _lowerBound(entries, index);
      if (position < entries.length && entries[position].index == index) {
        entries.removeAt(position);
      }
      _shiftFrom(entries, position, -1);
    case OrderedUpdateOp(:final int index, :final MemberListItem? item):
      final int position = _lowerBound(entries, index);
      if (position < entries.length && entries[position].index == index) {
        entries[position] = OrderedEntry(index, item);
      } else {
        entries.insert(position, OrderedEntry(index, item));
      }
  }
}

bool _isInRanges(int index, List<MemberListRange> ranges) {
  for (final MemberListRange range in ranges) {
    if (index < range[0]) {
      return false;
    }
    if (index <= range[1]) {
      return true;
    }
  }
  return false;
}

void _pruneEntries(
  List<OrderedEntry> entries,
  List<MemberListRange> ranges, [
  int? rowCount,
]) {
  entries.retainWhere(
    (OrderedEntry entry) =>
        (rowCount == null || entry.index < rowCount) &&
        _isInRanges(entry.index, ranges),
  );
}

void applyOrderedStep(
  List<OrderedEntry> entries,
  OrderedStep step,
  List<MemberListRange> ranges,
) {
  for (final OrderedOp op in step) {
    _applyOp(entries, op);
  }
  _pruneEntries(entries, ranges);
}

int _rowCount(List<MemberListGroup> groups) {
  int rows = 0;
  for (final MemberListGroup group in groups) {
    if (group.count > 0) {
      rows += group.count + 1;
    }
  }
  return rows;
}

String? _entryUserId(MemberListItem? item) {
  if (item == null || item.group != null) {
    return null;
  }
  final String? userId = item.member?.member.user.id;
  return userId == null || userId.isEmpty ? null : userId;
}

int _hashKey(int hash, String key) {
  int next = hash;
  for (final int byte in utf8.encode(key)) {
    next = ((next ^ byte) * _kFnvPrime) & _kMaxDigest;
  }
  return next;
}

int _computeDigest(
  List<MemberListRange> ranges,
  List<OrderedEntry> entries,
  int rowCount,
) {
  int hash = _kFnvOffsetBasis;
  for (final OrderedEntry entry in entries) {
    final MemberListItem? item = entry.item;
    if (entry.index >= rowCount ||
        !_isInRanges(entry.index, ranges) ||
        item == null) {
      continue;
    }
    final MemberListGroup? group = item.group;
    hash = _hashKey(
      hash,
      group != null
          ? 'g${group.id}:${group.count},'
          : 'm${item.member?.member.user.id ?? ''},',
    );
  }
  return hash;
}

Map<int, MemberListGroup> _headerIndexes(List<MemberListGroup> groups) {
  final Map<int, MemberListGroup> headers = <int, MemberListGroup>{};
  int cursor = 0;
  for (final MemberListGroup group in groups) {
    if (group.count > 0) {
      headers[cursor] = group;
      cursor += group.count + 1;
    }
  }
  return headers;
}

bool _isWindowConsistent(
  List<MemberListRange> ranges,
  List<OrderedEntry> entries,
  List<MemberListGroup> groups,
) {
  final int rowCount = _rowCount(groups);
  final Map<int, MemberListGroup> headers = _headerIndexes(groups);
  int expected = 0;
  for (final MemberListRange range in ranges) {
    expected += math.max(0, math.min(range[1], rowCount - 1) - range[0] + 1);
  }
  int counted = 0;
  final Set<String> userIds = <String>{};
  for (final OrderedEntry entry in entries) {
    if (entry.index >= rowCount || !_isInRanges(entry.index, ranges)) {
      continue;
    }
    counted += 1;
    final MemberListGroup? header = headers[entry.index];
    if (header != null) {
      final MemberListGroup? group = entry.item?.group;
      if (group == null ||
          group.id != header.id ||
          group.count != header.count) {
        return false;
      }
      continue;
    }
    if (entry.item == null) {
      continue;
    }
    final String? userId = _entryUserId(entry.item);
    if (userId == null || !userIds.add(userId)) {
      return false;
    }
  }
  return counted == expected;
}

bool _opTouchesUser(List<OrderedEntry> entries, OrderedOp op, String userId) {
  switch (op) {
    case OrderedInsertOp(:final MemberListItem? item):
    case OrderedUpdateOp(:final MemberListItem? item):
      return _entryUserId(item) == userId;
    case OrderedSyncOp(:final items):
      return items.any((MemberListItem? item) => _entryUserId(item) == userId);
    case OrderedDeleteOp(:final int index):
      final int position = _lowerBound(entries, index);
      return position < entries.length &&
          entries[position].index == index &&
          _entryUserId(entries[position].item) == userId;
    case OrderedInvalidateOp():
      return false;
  }
}

OrderedFrameResult applyOrderedFrame(
  OrderedWindow? previous,
  GuildMemberListUpdateEvent frame, {
  String? userId,
}) {
  final List<MemberListRange> ranges;
  final int version;
  final int? base;
  final int? digest;
  final List<MemberListGroup> groups;
  final List<OrderedStep> steps;
  try {
    ranges = _parseRanges(frame.ranges);
    version = _parseCounter(frame.version, _kMaxCounter);
    base = _parseOptionalCounter(frame.base, _kMaxCounter);
    digest = _parseOptionalCounter(frame.digest, _kMaxDigest);
    groups = _parseGroups(frame.groups);
    steps = _splitSteps(_parseOps(frame.ops), frame.steps, base != null);
  } on _MalformedFrame {
    return const OrderedFrameRejected(OrderedFrameFailure.malformed);
  }
  final List<OrderedEntry> entries = <OrderedEntry>[];
  if (base != null) {
    if (previous == null || previous.version != base) {
      return const OrderedFrameRejected(OrderedFrameFailure.base);
    }
    entries.addAll(previous.entries);
  }
  int lastStepForUser = -1;
  for (int stepIndex = 0; stepIndex < steps.length; stepIndex += 1) {
    for (final OrderedOp op in steps[stepIndex]) {
      if (userId != null && _opTouchesUser(entries, op, userId)) {
        lastStepForUser = stepIndex;
      }
      _applyOp(entries, op);
    }
    _pruneEntries(entries, ranges);
  }
  final int rowCount = _rowCount(groups);
  _pruneEntries(entries, ranges, rowCount);
  if (!_isWindowConsistent(ranges, entries, groups)) {
    return const OrderedFrameRejected(OrderedFrameFailure.rows);
  }
  if (digest != null &&
      entries.every((OrderedEntry entry) => entry.item != null) &&
      _computeDigest(ranges, entries, rowCount) != digest) {
    return const OrderedFrameRejected(OrderedFrameFailure.digest);
  }
  return OrderedFrameApplied(
    diff: base != null,
    window: OrderedWindow(
      version: version,
      ranges: ranges,
      entries: entries,
      groups: groups,
    ),
    steps: steps,
    lastStepForUser: lastStepForUser,
  );
}

int? _knownRowCount(List<OrderedEntry> entries, List<MemberListRange> ranges) {
  if (entries.isEmpty) {
    return null;
  }
  final int last = entries.last.index;
  for (final MemberListRange range in ranges) {
    if (range[0] <= last && last <= range[1]) {
      return last < range[1] ? last + 1 : null;
    }
  }
  return null;
}

List<String>? _mergeGroupOrder(List<List<String>> sequences) {
  final List<String> order = <String>[];
  for (final List<String> sequence in sequences) {
    int after = -1;
    for (final String id in sequence) {
      final int position = order.indexOf(id);
      if (position == -1) {
        order.insert(after + 1, id);
        after += 1;
      } else if (position < after) {
        return null;
      } else {
        after = position;
      }
    }
  }
  return order;
}

int? _hiddenHeadersFit(
  List<String> hidden,
  Map<String, int> counts,
  int start,
  List<MemberListRange> ranges,
) {
  int position = start;
  for (final String id in hidden) {
    if (_isInRanges(position, ranges)) {
      return null;
    }
    position += (counts[id] ?? 0) + 1;
  }
  return position;
}

bool _fitHiddenCounts(
  List<String> hidden,
  Map<String, int> counts,
  int start,
  int? end,
  List<MemberListRange> ranges,
) {
  bool fits() {
    final int? fitted = _hiddenHeadersFit(hidden, counts, start, ranges);
    return fitted != null && (end == null || fitted == end);
  }

  if (fits()) {
    return true;
  }
  int natural = start;
  for (final String id in hidden) {
    natural += (counts[id] ?? 0) + 1;
  }
  final List<int> deltas = end == null
      ? _kHiddenCountNudges
      : <int>[end - natural];
  for (final int delta in deltas) {
    for (int index = hidden.length - 1; index >= 0 && delta != 0; index -= 1) {
      final String id = hidden[index];
      final int original = counts[id] ?? 0;
      if (original + delta < 1) {
        continue;
      }
      counts[id] = original + delta;
      if (fits()) {
        return true;
      }
      counts[id] = original;
    }
  }
  return false;
}

bool _fitHiddenGroups(
  List<String> hidden,
  Map<String, int> counts,
  Map<String, int> finalCounts,
  int start,
  int? end,
  List<MemberListRange> ranges,
) {
  final Map<String, int> original = <String, int>{
    for (final String id in hidden) id: counts[id] ?? 0,
  };
  final List<String> moved = <String>[
    for (final String id in hidden)
      if ((finalCounts[id] ?? 0) > 0 && finalCounts[id] != original[id]) id,
  ];
  final List<List<String>> variants = <List<String>>[
    <String>[],
    if (moved.isNotEmpty) moved,
    if (moved.length > 1)
      for (int index = moved.length - 1; index >= 0; index -= 1)
        <String>[moved[index]],
  ];
  for (final List<String> variant in variants) {
    for (final String id in hidden) {
      counts[id] = variant.contains(id) ? finalCounts[id]! : original[id]!;
    }
    if (_fitHiddenCounts(hidden, counts, start, end, ranges)) {
      return true;
    }
  }
  return false;
}

List<MemberListGroup>? deriveStepGroups(
  List<MemberListGroup> previous,
  List<MemberListGroup> finalGroups,
  List<OrderedEntry> entries,
  List<MemberListRange> ranges,
) {
  final Map<String, ({int index, int count})> visible =
      <String, ({int index, int count})>{};
  for (final OrderedEntry entry in entries) {
    final MemberListGroup? group = entry.item?.group;
    if (group == null) {
      continue;
    }
    if (visible.containsKey(group.id)) {
      return null;
    }
    visible[group.id] = (index: entry.index, count: group.count);
  }
  final List<String>? order = _mergeGroupOrder(<List<String>>[
    <String>[for (final MemberListGroup group in finalGroups) group.id],
    <String>[for (final MemberListGroup group in previous) group.id],
    visible.keys.toList(),
  ]);
  if (order == null) {
    return null;
  }
  final Map<String, int> counts = <String, int>{
    for (final MemberListGroup group in previous) group.id: group.count,
  };
  final Map<String, int> finalCounts = <String, int>{
    for (final MemberListGroup group in finalGroups) group.id: group.count,
  };
  for (final MapEntry<String, ({int index, int count})> header
      in visible.entries) {
    counts[header.key] = header.value.count;
  }
  int position = 0;
  List<String> hidden = <String>[];
  for (final String id in order) {
    final ({int index, int count})? header = visible[id];
    if (header == null) {
      if ((counts[id] ?? 0) > 0) {
        hidden.add(id);
      }
      continue;
    }
    if (!_fitHiddenGroups(
      hidden,
      counts,
      finalCounts,
      position,
      header.index,
      ranges,
    )) {
      return null;
    }
    hidden = <String>[];
    position = header.index + header.count + 1;
  }
  if (!_fitHiddenGroups(
    hidden,
    counts,
    finalCounts,
    position,
    _knownRowCount(entries, ranges),
    ranges,
  )) {
    return null;
  }
  final List<MemberListGroup> groups = <MemberListGroup>[
    for (final String id in order)
      if ((counts[id] ?? 0) > 0) MemberListGroup(id: id, count: counts[id]!),
  ];
  return _isWindowConsistent(ranges, entries, groups) ? groups : null;
}

List<MemberListOp> buildOrderedSyncOps(
  List<MemberListRange> ranges,
  List<OrderedEntry> entries,
  List<MemberListGroup> groups,
) {
  final int lastRow = _rowCount(groups) - 1;
  final List<MemberListOp> ops = <MemberListOp>[];
  int cursor = 0;
  for (final MemberListRange range in ranges) {
    final List<MemberListItem> items = <MemberListItem>[];
    for (
      int index = range[0];
      index <= math.min(range[1], lastRow);
      index += 1
    ) {
      while (cursor < entries.length && entries[cursor].index < index) {
        cursor += 1;
      }
      final bool known =
          cursor < entries.length && entries[cursor].index == index;
      items.add(
        (known ? entries[cursor].item : null) ?? const MemberListItem(),
      );
    }
    ops.add(MemberListOp(op: 'SYNC', range: range, items: items));
  }
  return ops;
}
