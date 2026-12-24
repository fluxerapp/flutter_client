import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/utils/audio_and_video/video_quality_labels.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/video_quality_caps.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_settings_view_provider.dart';
import 'package:fluxer_app/features/voice/services/linux_screen_audio_router.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_labels.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_target.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

const String _kAllAppsAudioKey = '';

/// Wayland delegates source selection to the desktop. Never enumerate windows
/// here. On Linux with PipeWire, screen-share audio routes through an echo-free
/// virtual sink that excludes Fluxer Oxygen's own call playback by default, or
/// targets a single chosen playback app.
Future<VoiceSettingsState?> showPortalScreenShareSetup(
  BuildContext context, {
  required VoiceSettingsState settings,
  Future<List<LinuxAudioPlaybackApp>> Function()? listPlaybackApps,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  VoiceSettingsState draft = settings.copyWith(shareScreenAudio: false);
  final String? preferredKey =
      LinuxScreenAudioRouter.instance.preferredTargetAppKey;
  String selectedAudioAppKey =
      preferredKey == null || preferredKey == kLinuxScreenAudioMutedKey
      ? _kAllAppsAudioKey
      : preferredKey;
  List<LinuxAudioPlaybackApp> playbackApps = const <LinuxAudioPlaybackApp>[];
  bool loadedApps = false;
  return FluxerModal.show<VoiceSettingsState>(
    context,
    useRootNavigator: true,
    centered: true,
    size: FluxerModalSize.medium,
    title: l10n.voiceControlScreenShare,
    description: l10n.voiceScreenSharePortalDescription,
    builder: (BuildContext context, VoidCallback close) => StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        if (Platform.isLinux && draft.shareScreenAudio && !loadedApps) {
          loadedApps = true;
          final Future<List<LinuxAudioPlaybackApp>> future =
              (listPlaybackApps ??
                  LinuxScreenAudioRouter.instance.listPlaybackApps)();
          unawaited(
            future.then((List<LinuxAudioPlaybackApp> apps) {
              if (!context.mounted) {
                return;
              }
              setState(() {
                playbackApps = apps;
                if (selectedAudioAppKey.isNotEmpty &&
                    !apps.any((a) => a.key == selectedAudioAppKey)) {
                  selectedAudioAppKey = _kAllAppsAudioKey;
                }
              });
            }),
          );
        }
        return _PortalOptions(
          draft: draft,
          playbackApps: playbackApps,
          selectedAudioAppKey: selectedAudioAppKey,
          onAudioAppChanged: (String key) =>
              setState(() => selectedAudioAppKey = key),
          onChanged: (VoiceSettingsState next) => setState(() => draft = next),
        );
      },
    ),
    actionsBuilder: (pop) => <Widget>[
      FluxerButton.primary(
        label: l10n.voiceScreenSharePortalChoose,
        fitContent: true,
        onPressed: () {
          if (Platform.isLinux) {
            LinuxScreenAudioRouter.instance.preferredTargetAppKey =
                selectedAudioAppKey.isEmpty ? null : selectedAudioAppKey;
          }
          pop(draft);
        },
      ),
      FluxerButton.secondary(
        label: l10n.cancel,
        fitContent: true,
        onPressed: () => pop(),
      ),
    ],
  );
}

class _PortalOptions extends ConsumerWidget {
  const _PortalOptions({
    required this.draft,
    required this.playbackApps,
    required this.selectedAudioAppKey,
    required this.onAudioAppChanged,
    required this.onChanged,
  });

  final VoiceSettingsState draft;
  final List<LinuxAudioPlaybackApp> playbackApps;
  final String selectedAudioAppKey;
  final ValueChanged<String> onAudioAppChanged;
  final ValueChanged<VoiceSettingsState> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isPortuguese =
        Localizations.localeOf(context).languageCode.toLowerCase() == 'pt';
    final VideoQualityCaps caps = ref.watch(screenShareEffectiveCapsProvider);
    ScreenShareQuality qualityFor(StreamingMode mode) =>
        resolveScreenShareQuality(
          mode: mode,
          storedResolution: draft.screenshareResolution,
          storedFrameRate: draft.videoFrameRate,
          caps: caps,
        );
    String description(StreamingMode mode) {
      final ScreenShareQuality quality = qualityFor(mode);
      return <String>[
        ?streamingModeHint(l10n, mode),
        screenShareResolutionLabel(l10n, quality.resolution),
        screenShareFrameRateLabel(l10n, quality.frameRate),
      ].join(' · ');
    }

    final ScreenShareQuality custom = qualityFor(StreamingMode.custom);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.layout.s3,
      children: <Widget>[
        FluxerRadioGroup<StreamingMode>(
          value: draft.streamingMode,
          dense: true,
          items: <FluxerRadioItem<StreamingMode>>[
            for (final StreamingMode mode in StreamingMode.values)
              FluxerRadioItem<StreamingMode>(
                value: mode,
                label: streamingModeLabel(l10n, mode),
                description: description(mode),
              ),
          ],
          onChanged: (mode) => onChanged(draft.copyWith(streamingMode: mode)),
        ),
        if (draft.streamingMode == StreamingMode.custom) ...<Widget>[
          FluxerSettingsCompactSelectRow<ScreenshareResolution>(
            label: l10n.voiceScreenShareResolution,
            value: custom.resolution,
            items: [
              for (final resolution in ScreenshareResolution.values)
                if (caps.allowsScreenShareResolution(resolution))
                  FluxerSelectItem(
                    value: resolution,
                    label: screenShareResolutionLabel(l10n, resolution),
                  ),
            ],
            onChanged: (resolution) =>
                onChanged(draft.copyWith(screenshareResolution: resolution)),
          ),
          FluxerSettingsCompactSelectRow<int>(
            label: l10n.audioAndVideoFrameRateSectionTitle,
            value: custom.frameRate,
            items: [
              for (final rate in kScreenShareFrameRates)
                if (caps.allowsFrameRate(rate))
                  FluxerSelectItem(
                    value: rate,
                    label: screenShareFrameRateLabel(l10n, rate),
                  ),
            ],
            onChanged: (rate) =>
                onChanged(draft.copyWith(videoFrameRate: rate)),
          ),
        ],
        FluxerToggleSwitch(
          label: l10n.voiceScreenShareShareAudio,
          description: l10n.voiceScreenSharePortalAudioDescription,
          value: draft.shareScreenAudio,
          onChanged: (value) =>
              onChanged(draft.copyWith(shareScreenAudio: value)),
        ),
        if (Platform.isLinux && draft.shareScreenAudio)
          FluxerSettingsSelectRow<String>(
            label: isPortuguese ? 'Fonte de áudio' : 'Audio source',
            description: isPortuguese
                ? 'O áudio da chamada do Fluxer é excluído automaticamente para evitar eco.'
                : 'Fluxer call audio is excluded automatically to prevent echo.',
            value: selectedAudioAppKey,
            items: <FluxerSelectItem<String>>[
              FluxerSelectItem<String>(
                value: _kAllAppsAudioKey,
                label: isPortuguese
                    ? 'Todo o sistema (sem eco)'
                    : 'All apps (no echo)',
              ),
              for (final LinuxAudioPlaybackApp app in playbackApps)
                FluxerSelectItem<String>(
                  value: app.key,
                  label: app.displayName,
                ),
            ],
            onChanged: onAudioAppChanged,
          ),
      ],
    );
  }
}
