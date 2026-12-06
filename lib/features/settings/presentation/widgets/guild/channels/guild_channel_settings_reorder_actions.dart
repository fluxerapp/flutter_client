import 'package:flutter/semantics.dart';
import 'package:fluxer_app/features/channels/domain/channel_reorder_drop.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/channels/guild_channel_settings_entries.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

typedef GuildChannelSettingsMoveCallback =
    void Function(
      ChannelReorderDragItem item,
      ChannelReorderDropResult dropResult,
    );

ChannelReorderDragItem guildChannelSettingsDragItem(
  GuildChannelSettingsEntry entry,
) {
  return switch (entry.kind) {
    GuildChannelSettingsEntryKind.category => ChannelReorderDragItem(
      id: entry.id,
      kind: ChannelReorderDragKind.category,
      channelType: entry.channelType,
    ),
    GuildChannelSettingsEntryKind.channel => ChannelReorderDragItem.fromChannel(
      entry.channel!,
    ),
  };
}

Map<CustomSemanticsAction, VoidCallback>
buildGuildChannelSettingsReorderActions({
  required FluxerLocalizations l10n,
  required GuildChannelSettingsEntry entry,
  required List<GuildChannelSettingsEntry> entries,
  required GuildChannelSettingsMoveCallback onMove,
  VoidCallback? onMoveToCategory,
}) {
  final bool isCategory = entry.kind == GuildChannelSettingsEntryKind.category;
  final List<GuildChannelSettingsEntry> siblings = entries
      .where(
        (GuildChannelSettingsEntry candidate) =>
            candidate.kind == entry.kind &&
            (isCategory || candidate.parentId == entry.parentId),
      )
      .toList();
  final int index = siblings.indexWhere(
    (GuildChannelSettingsEntry candidate) => candidate.id == entry.id,
  );
  final ChannelReorderDragItem item = guildChannelSettingsDragItem(entry);
  final Map<CustomSemanticsAction, VoidCallback> actions =
      <CustomSemanticsAction, VoidCallback>{};

  VoidCallback? moveRelativeTo(
    GuildChannelSettingsEntry target,
    ChannelReorderDropPosition position,
  ) {
    final ChannelReorderTarget reorderTarget = ChannelReorderTarget(
      id: target.id,
      channelType: target.channelType,
      parentId: target.parentId,
    );
    if (!canChannelDropOnTarget(item: item, target: reorderTarget)) {
      return null;
    }
    return () => onMove(
      item,
      ChannelReorderDropResult(
        targetId: target.id,
        position: position,
        targetParentId: target.parentId,
        targetParentIdSpecified: true,
      ),
    );
  }

  if (index > 0) {
    final VoidCallback? moveUp = moveRelativeTo(
      siblings[index - 1],
      ChannelReorderDropPosition.before,
    );
    if (moveUp != null) {
      actions[CustomSemanticsAction(label: l10n.settingsA11yMoveUp)] = moveUp;
    }
  }
  if (index != -1 && index < siblings.length - 1) {
    final VoidCallback? moveDown = moveRelativeTo(
      siblings[index + 1],
      ChannelReorderDropPosition.after,
    );
    if (moveDown != null) {
      actions[CustomSemanticsAction(label: l10n.settingsA11yMoveDown)] =
          moveDown;
    }
  }
  if (!isCategory && onMoveToCategory != null) {
    actions[CustomSemanticsAction(label: l10n.channelMenuMoveToCategory)] =
        onMoveToCategory;
  }
  return actions;
}
