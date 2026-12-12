import 'package:flutter/foundation.dart' show mapEquals;
import 'package:flutter/semantics.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/organized_guild_list_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class GuildRailItemSemantics extends InheritedWidget {
  const GuildRailItemSemantics({
    required super.child,
    this.openMenu,
    this.actions = const <CustomSemanticsAction, VoidCallback>{},
    super.key,
  });

  final VoidCallback? openMenu;
  final Map<CustomSemanticsAction, VoidCallback> actions;

  static GuildRailItemSemantics? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<GuildRailItemSemantics>();

  @override
  bool updateShouldNotify(GuildRailItemSemantics oldWidget) =>
      openMenu != oldWidget.openMenu || !mapEquals(actions, oldWidget.actions);
}

@immutable
class GuildRailSibling {
  const GuildRailSibling({required this.id, required this.isFolder});

  final String id;
  final bool isFolder;

  @override
  bool operator ==(Object other) =>
      other is GuildRailSibling && other.id == id && other.isFolder == isFolder;

  @override
  int get hashCode => Object.hash(id, isFolder);
}

@immutable
class GuildRailMoveTargets {
  const GuildRailMoveTargets({this.previous, this.next, this.folderCount = 0});

  final GuildRailSibling? previous;
  final GuildRailSibling? next;
  final int folderCount;

  @override
  bool operator ==(Object other) =>
      other is GuildRailMoveTargets &&
      other.previous == previous &&
      other.next == next &&
      other.folderCount == folderCount;

  @override
  int get hashCode => Object.hash(previous, next, folderCount);
}

String guildRailItemId(GuildNavbarItem item) => switch (item) {
  GuildNavbarGuild(:final guild) => guild.id,
  GuildNavbarFolder(:final id) => id.toString(),
};

String guildRailFolderName(GuildNavbarFolder folder) {
  final String? name = folder.name;
  if (name != null && name.trim().isNotEmpty) {
    return name;
  }
  return folder.guilds.take(3).map((Guild guild) => guild.name).join(', ');
}

GuildRailMoveTargets guildRailMoveTargets(
  List<GuildNavbarItem> items, {
  required String itemId,
  String? parentFolderId,
}) {
  final int folderCount = items.whereType<GuildNavbarFolder>().length;
  if (parentFolderId != null) {
    for (final GuildNavbarItem item in items) {
      if (item is! GuildNavbarFolder || item.id.toString() != parentFolderId) {
        continue;
      }
      final int index = item.guilds.indexWhere((Guild g) => g.id == itemId);
      if (index < 0) {
        break;
      }
      return GuildRailMoveTargets(
        previous: index > 0
            ? GuildRailSibling(id: item.guilds[index - 1].id, isFolder: false)
            : null,
        next: index < item.guilds.length - 1
            ? GuildRailSibling(id: item.guilds[index + 1].id, isFolder: false)
            : null,
        folderCount: folderCount,
      );
    }
    return GuildRailMoveTargets(folderCount: folderCount);
  }
  final int index = items.indexWhere(
    (GuildNavbarItem item) => guildRailItemId(item) == itemId,
  );
  if (index < 0) {
    return GuildRailMoveTargets(folderCount: folderCount);
  }
  GuildRailSibling sibling(GuildNavbarItem item) => GuildRailSibling(
    id: guildRailItemId(item),
    isFolder: item is GuildNavbarFolder,
  );
  return GuildRailMoveTargets(
    previous: index > 0 ? sibling(items[index - 1]) : null,
    next: index < items.length - 1 ? sibling(items[index + 1]) : null,
    folderCount: folderCount,
  );
}
