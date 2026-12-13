import 'package:fluxer_app/features/ui/toggle_switch/fluxer_toggle_switch.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class AnonymousVotesSwitch extends StatelessWidget {
  const AnonymousVotesSwitch({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerToggleSwitch(
      value: value,
      label: l10n.channelSettingsModeratorsSeeAnonymousVotes,
      description: l10n.channelSettingsModeratorsSeeAnonymousVotesDescription,
      onChanged: onChanged,
    );
  }
}
