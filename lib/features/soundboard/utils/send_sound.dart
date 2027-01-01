import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/services/actions.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> sendSound(
  BuildContext context,
  WidgetRef ref,
  SoundboardSound sound,
) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final Toast toasts = ref.read(toastProvider.notifier);
  void fail(String message) => toasts.show(
    FluxerToast(message: message, variant: FluxerToastVariant.danger),
  );
  try {
    await ref.read(soundboardActionsProvider).send(sound);
  } on SoundCallBusyException catch (error) {
    fail(
      l10n.soundboardCallBusy(
        math.max(1, (error.retryAfter.inMilliseconds / 1000).ceil()),
      ),
    );
  } on Object catch (error) {
    talker.warning('[Soundboard] Could not send sound ${sound.id}: $error');
    fail(l10n.soundboardSendFailed);
  }
}
