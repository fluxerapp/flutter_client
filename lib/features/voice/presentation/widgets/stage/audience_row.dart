import 'dart:async';

import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/meta_item.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageAudienceRow extends StatefulWidget {
  const VoiceStageAudienceRow({
    required this.guildId,
    required this.channelId,
    required this.entry,
    required this.permissions,
    required this.live,
    required this.isSelf,
    required this.commands,
    this.padding,
    super.key,
  });

  final String guildId;
  final String channelId;
  final StageAudienceEntry entry;
  final StagePermissions permissions;
  final bool live;
  final bool isSelf;
  final StageCommands commands;
  final EdgeInsetsGeometry? padding;

  static const double avatarSize = 32;

  @override
  State<VoiceStageAudienceRow> createState() => _VoiceStageAudienceRowState();
}

class _VoiceStageAudienceRowState extends State<VoiceStageAudienceRow> {
  static const double _kNameFontSize = 15;

  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageAudienceEntry entry = widget.entry;
    final String guildId = widget.guildId;
    final String channelId = widget.channelId;
    final bool isSelf = widget.isSelf;
    final StageRole role = resolveStageRole(entry.voiceState);
    final bool canChangeRole = widget.permissions.canManageSpeakers && !isSelf;
    final bool canRemove = !isSelf && widget.permissions.canMoveMembers;
    final bool live = widget.live;
    final StageCommands commands = widget.commands;
    final String name = entry.displayName;
    final TextStyle statusStyle = context.textStyles.timestamp.copyWith(
      color: context.colors.textTertiary,
      height: 16 / 12,
    );
    final Widget? status = switch (role) {
      StageRole.requesting => VoiceStageMetaItem(
        icon: PhosphorIconsFill.handPalm,
        label: l10n.stageHandRaised,
        style: statusStyle,
      ),
      StageRole.invited => VoiceStageMetaItem(
        icon: PhosphorIconsFill.envelopeSimple,
        label: l10n.stageInvitedStatus,
        style: statusStyle,
      ),
      _ => null,
    };
    final List<Widget> actions = <Widget>[
      if (canChangeRole && live && role != StageRole.invited)
        FluxerButton.primary(
          label: l10n.stageInviteToSpeak,
          size: FluxerButtonSize.compact,
          fitContent: true,
          onPressed: () => unawaited(
            commands.inviteToSpeak(guildId, channelId, entry.userId),
          ),
        ),
      if (canChangeRole && role == StageRole.invited)
        _iconAction(
          tooltip: l10n.stageCancelInvite,
          icon: PhosphorIconsBold.x,
          onPressed: () => unawaited(
            commands.moveToAudience(guildId, channelId, entry.userId),
          ),
        ),
      if (canChangeRole && role == StageRole.requesting)
        _iconAction(
          tooltip: l10n.stageDismissRequest,
          icon: PhosphorIconsBold.x,
          onPressed: () => unawaited(
            commands.moveToAudience(guildId, channelId, entry.userId),
          ),
        ),
      if (canRemove)
        _iconAction(
          tooltip: l10n.stageRemoveFromStage,
          icon: PhosphorIconsFill.userMinus,
          danger: true,
          onPressed: () =>
              unawaited(commands.removeFromStage(guildId, entry.userId)),
        ),
    ];
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Semantics(
        container: true,
        label: name,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: _hovered
                ? context.colors.backgroundModifierHover
                : Colors.transparent,
            borderRadius: context.layout.radiusMd,
          ),
          child: Padding(
            padding:
                widget.padding ??
                EdgeInsets.symmetric(
                  vertical: context.layout.s1,
                  horizontal: context.layout.s2,
                ),
            child: Row(
              spacing: context.layout.s3,
              children: <Widget>[
                FluxerAvatar.user(
                  userId: entry.userId,
                  imageUrl: FluxerMediaUrl.userAvatar(
                    userId: entry.userId,
                    hash: entry.member?.user.avatar,
                  ),
                  fallbackText: name,
                  avatarColor: entry.member?.user.avatarColor,
                  size: VoiceStageAudienceRow.avatarSize,
                  showStatus: false,
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.bodyMedium.copyWith(
                          color: context.colors.textPrimary,
                          fontSize: _kNameFontSize,
                          height: 20 / _kNameFontSize,
                        ),
                      ),
                      ?status,
                    ],
                  ),
                ),
                if (actions.isNotEmpty)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: context.layout.s1_5,
                    children: actions,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _iconAction({
    required String tooltip,
    required IconData icon,
    required VoidCallback onPressed,
    bool danger = false,
  }) {
    final Widget button = danger
        ? FluxerButton.dangerPrimary(
            icon: icon,
            isSquare: true,
            size: FluxerButtonSize.compact,
            semanticLabel: tooltip,
            onPressed: onPressed,
          )
        : FluxerButton.secondary(
            icon: icon,
            isSquare: true,
            size: FluxerButtonSize.compact,
            semanticLabel: tooltip,
            onPressed: onPressed,
          );
    return FluxerTooltip(message: tooltip, child: button);
  }
}

class VoiceStageAudiencePlaceholderRow extends StatelessWidget {
  const VoiceStageAudiencePlaceholderRow({this.padding, super.key});

  final EdgeInsetsGeometry? padding;

  static const double _kNameWidth = 128;
  static const double _kNameHeight = 12;

  @override
  Widget build(BuildContext context) {
    final Color fill = context.colors.backgroundModifierAccent;
    return Padding(
      padding:
          padding ??
          EdgeInsets.symmetric(
            vertical: context.layout.s1,
            horizontal: context.layout.s2,
          ),
      child: Row(
        spacing: context.layout.s3,
        children: <Widget>[
          DecoratedBox(
            decoration: BoxDecoration(color: fill, shape: BoxShape.circle),
            child: const SizedBox.square(
              dimension: VoiceStageAudienceRow.avatarSize,
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              color: fill,
              borderRadius: context.layout.radiusSm,
            ),
            child: const SizedBox(width: _kNameWidth, height: _kNameHeight),
          ),
        ],
      ),
    );
  }
}
