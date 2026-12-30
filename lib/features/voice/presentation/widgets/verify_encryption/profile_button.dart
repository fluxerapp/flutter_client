import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/verify_encryption/modal.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VerifyEncryptionProfileButton extends ConsumerWidget {
  const VerifyEncryptionProfileButton({
    required this.userId,
    required this.displayName,
    required this.onOpen,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final String userId;
  final String displayName;
  final VoidCallback onOpen;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final PersonPrivacy? person = ref.watch(
      callPrivacyProvider.select(
        (CallPrivacy? privacy) => privacy?.person(userId),
      ),
    );
    if (person == null) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: padding,
      child: SizedBox(
        width: double.infinity,
        child: FluxerButton.secondary(
          label: FluxerLocalizations.of(context).voiceVerifyEncryption,
          icon: PhosphorIconsFill.shieldCheck,
          size: FluxerButtonSize.small,
          onPressed: () {
            final BuildContext host = Navigator.of(
              context,
              rootNavigator: true,
            ).context;
            onOpen();
            unawaited(
              showVerifyEncryption(
                host,
                person: person,
                displayName: displayName,
              ),
            );
          },
        ),
      ),
    );
  }
}
