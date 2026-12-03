import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/sheets/channel_notification_settings_sheet.dart';
import 'package:fluxer_app/features/channels/utils/channel_invite_capability.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/domain/stage_window_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/end_confirm.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/topic.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/invite.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

Future<void> showVoiceStageOptionsMenu(
  BuildContext context,
  WidgetRef ref, {
  required Channel channel,
  required Offset position,
  required ChannelInviteCapability inviteCapability,
  StageWindowActions? windowActions,
}) {
  return FluxerActionMenu.showReactive(
    context,
    position: position,
    placement: FluxerDesktopPlacement.belowEnd,
    sheetTitle: channel.name,
    builder: (BuildContext menuContext, WidgetRef menuRef, VoidCallback close) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
      final bool live = menuRef.watch(stageLiveProvider(channel.id));
      final StagePermissions permissions = menuRef.watch(
        stagePermissionsProvider(channel.id),
      );
      void run(Future<void> Function() action) {
        close();
        if (context.mounted) {
          unawaited(action());
        }
      }

      final StageWindowActions? window = windowActions;
      return fluxerMenuGroups(<List<Widget>>[
        <Widget>[
          if (permissions.canModerate && !live)
            FluxerMenuItem(
              label: l10n.stageStart,
              icon: PhosphorIconsFill.broadcast,
              onPressed: () => run(
                () => showVoiceStageTopic(
                  context,
                  ref,
                  channel: channel,
                  mode: StageTopicMode.start,
                ),
              ),
            ),
          if (permissions.canModerate && live) ...<Widget>[
            FluxerMenuItem(
              label: l10n.stageEditTopic,
              icon: PhosphorIconsFill.pencilSimple,
              onPressed: () => run(
                () => showVoiceStageTopic(
                  context,
                  ref,
                  channel: channel,
                  mode: StageTopicMode.edit,
                ),
              ),
            ),
            FluxerMenuItem(
              label: l10n.stageEnd,
              icon: PhosphorIconsBold.stopCircle,
              isDanger: true,
              onPressed: () => run(
                () => confirmVoiceStageEnd(context, ref, channelId: channel.id),
              ),
            ),
          ],
        ],
        <Widget>[
          if (inviteCapability.canInvite)
            FluxerMenuItem(
              label: l10n.channelDetailsInvitePeople,
              icon: PhosphorIconsFill.userPlus,
              onPressed: () => run(
                () => openVoiceStageInvite(
                  context,
                  ref,
                  channel: channel,
                  capability: inviteCapability,
                ),
              ),
            ),
          FluxerMenuItem(
            label: l10n.notificationSettings,
            icon: PhosphorIconsFill.bell,
            onPressed: () => run(
              () => showChannelNotificationSettingsSheet(
                context,
                channel: channel,
              ),
            ),
          ),
        ],
        <Widget>[
          if (window != null)
            FluxerMenuItem(
              label: window.fullScreen
                  ? l10n.stageExitFullScreen
                  : l10n.stageFullScreen,
              icon: window.fullScreen
                  ? PhosphorIconsBold.cornersIn
                  : PhosphorIconsBold.cornersOut,
              onPressed: () {
                close();
                window.toggleFullScreen();
              },
            ),
        ],
      ]);
    },
  );
}
