import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_panel_settings.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/open_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/region_items.dart';
import 'package:fluxer_app/features/voice/providers/call_display_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/audio/noise_suppression_labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceHudMoreOptionsMenu extends ConsumerWidget {
  const VoiceHudMoreOptionsMenu({
    required this.onClose,
    required this.onSwitchToStandard,
    required this.onCopyDiagnostics,
    required this.onOpenSettings,
    super.key,
  });

  final VoidCallback onClose;
  final VoidCallback onSwitchToStandard;
  final VoidCallback onCopyDiagnostics;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceSettingsState settings = ref.watch(voiceSettingsProvider);
    final VoiceCallDisplayPreferencesState display = ref.watch(
      voiceCallDisplayPreferencesProvider,
    );
    final VoiceCallDisplayPreferences displayNotifier = ref.read(
      voiceCallDisplayPreferencesProvider.notifier,
    );
    final bool isFocused = ref.watch(
      voiceCallLayoutProvider.select(
        (VoiceCallLayoutState s) =>
            s.mode == VoiceCallLayoutMode.focus || s.pinnedTileId != null,
      ),
    );
    final VoiceCallLayout layoutNotifier = ref.read(
      voiceCallLayoutProvider.notifier,
    );
    final NoiseSuppressionBackend selectedBackend =
        watchVoicePanelNoiseSuppression(ref);
    final (String? channelId, String? guildId) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (s.channelId, s.guildId),
      ),
    );
    final bool isDmCall =
        channelId != null && (guildId == null || guildId.isEmpty);
    final bool showSwitchToStandard = watchCanSwitchToStandardVoiceCall(
      ref,
      channelId: channelId,
    );

    void selectNoiseBackend(NoiseSuppressionBackend value) {
      unawaited(setVoicePanelNoiseSuppression(ref, value));
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (isDmCall) ...<Widget>[
          voiceRegionSubmenuItem(l10n, ref, channelId: channelId),
          const FluxerMenuDivider(),
        ],
        FluxerMenuSectionHeader(label: l10n.voiceCallViewModeLabel),
        FluxerMenuRadioItem(
          label: l10n.voiceCallViewModeGrid,
          isSelected: !isFocused,
          onPressed: () => layoutNotifier.setMode(VoiceCallLayoutMode.grid),
        ),
        FluxerMenuRadioItem(
          label: l10n.voiceCallViewModeFocus,
          isSelected: isFocused,
          onPressed: () => layoutNotifier.setMode(VoiceCallLayoutMode.focus),
        ),
        const FluxerMenuDivider(),
        FluxerMenuCheckboxItem(
          label: l10n.voicePanelOnlyShowVideosLabel,
          isChecked: display.onlyShowVideos,
          onPressed: () =>
              displayNotifier.setOnlyShowVideos(value: !display.onlyShowVideos),
        ),
        FluxerMenuCheckboxItem(
          label: l10n.voicePanelShowOwnCameraLabel,
          isChecked: display.showOwnCamera,
          onPressed: () =>
              displayNotifier.setShowOwnCamera(value: !display.showOwnCamera),
        ),
        FluxerMenuCheckboxItem(
          label: l10n.voiceMenuShowMyScreenShare,
          isChecked: display.showOwnScreenShare,
          onPressed: () => displayNotifier.setShowOwnScreenShare(
            value: !display.showOwnScreenShare,
          ),
        ),
        FluxerMenuCheckboxItem(
          label: l10n.voicePrioritizeSpeakersLabel,
          isChecked: settings.prioritizeSpeakingParticipants,
          onPressed: () => unawaited(
            ref
                .read(voiceSettingsProvider.notifier)
                .setPrioritizeSpeakingParticipants(
                  value: !settings.prioritizeSpeakingParticipants,
                ),
          ),
        ),
        const FluxerMenuDivider(),
        FluxerMenuSectionHeader(
          label: l10n.audioAndVideoNoiseSuppressionSectionTitle,
        ),
        for (final NoiseSuppressionBackend backend
            in NoiseSuppressionBackend.values)
          FluxerMenuRadioItem(
            label: noiseSuppressionBackendLabel(l10n, backend),
            isSelected: selectedBackend == backend,
            onPressed: () => selectNoiseBackend(backend),
          ),
        if (selectedBackend == NoiseSuppressionBackend.deepFilter) ...<Widget>[
          const FluxerMenuDivider(),
          FluxerMenuSectionHeader(
            label:
                Localizations.localeOf(context).languageCode.toLowerCase() ==
                    'pt'
                ? 'Intensidade DeepFilterNet 3'
                : 'DeepFilterNet 3 Strength',
          ),
          for (final DeepFilterStrength strength in DeepFilterStrength.values)
            FluxerMenuRadioItem(
              label: _strengthLabel(context, strength),
              isSelected: settings.deepFilterStrength == strength,
              onPressed: () => unawaited(
                ref
                    .read(voiceSettingsProvider.notifier)
                    .setDeepFilterStrength(strength),
              ),
            ),
        ],
        const FluxerMenuDivider(),
        if (showSwitchToStandard)
          FluxerMenuItem(
            label: l10n.voiceP2pSwitchToStandard,
            icon: PhosphorIconsFill.shareNetwork,
            onPressed: () {
              onClose();
              onSwitchToStandard();
            },
          ),
        FluxerMenuItem(
          label: l10n.voiceDiagnosticsCopy,
          icon: PhosphorIconsFill.chartLine,
          onPressed: () {
            onClose();
            onCopyDiagnostics();
          },
        ),
        voiceSettingsMenuItem(l10n, close: onClose, onOpen: onOpenSettings),
      ],
    );
  }

  String _strengthLabel(BuildContext context, DeepFilterStrength strength) {
    final bool pt =
        Localizations.localeOf(context).languageCode.toLowerCase() == 'pt';
    return switch (strength) {
      DeepFilterStrength.light => pt ? 'Suave' : 'Light',
      DeepFilterStrength.balanced => pt ? 'Equilibrado' : 'Balanced',
      DeepFilterStrength.maximum => pt ? 'Máximo' : 'Maximum',
    };
  }
}
