import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/details_row.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class CallPrivacyCard extends StatelessWidget {
  const CallPrivacyCard({
    required this.privacy,
    required this.onOpen,
    super.key,
  });

  final CallPrivacy privacy;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isEncrypted = privacy.isEncrypted;
    final int total = privacy.people.length;
    final int verified = privacy.people
        .where((PersonPrivacy person) => person.isVerified)
        .length;
    final bool showsPeople = isEncrypted && total > 0;
    return CallDetailsCard(
      title: l10n.voiceDetailsPrivacy,
      isList: true,
      children: <Widget>[
        CallDetailsRow(
          icon: showsPeople && verified == total
              ? PhosphorIconsFill.shieldCheck
              : PhosphorIconsFill.lockSimple,
          label: isEncrypted
              ? l10n.voicePrivacyEncrypted
              : l10n.voicePrivacySettingUp,
          detail: privacy.isAlone
              ? l10n.voicePrivacyAlone
              : showsPeople
              ? l10n.voiceDetailsVerified(verified, total)
              : null,
          tone: isEncrypted ? DetailsRowTone.good : DetailsRowTone.neutral,
          onTap: onOpen,
        ),
      ],
    );
  }
}
