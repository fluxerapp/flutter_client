import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/bar_row.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/invite_prompt.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/moderator_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/role_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/role_status.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/summary.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageBar extends ConsumerStatefulWidget {
  const VoiceStageBar({required this.channel, super.key});

  final Channel channel;

  @override
  ConsumerState<VoiceStageBar> createState() => _VoiceStageBarState();
}

class _VoiceStageBarState extends ConsumerState<VoiceStageBar> {
  static const double _kRoleRowBreakpoint = 460;

  late final StageBarsShown _barsShown;
  late String _shownChannelId;

  @override
  void initState() {
    super.initState();
    _barsShown = ref.read(stageBarsShownProvider.notifier);
    _shownChannelId = widget.channel.id;
    final String channelId = _shownChannelId;
    scheduleMicrotask(() => _barsShown.show(channelId));
  }

  @override
  void didUpdateWidget(covariant VoiceStageBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.channel.id != widget.channel.id) {
      final String previous = _shownChannelId;
      final String next = widget.channel.id;
      _shownChannelId = next;
      scheduleMicrotask(() {
        _barsShown
          ..hide(previous)
          ..show(next);
      });
    }
  }

  @override
  void dispose() {
    final StageBarsShown barsShown = _barsShown;
    final String channelId = _shownChannelId;
    scheduleMicrotask(() => barsShown.hide(channelId));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Channel channel = widget.channel;
    final StageRole role = ref.watch(
      stageSelfRoleProvider(channel.guildId, channel.id),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundSecondary,
        border: Border(
          bottom: BorderSide(color: context.colors.backgroundModifierAccent),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: context.layout.s2,
          horizontal: context.layout.s3,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: context.layout.s2,
          children: <Widget>[
            if (role == StageRole.invited)
              VoiceStageInvitePrompt(
                guildId: channel.guildId,
                channelId: channel.id,
              ),
            VoiceStageBarRow(
              leading: VoiceStageSummary(channelId: channel.id),
              trailing: VoiceStageModeratorActions(channel: channel),
            ),
            VoiceStageBarRow(
              breakpoint: _kRoleRowBreakpoint,
              leading: VoiceStageRoleStatus(
                guildId: channel.guildId,
                channelId: channel.id,
                role: role,
              ),
              trailing: VoiceStageRoleActions(
                guildId: channel.guildId,
                channelId: channel.id,
                role: role,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
