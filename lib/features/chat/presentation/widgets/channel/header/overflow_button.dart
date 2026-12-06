import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/domain/channel_header_overflow_slot.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_notification_settings_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_pins_overlay_button.dart';
import 'package:fluxer_app/features/threads/presentation/thread_menu_sheet.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelHeaderOverflowButton extends ConsumerStatefulWidget {
  const ChannelHeaderOverflowButton({
    required this.hiddenSlots,
    required this.channel,
    required this.pinsChannelId,
    required this.membersLabel,
    required this.membersEnabled,
    required this.favoriteLabel,
    required this.onThreads,
    required this.onMembers,
    required this.onFavorite,
    super.key,
  });

  final List<ChannelHeaderOverflowSlot> hiddenSlots;
  final Channel? channel;
  final String? pinsChannelId;
  final String membersLabel;
  final bool membersEnabled;
  final String favoriteLabel;
  final ValueChanged<BuildContext> onThreads;
  final VoidCallback onMembers;
  final VoidCallback onFavorite;

  @override
  ConsumerState<ChannelHeaderOverflowButton> createState() =>
      _ChannelHeaderOverflowButtonState();
}

class _ChannelHeaderOverflowButtonState
    extends ConsumerState<ChannelHeaderOverflowButton> {
  bool _menuOpen = false;

  bool _hides(ChannelHeaderOverflowSlot slot) =>
      widget.hiddenSlots.contains(slot);

  Future<void> _openMenu(
    BuildContext anchorContext, {
    required VoidCallback? togglePins,
    required VoidCallback? toggleNotifications,
  }) async {
    if (widget.hiddenSlots.isEmpty) {
      return;
    }
    final RenderBox? box = anchorContext.findRenderObject() as RenderBox?;
    final Rect? rect = box == null || !box.hasSize
        ? null
        : box.localToGlobal(Offset.zero) & box.size;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Map<ChannelHeaderOverflowSlot, VoidCallback?> actions =
        <ChannelHeaderOverflowSlot, VoidCallback?>{
          ChannelHeaderOverflowSlot.threads: () =>
              widget.onThreads(anchorContext),
          ChannelHeaderOverflowSlot.pins: togglePins,
          ChannelHeaderOverflowSlot.notifications: toggleNotifications,
          ChannelHeaderOverflowSlot.members: widget.onMembers,
          ChannelHeaderOverflowSlot.favorites: widget.onFavorite,
        };
    ChannelHeaderOverflowSlot? picked;
    setState(() => _menuOpen = true);
    await FluxerActionMenu.show(
      context,
      position: rect?.bottomRight ?? Offset.zero,
      anchorRect: rect,
      placement: FluxerDesktopPlacement.belowEnd,
      builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
        for (final ChannelHeaderOverflowSlot slot in widget.hiddenSlots)
          FluxerMenuItem(
            label: _label(l10n, slot),
            icon: _icon(slot),
            enabled:
                actions[slot] != null &&
                (slot != ChannelHeaderOverflowSlot.members ||
                    widget.membersEnabled),
            onPressed: () {
              picked = slot;
              close();
            },
          ),
      ],
    );
    if (!mounted) {
      return;
    }
    setState(() => _menuOpen = false);
    final ChannelHeaderOverflowSlot? slot = picked;
    if (slot != null) {
      actions[slot]?.call();
    }
  }

  String _label(FluxerLocalizations l10n, ChannelHeaderOverflowSlot slot) =>
      switch (slot) {
        ChannelHeaderOverflowSlot.threads => l10n.threadBrowserTitle,
        ChannelHeaderOverflowSlot.pins => l10n.channelHeaderPinnedMessages,
        ChannelHeaderOverflowSlot.notifications => l10n.notificationSettings,
        ChannelHeaderOverflowSlot.members => widget.membersLabel,
        ChannelHeaderOverflowSlot.favorites => widget.favoriteLabel,
      };

  PhosphorIconData _icon(ChannelHeaderOverflowSlot slot) => switch (slot) {
    ChannelHeaderOverflowSlot.threads => PhosphorIconsFill.chatsCircle,
    ChannelHeaderOverflowSlot.pins => PhosphorIconsFill.pushPin,
    ChannelHeaderOverflowSlot.notifications => PhosphorIconsFill.bell,
    ChannelHeaderOverflowSlot.members => PhosphorIconsFill.users,
    ChannelHeaderOverflowSlot.favorites => PhosphorIconsFill.star,
  };

  Widget _buildAnchor({
    required VoidCallback? togglePins,
    required VoidCallback? toggleNotifications,
  }) {
    return Builder(
      builder: (BuildContext anchorContext) => ChannelHeaderIconButton(
        icon: PhosphorIconsBold.dotsThree,
        label: FluxerLocalizations.of(anchorContext).a11yMoreOptions,
        isActive: _menuOpen,
        expanded: _menuOpen,
        onPressed: () => unawaited(
          _openMenu(
            anchorContext,
            togglePins: togglePins,
            toggleNotifications: toggleNotifications,
          ),
        ),
      ),
    );
  }

  Widget _withNotifications({required VoidCallback? togglePins}) {
    final Channel? channel = widget.channel;
    if (channel == null || !_hides(ChannelHeaderOverflowSlot.notifications)) {
      return _buildAnchor(togglePins: togglePins, toggleNotifications: null);
    }
    if (channel.isThread) {
      return _buildAnchor(
        togglePins: togglePins,
        toggleNotifications: () =>
            unawaited(showThreadNotificationSheet(context, ref, channel)),
      );
    }
    return ChannelNotificationSettingsButton(
      channel: channel,
      anchorBuilder:
          (
            BuildContext context, {
            required bool isOpen,
            required VoidCallback toggle,
          }) =>
              _buildAnchor(togglePins: togglePins, toggleNotifications: toggle),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? pinsChannelId = widget.pinsChannelId;
    if (pinsChannelId == null || !_hides(ChannelHeaderOverflowSlot.pins)) {
      return _withNotifications(togglePins: null);
    }
    return ChannelPinsOverlayButton(
      channelId: pinsChannelId,
      guildId: widget.channel?.guildId,
      anchorBuilder:
          (
            BuildContext context, {
            required bool isOpen,
            required VoidCallback toggle,
          }) => _withNotifications(togglePins: toggle),
    );
  }
}
