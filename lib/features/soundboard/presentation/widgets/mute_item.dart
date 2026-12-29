import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/soundboard/providers/listener_prefs_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/muted_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Widget soundboardMuteItem(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required String userId,
}) {
  final bool muted = ref.watch(soundboardMutedProvider(userId));
  return FluxerMenuCheckboxItem(
    label: l10n.soundboardMuteUser,
    isChecked: muted,
    onPressed: () => unawaited(
      ref
          .read(soundboardListenerPrefsProvider.notifier)
          .setMuted(userId, muted: !muted),
    ),
  );
}
