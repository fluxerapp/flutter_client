import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/channel_join_sheet_result.dart';
import 'package:fluxer_app/features/voice/domain/join_audio.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/audio_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/join_button.dart';
import 'package:fluxer_app/features/voice/providers/join_audio_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/utils/large_text_layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/fluxer_icons_fill.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceJoinSheetBar extends ConsumerWidget {
  const VoiceJoinSheetBar({
    required this.label,
    required this.enabled,
    this.speaks = true,
    this.asSpeaker = false,
    super.key,
  });

  final String label;
  final bool enabled;
  final bool speaks;
  final bool asSpeaker;

  static void join(
    BuildContext context,
    JoinAudio audio, {
    bool asSpeaker = false,
    String? watchTileId,
  }) => Navigator.of(context).pop(
    VoiceChannelJoinConnectResult(
      initialSelfMute: audio.deafened || audio.muted,
      initialSelfDeaf: audio.deafened,
      asSpeaker: asSpeaker,
      watchTileId: watchTileId,
    ),
  );

  void _toggleMute(WidgetRef ref, JoinAudio audio) => unawaited(
    audio.inVoice
        ? ref.read(voiceSessionProvider.notifier).toggleSelfMute()
        : ref.read(localVoiceStateProvider.notifier).toggleSelfMute(),
  );

  void _toggleDeafen(WidgetRef ref, JoinAudio audio) => unawaited(
    audio.inVoice
        ? ref.read(voiceSessionProvider.notifier).toggleSelfDeafen()
        : ref.read(localVoiceStateProvider.notifier).toggleSelfDeaf(),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final JoinAudio audio = ref.watch(joinAudioProvider);
    final List<Widget> audioButtons = <Widget>[
      if (speaks)
        VoiceJoinSheetAudioButton(
          icon: audio.muted
              ? PhosphorIconsFill.microphoneSlash
              : PhosphorIconsFill.microphone,
          label: audio.muted ? l10n.voiceControlUnmute : l10n.voiceControlMute,
          off: audio.muted,
          onPressed: () => _toggleMute(ref, audio),
        ),
      if (speaks || audio.deafened)
        VoiceJoinSheetAudioButton(
          icon: audio.deafened
              ? FluxerIconsFill.headphonesSlash
              : PhosphorIconsFill.headphones,
          label: audio.deafened
              ? l10n.voiceControlUndeafen
              : l10n.voiceControlDeafen,
          off: audio.deafened,
          onPressed: () => _toggleDeafen(ref, audio),
        ),
    ];
    final Widget joinButton = VoiceJoinSheetJoinButton(
      label: label,
      onPressed: enabled
          ? () => join(context, audio, asSpeaker: asSpeaker)
          : null,
    );
    final double gap = context.layout.s2;
    if (usesLargeTextLayout(context) && audioButtons.isNotEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap,
        children: <Widget>[
          Row(spacing: gap, children: audioButtons),
          joinButton,
        ],
      );
    }
    return Row(
      spacing: gap,
      children: <Widget>[
        ...audioButtons,
        Expanded(child: joinButton),
      ],
    );
  }
}
