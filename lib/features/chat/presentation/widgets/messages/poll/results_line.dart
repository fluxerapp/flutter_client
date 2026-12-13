import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/info_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class PollResultsLine extends StatelessWidget {
  const PollResultsLine({
    required this.afterEnd,
    required this.color,
    super.key,
  });

  final bool afterEnd;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return PollInfoLine(
      icon: PhosphorIconsFill.chartBar,
      text: afterEnd ? l10n.pollResultsAfterEnd : l10n.pollResultsAfterVoting,
      color: color,
    );
  }
}
