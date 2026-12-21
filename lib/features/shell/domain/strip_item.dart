import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/tab_group.dart';

sealed class StripItem {
  const StripItem();

  String get id;

  String? get groupId;
}

class GroupStripItem extends StripItem {
  const GroupStripItem(this.group);

  final TabGroup group;

  @override
  String get id => group.id;

  @override
  String get groupId => group.id;
}

class TabStripItem extends StripItem {
  const TabStripItem(this.tab);

  final LocationTab tab;

  @override
  String get id => tab.id;

  @override
  String? get groupId => tab.groupId;
}

typedef StripSlot = ({int index, String? groupId});

typedef StripSlots = ({List<StripSlot> slots, int current});
