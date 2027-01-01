import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/verify_encryption/modal.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

Widget? voiceVerificationItem(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required BuildContext hostContext,
  required VoidCallback close,
  required String userId,
  required String? connectionId,
  required String displayName,
}) {
  final PersonPrivacy? person = ref.watch(
    callPrivacyProvider.select(
      (CallPrivacy? privacy) =>
          privacy?.person(userId, connectionId: connectionId),
    ),
  );
  if (person == null) {
    return null;
  }
  return FluxerMenuItem(
    label: l10n.voiceVerifyEncryption,
    icon: PhosphorIconsFill.shieldCheck,
    onPressed: () {
      close();
      if (hostContext.mounted) {
        unawaited(
          showVerifyEncryption(
            hostContext,
            person: person,
            displayName: displayName,
          ),
        );
      }
    },
  );
}
