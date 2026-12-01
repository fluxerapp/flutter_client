import 'package:fluxer_app/features/members/domain/member_list_layout.dart';
import 'package:fluxer_app/features/members/domain/member_list_viewport_state.dart';

typedef MemberListRowExtents = ({double row, double header});

String memberListGroupRowKey(String groupId) => 'group-$groupId';

String memberListMemberRowKey(String userId) => 'member-$userId';

class MemberListRowLayout {
  const MemberListRowLayout._(this.indexByKey, this._headers);

  factory MemberListRowLayout.of(MemberListViewportListState list) {
    final Map<String, int> indexByKey = <String, int>{};
    final List<int> headers = <int>[];
    for (final MemberListGroupLayout group in buildMemberListLayout(
      list.groups,
    )) {
      indexByKey[memberListGroupRowKey(group.id)] = group.headerRowIndex;
      headers.add(group.headerRowIndex);
    }
    for (final MapEntry<int, MemberListViewportRow> entry
        in list.rows.entries) {
      final String? userId = entry.value.userId;
      if (entry.value.type == MemberListViewportRowType.member &&
          userId != null) {
        indexByKey[memberListMemberRowKey(userId)] = entry.key;
      }
    }
    return MemberListRowLayout._(indexByKey, headers);
  }

  static const MemberListRowLayout empty = MemberListRowLayout._(
    <String, int>{},
    <int>[],
  );

  final Map<String, int> indexByKey;
  final List<int> _headers;

  bool get isEmpty => indexByKey.isEmpty;

  bool isHeader(int index) {
    final int position = _headersBefore(index);
    return position < _headers.length && _headers[position] == index;
  }

  double topOf(int index, MemberListRowExtents extents) =>
      index * extents.row +
      _headersBefore(index) * (extents.header - extents.row);

  int _headersBefore(int index) {
    int low = 0;
    int high = _headers.length;
    while (low < high) {
      final int middle = (low + high) >> 1;
      if (_headers[middle] < index) {
        low = middle + 1;
      } else {
        high = middle;
      }
    }
    return low;
  }
}
