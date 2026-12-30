import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/steady_swap.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/verification_code_provider.dart';
import 'package:fluxer_app/features/voice/providers/verified_people_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VerifyEncryptionMarkButton extends ConsumerWidget {
  const VerifyEncryptionMarkButton({
    required this.userId,
    required this.connectionId,
    required this.hasFailed,
    super.key,
  });

  final String userId;
  final String connectionId;
  final ValueNotifier<bool> hasFailed;

  Future<void> _mark(WidgetRef ref, String publicKey) async {
    hasFailed.value = false;
    try {
      await ref
          .read(verifiedPeopleProvider.notifier)
          .verify(userId: userId, publicKey: publicKey);
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[Voice] Could not save a verification',
        error,
        stackTrace,
      );
      hasFailed.value = true;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool hasCode =
        ref
            .watch(
              verificationCodeProvider(
                userId: userId,
                connectionId: connectionId,
              ),
            )
            .value !=
        null;
    final PersonPrivacy? person = ref.watch(
      callPrivacyProvider.select(
        (CallPrivacy? privacy) =>
            privacy?.person(userId, connectionId: connectionId),
      ),
    );
    return SteadySwap(
      showsSecond: person?.isVerified ?? false,
      first: FluxerButton.primary(
        label: l10n.voiceVerifyMark,
        onPressedAsync: hasCode && person != null
            ? () => _mark(ref, person.publicKey)
            : null,
      ),
      second: FluxerButton.primary(
        label: l10n.voiceVerified,
        icon: PhosphorIconsBold.check,
      ),
    );
  }
}
