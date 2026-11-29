import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/utils/participant/move.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

Widget voiceMoveToSubmenuItem(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required BuildContext hostContext,
  required VoidCallback close,
  required String guildId,
  required String userId,
  required List<Channel> channels,
  String? connectionId,
}) {
  final bool isSelf = userId == readAccountUserId(ref);
  return FluxerMenuSubmenuItem(
    label: isSelf ? l10n.voiceMenuSwitchTo : l10n.voiceMenuMoveTo,
    submenuBuilder: (BuildContext _) => <Widget>[
      for (final Channel channel in channels)
        FluxerMenuItem(
          label: channel.name,
          icon: PhosphorIconsFill.speakerHigh,
          onPressed: () {
            close();
            if (hostContext.mounted) {
              unawaited(
                moveVoiceParticipantToChannel(
                  hostContext,
                  ref,
                  guildId: guildId,
                  userId: userId,
                  channel: channel,
                  connectionId: connectionId,
                ),
              );
            }
          },
        ),
    ],
  );
}
