import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/role_option.dart';
import 'package:fluxer_app/features/voice/utils/people_names.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetRolePicker extends StatelessWidget {
  const VoiceJoinSheetRolePicker({
    required this.asSpeaker,
    required this.speakerNames,
    required this.listeners,
    required this.onChanged,
    super.key,
  });

  final bool asSpeaker;
  final List<String> speakerNames;
  final int listeners;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.stageJoinSheetRole,
      child: FluxerMenuGroup(
        children: <Widget>[
          VoiceJoinSheetRoleOption(
            title: l10n.stageRoleSpeaker,
            subtitle: speakerNames.isEmpty
                ? l10n.stageJoinSheetSpeakerFirst
                : l10n.stageJoinSheetSpeakerWith(
                    joinedPeopleNames(l10n, speakerNames),
                  ),
            selected: asSpeaker,
            onPressed: () => onChanged(true),
          ),
          VoiceJoinSheetRoleOption(
            title: l10n.stageJoinSheetAudience,
            subtitle: l10n.stageJoinSheetAudienceWith(listeners),
            selected: !asSpeaker,
            onPressed: () => onChanged(false),
          ),
        ],
      ),
    );
  }
}
