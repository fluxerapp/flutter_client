import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_request_member.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/enter_fade.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pending_command.dart';
import 'package:fluxer_app/features/voice/providers/stage_request_member_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageRequestRow extends ConsumerStatefulWidget {
  const VoiceStageRequestRow({
    required this.guildId,
    required this.channelId,
    required this.row,
    this.touch = false,
    super.key,
  });

  final String guildId;
  final String channelId;
  final StageAudienceRow row;
  final bool touch;

  @override
  ConsumerState<VoiceStageRequestRow> createState() =>
      _VoiceStageRequestRowState();
}

class _VoiceStageRequestRowState extends ConsumerState<VoiceStageRequestRow>
    with VoiceStagePendingCommand<VoiceStageRequestRow> {
  static const Duration _kArmDelay = Duration(milliseconds: 1000);
  static const double _kHeight = 56;
  static const double _kTouchHeight = 64;
  static const double _kInviteSize = 36;
  static const double _kDismissSize = 32;
  static const double _kTouchActionSize = 44;
  static const double _kNameSize = 15;
  static const double _kRoleSize = 13;
  static const double _kDisabledOpacity = 0.5;
  static const double _kDismissIconSize = 18;

  Timer? _armTimer;
  bool _armed = false;

  @override
  void initState() {
    super.initState();
    _armTimer = Timer(_kArmDelay, () {
      if (mounted) {
        setState(() => _armed = true);
      }
    });
  }

  @override
  void dispose() {
    _armTimer?.cancel();
    super.dispose();
  }

  Widget _action({
    required String label,
    required String semanticLabel,
    required double size,
    required Widget icon,
    required bool invite,
    required VoidCallback? onPressed,
  }) {
    return FluxerTooltip(
      message: label,
      excludeFromSemantics: true,
      child: Opacity(
        opacity: onPressed == null ? _kDisabledOpacity : 1,
        child: FluxerTappable(
          enabled: onPressed != null,
          onTap: onPressed,
          semanticLabel: semanticLabel,
          excludeChildSemantics: true,
          focusRingRadius: BorderRadius.circular(size / 2),
          builder: (BuildContext context, Set<WidgetState> states) {
            final bool hovered = states.contains(WidgetState.hovered);
            final Color background = invite
                ? (hovered
                      ? context.colors.statusOnline
                      : context.colors.backgroundTertiary)
                : (hovered
                      ? context.colors.controlButtonHoverBg
                      : Colors.transparent);
            final Color foreground = invite
                ? (hovered
                      ? context.colors.textOnBrandPrimary
                      : context.colors.textPrimary)
                : context.colors.textSecondary;
            return AnimatedContainer(
              duration: context.motion.fast,
              width: size,
              height: size,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: background,
                shape: BoxShape.circle,
              ),
              child: IconTheme(
                data: IconThemeData(color: foreground),
                child: icon,
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageAudienceRow row = widget.row;
    final bool invited = row.role == StageRole.invited;
    final bool locked = pending || !_armed;
    final StageRequestMember? member = ref
        .watch(stageRequestMemberProvider(widget.guildId, row.userId))
        .value;
    final int? roleColor = member?.color;
    final String? roleName = member?.roleName;
    final bool touch = widget.touch;
    final double inviteSize = touch ? _kTouchActionSize : _kInviteSize;
    final double dismissSize = touch ? _kTouchActionSize : _kDismissSize;
    final String name = row.displayName;
    final String inviteLabel = invited
        ? l10n.stageInviteSent
        : l10n.stageInviteToSpeak;
    final String rowLabel = <String>[
      if (invited)
        l10n.stageAudienceInvitedLabel(name)
      else
        l10n.stageAudienceHandLabel(name),
      ?roleName,
    ].join(', ');
    return VoiceStageEnterFade(
      child: FluxerTappable(
        container: true,
        semanticLabel: rowLabel,
        builder: (BuildContext context, Set<WidgetState> states) =>
            AnimatedContainer(
              duration: context.motion.fast,
              constraints: BoxConstraints(
                minHeight: touch ? _kTouchHeight : _kHeight,
              ),
              padding: EdgeInsets.symmetric(horizontal: context.layout.s2),
              decoration: BoxDecoration(
                color: states.contains(WidgetState.hovered)
                    ? context.colors.backgroundModifierHover
                    : Colors.transparent,
                borderRadius: context.layout.radiusLg,
              ),
              child: Row(
                spacing: context.layout.s2,
                children: <Widget>[
                  FluxerAvatar.user(
                    userId: row.userId,
                    imageUrl: resolveGuildMemberAvatarUrl(
                      guildId: widget.guildId,
                      userId: row.userId,
                      memberAvatar: row.memberAvatar,
                      userAvatarHash: row.userAvatar,
                    ),
                    fallbackText: row.displayName,
                    avatarColor: row.avatarColor,
                    showStatus: false,
                  ),
                  Expanded(
                    child: ExcludeSemantics(
                      child: Padding(
                        padding: EdgeInsetsDirectional.only(
                          start: context.layout.s2,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              row.displayName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textStyles.bodyMedium.copyWith(
                                color: roleColor == null
                                    ? context.colors.textPrimary
                                    : Color(roleColor),
                                fontSize: _kNameSize,
                                fontWeight: FontWeight.w500,
                                height: 20 / _kNameSize,
                              ),
                            ),
                            if (roleName != null)
                              Text(
                                roleName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textStyles.bodyMedium.copyWith(
                                  color: context.colors.textTertiary,
                                  fontSize: _kRoleSize,
                                  height: 18 / _kRoleSize,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  _action(
                    label: inviteLabel,
                    semanticLabel: invited
                        ? inviteLabel
                        : l10n.stageA11yInviteToSpeak(name),
                    size: inviteSize,
                    invite: true,
                    icon: const _InviteIcon(),
                    onPressed: locked || invited
                        ? null
                        : () => runCommand(
                            (StageCommands c) => c.bringToStage(
                              widget.guildId,
                              widget.channelId,
                              row.userId,
                            ),
                            success: l10n.stageA11yInviteSentTo(name),
                          ),
                  ),
                  _action(
                    label: l10n.stageDismissRequest,
                    semanticLabel: l10n.stageA11yDismissRequest(name),
                    size: dismissSize,
                    invite: false,
                    icon: const Icon(
                      PhosphorIconsBold.x,
                      size: _kDismissIconSize,
                    ),
                    onPressed: locked
                        ? null
                        : () => runCommand(
                            (StageCommands c) => c.moveToAudience(
                              widget.guildId,
                              widget.channelId,
                              row.userId,
                            ),
                            success: l10n.stageA11yMovedToAudienceName(name),
                          ),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}

class _InviteIcon extends StatelessWidget {
  const _InviteIcon();

  static const double _kIconSize = 18;
  static const double _kArrowSize = 10;
  static const double _kArrowTop = -3;
  static const double _kArrowEnd = -5;

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: _kIconSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Icon(PhosphorIconsFill.microphone, size: _kIconSize),
          PositionedDirectional(
            top: _kArrowTop,
            end: _kArrowEnd,
            child: Icon(PhosphorIconsBold.arrowUpRight, size: _kArrowSize),
          ),
        ],
      ),
    );
  }
}
