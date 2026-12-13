import 'package:fluxer_app/features/chat/domain/poll_privacy.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/info_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PollPrivacyLine extends StatelessWidget {
  const PollPrivacyLine({
    required this.privacy,
    required this.groupDm,
    required this.smallGroupWarning,
    required this.color,
    this.lineHeight = 15,
    this.iconTop = 0.5,
    super.key,
  });

  final PollPrivacy privacy;
  final bool groupDm;
  final bool smallGroupWarning;
  final Color color;
  final double lineHeight;
  final double iconTop;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final (IconData icon, String text) = switch (privacy) {
      PollPrivacy.public => (PhosphorIconsFill.eye, l10n.pollPrivacyPublic),
      PollPrivacy.moderators => (
        PhosphorIconsFill.shieldCheck,
        l10n.pollPrivacyModerators,
      ),
      PollPrivacy.anonymous => (
        PhosphorIconsFill.eyeSlash,
        groupDm ? l10n.pollPrivacyAnonymousGroup : l10n.pollPrivacyAnonymous,
      ),
    };
    return PollInfoLine(
      icon: icon,
      text: text,
      color: color,
      fontSize: 12,
      lineHeight: lineHeight,
      iconSize: 14,
      iconTop: iconTop,
      iconTooltip: privacy == PollPrivacy.anonymous && smallGroupWarning
          ? l10n.pollPrivacySmallGroup
          : null,
    );
  }
}
