import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/data/channel_repository.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/members/providers/guild_roles_provider.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/features/voice/utils/stage/requests.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageEveryoneSwitch extends ConsumerWidget {
  const VoiceStageEveryoneSwitch({required this.channel, super.key});

  final Channel channel;

  static const double _kMinHeight = 52;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int everyonePermissions =
        int.tryParse(
          ref
                  .watch(guildRolesByIdProvider(channel.guildId))
                  .value?[channel.guildId]
                  ?.permissions ??
              '',
        ) ??
        0;
    final bool value = stageEveryoneCanRequest(
      channel: channel,
      everyonePermissions: everyonePermissions,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: _kMinHeight),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.layout.s2),
            child: FluxerSettingsSwitchItem(
              label: FluxerLocalizations.of(context).stageAllowRequests,
              value: value,
              onChanged: (bool next) {
                final ChannelRepository repository = ref.read(
                  channelRepositoryProvider,
                );
                unawaited(
                  StageCommands(ref).run(
                    'allow-requests',
                    () => repository.updateChannelPermissionOverwrites(
                      channel: channel,
                      overwrites: stageEveryoneRequestOverwrites(
                        channel: channel,
                        allowed: next,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.layout.s2),
          child: Divider(
            height: 1,
            thickness: 1,
            color: context.colors.backgroundModifierAccent,
          ),
        ),
      ],
    );
  }
}
