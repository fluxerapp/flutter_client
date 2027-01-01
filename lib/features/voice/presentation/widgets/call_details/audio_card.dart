import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_menu_shortcut.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/audio_processing_modal.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_row.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaking_provider.dart';
import 'package:fluxer_app/features/voice/providers/transmit_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/noise_suppression_labels.dart';
import 'package:fluxer_app/features/voice/utils/audio/processing_profile.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart';

class CallAudioCard extends ConsumerWidget {
  const CallAudioCard({this.onClose, super.key});

  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceSettingsState settings = ref.watch(voiceSettingsProvider);
    final OwnPriority priority = ref.watch(ownPriorityProvider);
    final VoiceState? self = ref.watch(activeSelfVoiceStateProvider);
    return CallDetailsCard(
      title: l10n.voiceDetailsAudio,
      isList: true,
      children: <Widget>[
        CallDetailsRow(
          icon: PhosphorIconsBold.waveform,
          label: l10n.voiceAudioProcessing,
          detail: voiceAudioProcessingDetail(
            l10n,
            mode: settings.voiceProcessingMode,
            backend: requestedNoiseSuppressionBackend(settings).inEngine,
          ),
          onTap: () {
            final BuildContext host = Navigator.of(
              context,
              rootNavigator: true,
            ).context;
            onClose?.call();
            unawaited(showVoiceAudioProcessingModal(host));
          },
        ),
        if (self == null || !self.suppress || self.mute || self.deaf)
          _InputRow(self: self),
        if (onClose != null && priority != OwnPriority.none)
          CallDetailsRow(
            icon: PhosphorIconsFill.megaphoneSimple,
            label: l10n.voiceDetailsPriority,
            detail: priority == OwnPriority.active
                ? l10n.voiceDetailsPriorityActive
                : l10n.voiceDetailsPriorityAvailable,
            tone: priority == OwnPriority.active
                ? DetailsRowTone.good
                : DetailsRowTone.neutral,
          ),
      ],
    );
  }
}

class _InputRow extends ConsumerWidget {
  const _InputRow({required this.self});

  final VoiceState? self;

  String _pushToTalkHint(FluxerLocalizations l10n, WidgetRef ref) {
    final CustomKeybindEntry? entry = ref.watch(
      keybindPreferencesProvider.select(
        (KeybindPreferencesState s) =>
            s.primaryFor(KeybindAction.voicePushToTalk),
      ),
    );
    final String key = entry == null
        ? ''
        : formatKeybindComboLabel(entry.combo.toKeybindCombo());
    return key.isEmpty
        ? l10n.voiceDetailsPushToTalkNoKey
        : l10n.voiceDetailsPushToTalkHint(key);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceState? self = this.self;
    if (self != null && self.deaf) {
      return CallDetailsRow(
        icon: PhosphorIconsFill.speakerSimpleSlash,
        label: l10n.voiceDeafenedByModerators,
        detail: l10n.voiceDetailsModeratorDeafened,
        tone: DetailsRowTone.warning,
      );
    }
    if (self != null && self.mute) {
      return CallDetailsRow(
        icon: PhosphorIconsFill.microphoneSlash,
        label: l10n.voiceMutedByModerators,
        detail: l10n.voiceDetailsModeratorMuted,
        tone: DetailsRowTone.warning,
      );
    }
    final bool pushToTalk = ref.watch(voicePushToTalkActiveProvider);
    final (PhosphorIconData icon, String detail) = switch (self) {
      VoiceState(selfDeaf: true) => (
        PhosphorIconsFill.speakerSimpleSlash,
        l10n.voiceDetailsSelfDeafened,
      ),
      VoiceState(selfMute: true) => (
        PhosphorIconsFill.microphoneSlash,
        l10n.voiceDetailsSelfMuted,
      ),
      _ when pushToTalk => (
        PhosphorIconsBold.keyboard,
        _pushToTalkHint(l10n, ref),
      ),
      _ => (PhosphorIconsBold.microphone, l10n.voiceDetailsVoiceActivityHint),
    };
    return CallDetailsRow(
      icon: icon,
      label: pushToTalk
          ? l10n.voiceDetailsPushToTalk
          : l10n.voiceDetailsVoiceActivity,
      detail: detail,
    );
  }
}
