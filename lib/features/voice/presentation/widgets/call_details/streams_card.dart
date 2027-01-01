import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_reveal.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_icon_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_row.dart';
import 'package:fluxer_app/features/voice/utils/connection/display_labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class CallStreamsCard extends ConsumerWidget {
  const CallStreamsCard({required this.streams, super.key});

  final LocalStreams streams;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return CallDetailsCard(
      title: l10n.voiceDetailsStreams,
      isList: true,
      children: <Widget>[
        FluxerReveal(child: streams.screen ? _screen(l10n, ref) : null),
        FluxerReveal(
          child: streams.camera
              ? CallDetailsRow(
                  icon: PhosphorIconsFill.camera,
                  label: l10n.voiceDetailsCamera,
                  detail: l10n.voiceDetailsCameraHint,
                  tone: DetailsRowTone.good,
                )
              : null,
        ),
      ],
    );
  }

  Widget _screen(FluxerLocalizations l10n, WidgetRef ref) {
    final bool muted = streams.audio == StreamAudio.muted;
    return CallDetailsRow(
      icon: PhosphorIconsFill.monitorArrowUp,
      label: detailsStreamLabel(l10n, streams),
      detail: switch (streams.audio) {
        StreamAudio.none => l10n.voiceDetailsStreamAudioNone,
        StreamAudio.shared => l10n.voiceDetailsStreamAudioShared,
        StreamAudio.muted => l10n.voiceDetailsStreamAudioMuted,
      },
      tone: DetailsRowTone.good,
      action: streams.audio == StreamAudio.none
          ? null
          : CallDetailsIconButton(
              icon: muted
                  ? PhosphorIconsFill.speakerSimpleSlash
                  : PhosphorIconsFill.speakerSimpleHigh,
              label: muted
                  ? l10n.voicePanelUnmuteStreamAudio
                  : l10n.voicePanelMuteStreamAudio,
              onPressed: () => unawaited(
                ref
                    .read(voiceSettingsProvider.notifier)
                    .setShareAudioMuted(value: !muted),
              ),
            ),
    );
  }
}
