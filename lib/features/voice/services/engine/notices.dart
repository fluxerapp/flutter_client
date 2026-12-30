import 'dart:async';

import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/share_ended_modal.dart';
import 'package:fluxer_app/features/voice/providers/call_notices_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class EngineNotices {
  EngineNotices(this._ref);

  final Ref _ref;
  EngineVideoEncoder? _encoder;

  FluxerLocalizations get _l10n => _ref.read(appLocalizationsProvider);

  CallNoticesNotifier get _notices => _ref.read(callNoticesProvider.notifier);

  void _showError(String message) => _ref
      .read(toastProvider.notifier)
      .show(FluxerToast(message: message, variant: FluxerToastVariant.danger));

  void onShareEnded(EngineShareEnd end) {
    _notices.dismissSoftwareEncoder();
    switch (end) {
      case EngineShareEnd.sourceEnded:
        final BuildContext? context = rootNavigatorKey.currentContext;
        if (!isFluxerNativeMobileOs && context != null) {
          unawaited(showShareEndedModal(context));
        }
      case EngineShareEnd.encodeFailed:
        _showError(
          isFluxerNativeMobileOs
              ? _l10n.voiceShareEndedEncodeFailedPhone
              : _l10n.voiceShareEndedEncodeFailed,
        );
      case EngineShareEnd.callFull:
        _showError(_l10n.voiceShareEndedCallFull);
      case EngineShareEnd.overLimit:
        _notices.showQuality(EngineQualityNotice.overLimit);
      case EngineShareEnd.notSecured:
        _showError(_l10n.voiceShareEndedNotSecured);
      case EngineShareEnd.failed:
        _showError(_l10n.voiceShareEndedFailed);
    }
  }

  void onWatchFailed({required bool secured}) =>
      _showError(secured ? _l10n.voiceWatchFailed : _l10n.voiceWatchNotSecured);

  void onCameraEncodeFailed() => _showError(
    isFluxerNativeMobileOs
        ? _l10n.voiceCameraEncodeFailedPhone
        : _l10n.voiceCameraEncodeFailed,
  );

  void onQuality(EngineQualityNotice notice) => _notices.showQuality(notice);

  void followScreenEncoder(EngineStreams streams) {
    final EngineVideoEncoder? encoder = streams.screenEncoder;
    if (encoder == _encoder) {
      return;
    }
    _encoder = encoder;
    if (encoder != null &&
        streams.fellBackToSoftware &&
        _ref.read(voiceSettingsProvider).warnAboutSoftwareEncoder) {
      _notices.showSoftwareEncoder(encoder.codec);
    } else {
      _notices.dismissSoftwareEncoder();
    }
  }

  void onCallEnded() {
    _encoder = null;
    _notices.clear();
  }
}
