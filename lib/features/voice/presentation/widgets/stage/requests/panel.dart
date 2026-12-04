import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/panel_header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/body.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageRequestsPanel extends ConsumerWidget {
  const VoiceStageRequestsPanel({required this.channel, super.key});

  final Channel channel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        VoiceStagePanelHeader(
          title: FluxerLocalizations.of(context).stageRequestsToSpeak,
          autofocus: true,
          onClose: () =>
              ref.read(stagePanelsProvider.notifier).close(channel.id),
        ),
        Expanded(child: VoiceStageRequestsBody(channel: channel)),
      ],
    );
  }
}
