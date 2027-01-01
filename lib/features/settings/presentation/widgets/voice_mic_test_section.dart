import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/system_permissions/media_permission_error.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_service.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/audio_level_meter.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/system_permissions/media_permission_blocked_modal.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/expected_engine_provider.dart';
import 'package:fluxer_app/features/voice/providers/noise_filter_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/mic_test/engine.dart';
import 'package:fluxer_app/features/voice/services/mic_test/mic_test.dart';
import 'package:fluxer_app/features/voice/services/mic_test/web_rtc.dart';
import 'package:fluxer_app/features/voice/services/settings_applicator.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaker_route.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class VoiceMicTestSection extends ConsumerStatefulWidget {
  const VoiceMicTestSection({super.key});

  @override
  ConsumerState<VoiceMicTestSection> createState() =>
      _VoiceMicTestSectionState();
}

class _VoiceMicTestSectionState extends ConsumerState<VoiceMicTestSection> {
  static const double _actionGap = 10;

  VoiceMicTest? _test;
  bool _starting = false;

  @override
  void initState() {
    super.initState();
    ref
      ..listenManual<VoiceSettingsState>(
        voiceSettingsProvider,
        (_, VoiceSettingsState settings) => unawaited(_test?.update(settings)),
      )
      ..listenManual<bool>(
        voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
        (_, bool inVoice) {
          if (inVoice) {
            unawaited(_stopTest());
          }
        },
      );
  }

  @override
  void dispose() {
    unawaited(_release(_test));
    super.dispose();
  }

  bool get _isInVoice => ref.read(voiceSessionProvider).isInVoice;

  Future<void> _startTest() async {
    if (_starting || _test != null || _isInVoice) {
      return;
    }
    _starting = true;
    try {
      if (await ensureSystemPermission(
            context,
            SystemPermissionKind.microphone,
          ) &&
          mounted) {
        await _openTest();
      }
    } finally {
      _starting = false;
    }
  }

  Future<void> _openTest() async {
    final VoiceSettingsApplicator applicator = ref.read(
      voiceSettingsApplicatorProvider,
    );
    VoiceMicTest? test;
    try {
      test = await _createTest(applicator);
      await acquireNativeVoiceAudioSession(kVoiceMicTestAudioOwner);
      if (!mounted || _isInVoice) {
        await _release(test);
        return;
      }
      _test = test;
      final VoiceSettingsState settings = ref.read(voiceSettingsProvider);
      await applicator.applySpeakerOutput(settings: settings);
      await test.start(settings);
      if (!mounted || !identical(_test, test)) {
        await _release(test);
        return;
      }
      setState(() {});
    } on Object catch (error, stackTrace) {
      talker.error('Failed to start mic test', error, stackTrace);
      if (isMediaPermissionDeniedError(error)) {
        _reportBlocked();
      }
      if (mounted) {
        setState(() => _test = null);
      }
      await _release(test);
    }
  }

  Future<VoiceMicTest> _createTest(VoiceSettingsApplicator applicator) async {
    if (ref.read(expectsEngineProvider)) {
      final EngineClient? client = await ref.read(engineClientProvider.future);
      if (client != null) {
        return EngineVoiceMicTest(
          client,
          applicator: applicator,
          onFault: _onFault,
        );
      }
    }
    if (mounted) {
      await ref.read(voiceNoiseFilterProvider.notifier).prepareCapture();
    }
    return WebRtcVoiceMicTest(applicator: applicator);
  }

  void _onFault(EngineAudioFault fault) {
    talker.warning('Mic test stopped: ${fault.name}');
    if (fault == EngineAudioFault.microphonePermission) {
      _reportBlocked();
    }
    if (fault != EngineAudioFault.playout) {
      unawaited(_stopTest());
    }
  }

  void _reportBlocked() => unawaited(
    handleMediaPermissionBlocked(MediaPermissionBlockedKind.microphone),
  );

  Future<void> _stopTest() async {
    final VoiceMicTest? test = _test;
    if (test == null || !mounted) {
      return;
    }
    setState(() => _test = null);
    await _release(test);
  }

  Future<void> _release(VoiceMicTest? test) async {
    await test?.stop();
    await releaseNativeVoiceAudioSession(kVoiceMicTestAudioOwner);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final colors = context.colors;
    final bool voiceSessionActive = ref.watch(
      voiceSessionProvider.select((VoiceSessionState state) => state.isInVoice),
    );
    final bool canInteract = !voiceSessionActive;
    final VoiceMicTest? test = _test;
    final String actionLabel = test != null
        ? l10n.audioAndVideoMicTestStopLabel
        : l10n.audioAndVideoMicTestStartLabel;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundSecondary,
        borderRadius: layout.radiusLg,
        border: Border.all(color: colors.backgroundModifierAccent),
      ),
      child: Padding(
        padding: EdgeInsets.all(layout.s3),
        child: Row(
          children: [
            Expanded(
              child: test == null
                  ? _meter(l10n, colors, 0)
                  : ValueListenableBuilder<double>(
                      valueListenable: test.level,
                      builder: (BuildContext _, double level, Widget? _) =>
                          _meter(l10n, colors, level),
                    ),
            ),
            const SizedBox(width: _actionGap),
            _MicTestActionButton(
              isRunning: test != null,
              canInteract: canInteract,
              actionLabel: actionLabel,
              onStart: _startTest,
              onStop: _stopTest,
            ),
          ],
        ),
      ),
    );
  }

  AudioLevelMeter _meter(
    FluxerLocalizations l10n,
    FluxerColorTheme colors,
    double level,
  ) => AudioLevelMeter(
    semanticLabel: l10n.voiceMenuInputLevel,
    level: level,
    inactiveColor: colors.backgroundModifierAccent,
    inactiveBorderColor: colors.textPrimary.withValues(alpha: 0.1),
  );
}

class _MicTestActionButton extends StatelessWidget {
  const _MicTestActionButton({
    required this.isRunning,
    required this.canInteract,
    required this.actionLabel,
    required this.onStart,
    required this.onStop,
  });

  final bool isRunning;
  final bool canInteract;
  final String actionLabel;
  final Future<void> Function() onStart;
  final Future<void> Function() onStop;

  @override
  Widget build(BuildContext context) {
    if (isRunning) {
      return FluxerButton.secondary(
        isSquare: true,
        size: FluxerButtonSize.small,
        icon: PhosphorIconsFill.stop,
        semanticLabel: actionLabel,
        onPressed: canInteract ? () => unawaited(onStop()) : null,
      );
    }

    return FluxerButton.primary(
      isSquare: true,
      size: FluxerButtonSize.small,
      icon: PhosphorIconsFill.play,
      semanticLabel: actionLabel,
      onPressedAsync: canInteract ? onStart : null,
    );
  }
}
