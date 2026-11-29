import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/system_permissions/media_permission_error.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_kind.dart';
import 'package:fluxer_app/core/system_permissions/system_permission_service.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/system_permissions/media_permission_blocked_modal.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/services/voice_settings_applicator.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:livekit_client/livekit_client.dart';

const double _kPreviewAspectRatio = 16 / 9;

Future<void> showCameraPreviewModal(BuildContext context) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerModal.show<void>(
    context,
    title: l10n.voiceMenuPreviewCamera,
    size: FluxerModalSize.medium,
    builder: (BuildContext _, VoidCallback _) => const CameraPreviewBody(),
  );
}

class CameraPreviewBody extends ConsumerStatefulWidget {
  const CameraPreviewBody({super.key});

  @override
  ConsumerState<CameraPreviewBody> createState() => _CameraPreviewBodyState();
}

class _CameraPreviewBodyState extends ConsumerState<CameraPreviewBody> {
  LocalVideoTrack? _track;
  bool _failed = false;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    ref.listenManual<String>(
      voiceSettingsProvider.select((VoiceSettingsState s) => s.videoDeviceId),
      (String? _, String _) => unawaited(_start()),
    );
    unawaited(_start());
  }

  @override
  void dispose() {
    _generation++;
    final LocalVideoTrack? track = _track;
    _track = null;
    unawaited(track?.dispose());
    super.dispose();
  }

  Future<void> _start() async {
    final int generation = ++_generation;
    final LocalVideoTrack? previous = _track;
    _track = null;
    if (mounted) {
      setState(() => _failed = false);
    }
    await previous?.dispose();
    final bool granted = await ensureSystemPermission(
      context.mounted ? context : null,
      SystemPermissionKind.camera,
    );
    if (!granted || !mounted || generation != _generation) {
      if (mounted && generation == _generation) {
        setState(() => _failed = true);
      }
      return;
    }
    try {
      final CameraCaptureOptions options = ref
          .read(voiceSettingsApplicatorProvider)
          .buildCameraCaptureOptions(ref.read(voiceSettingsProvider));
      final LocalVideoTrack track = await LocalVideoTrack.createCameraTrack(
        options,
      );
      if (!mounted || generation != _generation) {
        await track.dispose();
        return;
      }
      await track.start();
      setState(() => _track = track);
    } on Object catch (error, stackTrace) {
      talker.warning('Camera preview failed', error, stackTrace);
      if (isMediaPermissionDeniedError(error)) {
        unawaited(
          handleMediaPermissionBlocked(MediaPermissionBlockedKind.camera),
        );
      }
      if (mounted && generation == _generation) {
        setState(() => _failed = true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bool mirror = ref.watch(
      voiceSettingsProvider.select(
        (VoiceSettingsState s) => s.shouldMirrorOwnCamera,
      ),
    );
    final LocalVideoTrack? track = _track;
    final Widget content;
    if (track != null) {
      content = VideoTrackRenderer(
        track,
        fit: VideoViewFit.cover,
        mirrorMode: mirror
            ? VideoViewMirrorMode.mirror
            : VideoViewMirrorMode.off,
      );
    } else if (_failed) {
      content = Center(
        child: PhosphorIcon(
          PhosphorIconsFill.videoCameraSlash,
          size: 40,
          color: colors.textTertiary,
        ),
      );
    } else {
      content = const Center(child: FluxerLoadingSpinner());
    }
    return ClipRRect(
      borderRadius: context.layout.radiusLg,
      child: AspectRatio(
        aspectRatio: _kPreviewAspectRatio,
        child: ColoredBox(color: colors.backgroundTertiary, child: content),
      ),
    );
  }
}
