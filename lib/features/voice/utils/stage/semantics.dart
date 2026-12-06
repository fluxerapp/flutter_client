import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_semantics_label.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/gateway.dart';

String stageNameWithSelf(
  FluxerLocalizations l10n,
  String name, {
  required bool isSelf,
}) => isSelf ? '$name, ${l10n.stageA11yYou}' : name;

String stageSpeakerSemanticsLabel(
  FluxerLocalizations l10n, {
  required String name,
  required VoiceState voice,
  required bool moderator,
  required bool isSelf,
}) {
  return <String>[
    voiceParticipantSemanticsLabel(
      l10n: l10n,
      display: l10n.stageSpeakerTileLabel(name),
      voice: voice,
      speaking: false,
      isSelf: isSelf,
    ),
    if (moderator) l10n.stageModerator,
  ].join(', ');
}

String stageAudienceSemanticsLabel(
  FluxerLocalizations l10n, {
  required String name,
  required StageRole role,
  required bool isSelf,
}) {
  final String display = stageNameWithSelf(l10n, name, isSelf: isSelf);
  return switch (role) {
    StageRole.requesting => l10n.stageAudienceHandLabel(display),
    StageRole.invited => l10n.stageAudienceInvitedLabel(display),
    _ => display,
  };
}
