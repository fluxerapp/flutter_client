import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String joinedPeopleNames(FluxerLocalizations l10n, List<String> names) {
  return switch (names) {
    <String>[] => '',
    [final String name] => name,
    [final String first, final String second] => l10n.stageTwoSpeakers(
      first,
      second,
    ),
    [final String first, final String second, final String third] =>
      l10n.voiceJoinSheetThreePeople(first, second, third),
    [final String first, final String second, ...] =>
      l10n.voiceJoinSheetPeopleAndOthers(first, second, names.length - 2),
  };
}
