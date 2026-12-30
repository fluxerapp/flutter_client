import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_provider.dart';
import 'package:fluxer_app/core/desktop/permissions/mac_permissions_state.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/audio_and_video/video_settings.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/voice_entrance_sound_section.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/voice_mic_test_section.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/voice_push_to_talk_settings.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/wide_settings_content_layout.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_prompts_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/join_sound_section.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/volume_slider.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/output_route.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/audio_processing_options.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/change_audio_output_row.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/media_devices_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/features/voice/utils/media/device_label.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_macos/fluxer_macos.dart';
import 'package:livekit_client/livekit_client.dart' show AudioManager;

class UserAudioAndVideo extends ConsumerStatefulWidget {
  const UserAudioAndVideo({
    super.key,
    this.scrollController,
    this.onOpenAdvancedSettings,
  });

  final ScrollController? scrollController;
  final VoidCallback? onOpenAdvancedSettings;

  @override
  ConsumerState<UserAudioAndVideo> createState() => _UserAudioAndVideoState();
}

class _UserAudioAndVideoState extends ConsumerState<UserAudioAndVideo> {
  static const double _kDeviceMenuMinWidth = 280;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(ref.read(voiceMediaDevicesProvider.notifier).refresh());
    });
    ref.listenManual<(bool, bool)>(
      macPermissionStatusesProvider.select(
        (MacPermissionsState state) => (
          state.isGranted(MacPermissionKind.microphone),
          state.isGranted(MacPermissionKind.camera),
        ),
      ),
      (_, _) =>
          unawaited(ref.read(voiceMediaDevicesProvider.notifier).refresh()),
    );
  }

  List<FluxerSelectItem<String>> _deviceItems(
    FluxerLocalizations l10n,
    List<VoiceMediaDeviceOption> devices,
  ) {
    return devices
        .map(
          (VoiceMediaDeviceOption device) => FluxerSelectItem<String>(
            value: device.deviceId,
            label: voiceMediaDeviceLabel(l10n, device),
          ),
        )
        .toList();
  }

  Widget _deviceRow(
    FluxerLocalizations l10n, {
    required String label,
    required String value,
    required List<VoiceMediaDeviceOption> devices,
    required ValueChanged<String> onChanged,
  }) {
    final List<VoiceMediaDeviceOption> options = withDefaultVoiceMediaDevice(
      devices,
    );
    final bool isAvailable = options.any(
      (VoiceMediaDeviceOption device) => device.deviceId == value,
    );
    return FluxerSettingsCompactSelectRow<String>(
      label: label,
      value: isAvailable ? value : kDefaultVoiceDeviceId,
      items: _deviceItems(l10n, options),
      controlWidth: FluxerSettingsSelectWidth.wide,
      menuMinWidth: _kDeviceMenuMinWidth,
      wrapMenuText: true,
      onChanged: onChanged,
    );
  }

  Widget _volumePercentageLabel(double value) {
    return Text('${value.round()}%');
  }

  Widget _volumePercentageMarker(double value) {
    final textStyles = context.textStyles;
    final colors = context.colors;
    final bool isFactoryDefault =
        value == kDefaultVoiceVolumePercent.toDouble();
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        '${value.round()}%',
        style: textStyles.smallText.copyWith(
          color: isFactoryDefault ? colors.textPositive : colors.textSecondary,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _volumeSlider({
    required String label,
    required double value,
    required ValueChanged<double> onValueChange,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerSlider(
      semanticLabel: label,
      semanticValue: (double value) => l10n.settingsA11yPercent(value.round()),
      defaultValue: value,
      factoryDefaultValue: kDefaultVoiceVolumePercent.toDouble(),
      minValue: kMinVoiceVolumePercent.toDouble(),
      maxValue: kMaxVoiceVolumePercent.toDouble(),
      markers: const <double>[0, 50, 100, 150, 200],
      step: 1,
      onValueRender: _volumePercentageLabel,
      onMarkerRender: _volumePercentageMarker,
      onValueChange: onValueChange,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = FluxerLocalizations.of(context);
    final VoiceSettingsState settings = ref.watch(voiceSettingsProvider);
    final VoiceSettings settingsNotifier = ref.read(
      voiceSettingsProvider.notifier,
    );
    final VoiceMediaDevicesState devices = ref.watch(voiceMediaDevicesProvider);
    final VoicePromptsPreferencesState prompts = ref.watch(
      voicePromptsPreferencesProvider,
    );
    final VoicePromptsPreferences promptsNotifier = ref.read(
      voicePromptsPreferencesProvider.notifier,
    );
    final bool soundboard = ref.watch(userSoundboardActiveProvider);
    final bool canSwitchSpeaker = AudioManager.instance.canSwitchSpeakerphone;
    final bool useNativeVoiceAudioRoutePicker =
        showNativeVoiceAudioRoutePicker();
    final bool useAndroidVoiceOutputRoutePicker =
        defaultTargetPlatform == TargetPlatform.android && canSwitchSpeaker;

    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: settingsScrollPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FluxerSettingsSection(
            sectionId: 'audio',
            title: l10n.audioAndVideoAudioSectionTitle,
            description: l10n.audioAndVideoAudioSectionDescription,
            isFirst: true,
            children: [
              if (useNativeVoiceAudioRoutePicker ||
                  useAndroidVoiceOutputRoutePicker)
                const VoiceChangeAudioOutputSettingsRow()
              else if (isFluxerDesktopOs)
                FluxerSettingsSubsection(
                  title: l10n.audioAndVideoInputAndOutputTitle,
                  children: <Widget>[
                    _deviceRow(
                      l10n,
                      label: l10n.audioAndVideoInputDeviceLabel,
                      value: settings.inputDeviceId,
                      devices: devices.audioInputs,
                      onChanged: (String value) =>
                          unawaited(settingsNotifier.setInputDeviceId(value)),
                    ),
                    _deviceRow(
                      l10n,
                      label: l10n.audioAndVideoOutputDeviceLabel,
                      value: settings.outputDeviceId,
                      devices: devices.audioOutputs,
                      onChanged: (String value) =>
                          unawaited(settingsNotifier.setOutputDeviceId(value)),
                    ),
                  ],
                )
              else ...<Widget>[
                FluxerSelect<String>(
                  label: l10n.audioAndVideoInputDeviceLabel,
                  value: settings.inputDeviceId,
                  items: _deviceItems(l10n, devices.audioInputs),
                  onChanged: (String value) =>
                      unawaited(settingsNotifier.setInputDeviceId(value)),
                ),
                if (canSwitchSpeaker)
                  FluxerSettingsSwitchItem(
                    label: l10n.audioAndVideoUseSpeakerLabel,
                    description: l10n.audioAndVideoUseSpeakerDescription,
                    value: settings.outputRoute == VoiceOutputRoute.speaker,
                    onChanged: (bool value) => unawaited(
                      settingsNotifier.setOutputRoute(
                        value
                            ? VoiceOutputRoute.speaker
                            : VoiceOutputRoute.earpiece,
                      ),
                    ),
                  )
                else if (devices.audioOutputs.length > 1)
                  FluxerSelect<String>(
                    label: l10n.audioAndVideoOutputDeviceLabel,
                    value: settings.outputDeviceId,
                    items: _deviceItems(l10n, devices.audioOutputs),
                    onChanged: (String value) =>
                        unawaited(settingsNotifier.setOutputDeviceId(value)),
                  ),
              ],
              FluxerSettingsSubsection(
                title: l10n.audioAndVideoInputVolumeLabel,
                children: [
                  _volumeSlider(
                    label: l10n.audioAndVideoInputVolumeLabel,
                    value: settings.inputVolume.toDouble(),
                    onValueChange: (double value) => unawaited(
                      settingsNotifier.setInputVolume(value.round()),
                    ),
                  ),
                ],
              ),
              FluxerSettingsSubsection(
                title: l10n.audioAndVideoOutputVolumeLabel,
                children: [
                  _volumeSlider(
                    label: l10n.audioAndVideoOutputVolumeLabel,
                    value: settings.outputVolume.toDouble(),
                    onValueChange: (double value) => unawaited(
                      settingsNotifier.setOutputVolume(value.round()),
                    ),
                  ),
                ],
              ),
              if (soundboard)
                FluxerSettingsSubsection(
                  title: l10n.soundboardVolume,
                  children: const <Widget>[SoundboardVolumeSlider()],
                ),
              if (!isTouchPrimaryInput(ref))
                FluxerSettingsSubsection(
                  title: l10n.audioAndVideoInputModeTitle,
                  children: const <Widget>[VoicePushToTalkSettings()],
                ),
              if (isFluxerAppleOs && ref.watch(engineSupportedProvider))
                FluxerSettingsSwitchItem(
                  label: l10n.audioAndVideoMutedSpeechLabel,
                  description: l10n.audioAndVideoMutedSpeechDescription,
                  value: settings.warnWhenTalkingMuted,
                  onChanged: (bool value) => unawaited(
                    settingsNotifier.setWarnWhenTalkingMuted(value: value),
                  ),
                ),
              FluxerSettingsSubsection(
                title: l10n.audioAndVideoVoiceProcessingSectionTitle,
                children: const <Widget>[VoiceAudioProcessingOptions()],
              ),
              FluxerSettingsSubsection(
                title: l10n.audioAndVideoMicTestSectionTitle,
                children: const [VoiceMicTestSection()],
              ),
              FluxerSettingsSubsection(
                title: l10n.entranceSoundSectionTitle,
                description: l10n.entranceSoundSectionDescription,
                children: <Widget>[
                  if (soundboard)
                    const JoinSoundSection()
                  else
                    const VoiceEntranceSoundSection(),
                ],
              ),
            ],
          ),
          FluxerSettingsSection(
            sectionId: 'video',
            title: l10n.audioAndVideoVideoSectionTitle,
            description: l10n.audioAndVideoVideoSectionDescription,
            children: [
              VoiceVideoSettings(
                onOpenAdvancedSettings: widget.onOpenAdvancedSettings,
              ),
            ],
          ),
          FluxerSettingsSection(
            sectionId: 'in-call-behavior',
            title: l10n.audioAndVideoInCallBehaviorSectionTitle,
            description: l10n.audioAndVideoInCallBehaviorSectionDescription,
            children: [
              FluxerSettingsSwitchGroup(
                children: [
                  FluxerSettingsSwitchItem.grouped(
                    label: l10n.audioAndVideoSkipHideOwnCameraConfirmLabel,
                    value: prompts.skipHideOwnCameraConfirm,
                    onChanged: (bool value) => unawaited(
                      promptsNotifier.setSkipHideOwnCameraConfirm(value: value),
                    ),
                  ),
                  FluxerSettingsSwitchItem.grouped(
                    label: l10n.audioAndVideoSkipHideOwnScreenshareConfirmLabel,
                    value: prompts.skipHideOwnScreenshareConfirm,
                    onChanged: (bool value) => unawaited(
                      promptsNotifier.setSkipHideOwnScreenshareConfirm(
                        value: value,
                      ),
                    ),
                  ),
                  FluxerSettingsSwitchItem.grouped(
                    label: l10n.audioAndVideoShowConnectionIdsLabel,
                    description: l10n.audioAndVideoShowConnectionIdsDescription,
                    value: settings.showVoiceConnectionId,
                    onChanged: (bool value) => unawaited(
                      settingsNotifier.setShowVoiceConnectionId(value: value),
                    ),
                  ),
                  FluxerSettingsSwitchItem.grouped(
                    label: l10n.voiceP2pAlwaysAgreeSettingLabel,
                    description: l10n.voiceP2pAlwaysAgreeSettingDescription,
                    value: prompts.skipP2pJoinConfirm,
                    onChanged: (bool value) => unawaited(
                      promptsNotifier.setSkipP2pJoinConfirm(value: value),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
