import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/domain/custom_keybind.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/input/providers/keybind_preferences_provider.dart';
import 'package:fluxer_app/features/input/utils/keybind_menu_shortcut.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/section_menu/section_menu.dart';
import 'package:fluxer_app/features/shell/domain/user_area_menu.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/user_panel_widgets.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/voice/domain/local_voice_state_data.dart';
import 'package:fluxer_app/features/voice/domain/stage_start_draft.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/audio.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/transmit_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/self_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/fluxer_icons_fill.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class UserAreaControls extends ConsumerStatefulWidget {
  const UserAreaControls({this.onSettingsTap, super.key});

  final VoidCallback? onSettingsTap;

  @override
  ConsumerState<UserAreaControls> createState() => _UserAreaControlsState();
}

class _UserAreaControlsState extends ConsumerState<UserAreaControls> {
  UserAreaMenu? _openMenu;

  Future<void> _showMenu(
    UserAreaMenu menu,
    Future<void> Function() show,
  ) async {
    setState(() => _openMenu = menu);
    try {
      await show();
    } finally {
      if (mounted) {
        setState(() => _openMenu = null);
      }
    }
  }

  void _showAudioMenu(UserAreaMenu menu, Offset position) => unawaited(
    _showMenu(
      menu,
      () => showVoiceAudioSettingsMenu(context, ref, position: position),
    ),
  );

  void _showSettingsMenu(Offset position) => unawaited(
    _showMenu(
      UserAreaMenu.settings,
      () => showSettingsMenu(context, ref, position: position),
    ),
  );

  String _micTooltip(
    FluxerLocalizations l10n,
    VoiceSelfAudioState audio, {
    required bool pushToTalk,
    required bool muted,
    required CustomKeybindEntry? pushToTalkEntry,
  }) =>
      _micStatusNote(
        l10n,
        audio,
        pushToTalk: pushToTalk,
        pushToTalkEntry: pushToTalkEntry,
      ) ??
      (muted ? l10n.userAreaUnmuteMicrophone : l10n.userAreaMuteMicrophone);

  String? _micStatusNote(
    FluxerLocalizations l10n,
    VoiceSelfAudioState audio, {
    required bool pushToTalk,
    required CustomKeybindEntry? pushToTalkEntry,
  }) {
    if (audio.guildDeaf) {
      return l10n.voiceDeafenedByModerators;
    }
    if (audio.guildMute) {
      return l10n.voiceMutedByModerators;
    }
    if (audio.permissionMuted) {
      return l10n.voiceNoSpeakPermission;
    }
    if (pushToTalk && !audio.selfMute) {
      final String hint = pushToTalkEntry == null
          ? ''
          : formatKeybindComboLabel(pushToTalkEntry.combo.toKeybindCombo());
      return hint.isEmpty
          ? l10n.userAreaPushToTalkOnNoKey
          : l10n.userAreaPushToTalkOn(hint);
    }
    return null;
  }

  VoiceSelfAudioState? _drafting(WidgetRef ref) {
    final String? channelId = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.channelId),
    );
    final StageStartDraft draft = ref.watch(stageStartDraftStateProvider);
    if (!draft.hidesConnection(channelId)) {
      return null;
    }
    return VoiceSelfAudioState(
      selfMute: draft.heldSelfMute,
      selfDeaf: ref.watch(
        localVoiceStateProvider.select((LocalVoiceStateData s) => s.selfDeaf),
      ),
      guildMute: false,
      guildDeaf: false,
      permissionMuted: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceSelfAudioState audio =
        _drafting(ref) ?? watchVoiceSelfAudioState(ref);
    final bool pushToTalk = ref.watch(voicePushToTalkActiveProvider);
    final CustomKeybindEntry? pushToTalkEntry = ref.watch(
      keybindPreferencesProvider.select(
        (KeybindPreferencesState s) =>
            s.primaryFor(KeybindAction.voicePushToTalk),
      ),
    );
    final bool pushToMuteHeld = ref.watch(
      voiceTransmitHoldProvider.select(
        (VoiceTransmitHoldState s) => s.pushToMuteHeld,
      ),
    );
    final bool micMuted =
        audio.hardMuted || audio.selfMute || (!pushToTalk && pushToMuteHeld);
    final bool micLocked = audio.muteLocked;
    final bool speakerOff = audio.effectiveDeaf;
    final String speakerTooltip = audio.guildDeaf
        ? l10n.voiceDeafenedByModerators
        : speakerOff
        ? l10n.voiceControlUndeafen
        : l10n.voiceControlDeafen;
    final double gap = context.layout.s1;
    final bool touch = !usesDesktopPointerUi(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Builder(
          builder: (BuildContext anchor) => UserPanelControlButton(
            icon: PhosphorIcon(
              micMuted
                  ? PhosphorIconsFill.microphoneSlash
                  : PhosphorIconsFill.microphone,
            ),
            isActive: micMuted,
            toggleSemanticLabel: l10n.userAreaMuteMicrophone,
            semanticHint: _micStatusNote(
              l10n,
              audio,
              pushToTalk: pushToTalk,
              pushToTalkEntry: pushToTalkEntry,
            ),
            locked: micLocked,
            forceHover: _openMenu == UserAreaMenu.microphone,
            tooltip: _micTooltip(
              l10n,
              audio,
              pushToTalk: pushToTalk,
              muted: micMuted,
              pushToTalkEntry: pushToTalkEntry,
            ),
            tooltipKeybindAction: micLocked
                ? null
                : KeybindAction.voiceToggleMute,
            onPressed: micLocked
                ? null
                : () => unawaited(
                    ref.read(voiceSessionProvider.notifier).toggleSelfMute(),
                  ),
            onContextMenu: (TapUpDetails details) =>
                _showAudioMenu(UserAreaMenu.microphone, details.globalPosition),
            onLongPress: touch
                ? () => _showAudioMenu(
                    UserAreaMenu.microphone,
                    contextMenuPositionAtCenter(anchor),
                  )
                : null,
          ),
        ),
        SizedBox(width: gap),
        Builder(
          builder: (BuildContext anchor) => UserPanelControlButton(
            icon: PhosphorIcon(
              speakerOff
                  ? FluxerIconsFill.headphonesSlash
                  : PhosphorIconsFill.headphones,
            ),
            isActive: speakerOff,
            toggleSemanticLabel: l10n.voiceControlDeafen,
            semanticHint: audio.guildDeaf
                ? l10n.voiceDeafenedByModerators
                : null,
            locked: audio.guildDeaf,
            forceHover: _openMenu == UserAreaMenu.speaker,
            tooltip: speakerTooltip,
            tooltipKeybindAction: audio.guildDeaf
                ? null
                : KeybindAction.voiceToggleDeafen,
            onPressed: audio.guildDeaf
                ? null
                : () => unawaited(
                    ref.read(voiceSessionProvider.notifier).toggleSelfDeafen(),
                  ),
            onContextMenu: (TapUpDetails details) =>
                _showAudioMenu(UserAreaMenu.speaker, details.globalPosition),
            onLongPress: touch
                ? () => _showAudioMenu(
                    UserAreaMenu.speaker,
                    contextMenuPositionAtCenter(anchor),
                  )
                : null,
          ),
        ),
        SizedBox(width: gap),
        Builder(
          builder: (BuildContext anchor) => UserPanelControlButton(
            icon: const PhosphorIcon(PhosphorIconsRegular.gear),
            forceHover: _openMenu == UserAreaMenu.settings,
            tooltip: l10n.userAreaUserSettings,
            tooltipKeybindAction: KeybindAction.systemToggleSettings,
            onPressed: widget.onSettingsTap,
            onContextMenu: (TapUpDetails details) =>
                _showSettingsMenu(details.globalPosition),
            onLongPress: touch
                ? () => _showSettingsMenu(contextMenuPositionAtCenter(anchor))
                : null,
          ),
        ),
      ],
    );
  }
}
