import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String stageNotLiveSpeakingLine(FluxerLocalizations l10n, List<String> names) {
  return switch (names) {
    <String>[] => '',
    [final String name] => l10n.stageOneSpeaking(name),
    [final String first, final String second] => l10n.stageTwoSpeaking(
      first,
      second,
    ),
    [final String first, final String second, ...] => l10n.stageManySpeaking(
      first,
      second,
      names.length - 2,
    ),
  };
}

String stageSpeakerLine(FluxerLocalizations l10n, List<String> names) {
  if (names.isEmpty) {
    return l10n.stageNobodyOnStageLine;
  }
  return stageSpeakerNames(l10n, names);
}

String stageSpeakerNames(FluxerLocalizations l10n, List<String> names) {
  return switch (names) {
    <String>[] => '',
    [final String name] => name,
    [final String first, final String second] => l10n.stageTwoSpeakers(
      first,
      second,
    ),
    [final String name, ...] => l10n.stageSpeakerAndOthers(
      name,
      names.length - 1,
    ),
  };
}

String stagePrejoinSummary(FluxerLocalizations l10n, List<String> names) {
  return switch (names) {
    <String>[] => l10n.stageNobodySpeaking,
    [final String name] => l10n.stageCurrentlySpeaking(name),
    _ => l10n.stagePeopleSpeaking(names.length),
  };
}
