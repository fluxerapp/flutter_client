import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String navigationItemSemanticLabel({
  required FluxerLocalizations l10n,
  required String name,
  List<String?> details = const <String?>[],
  bool hasUnread = false,
  int mentionCount = 0,
  bool isMuted = false,
}) {
  final List<String> parts = <String>[
    name,
    for (final String? detail in details)
      if (detail != null && detail.isNotEmpty) detail,
  ];
  if (mentionCount > 0) {
    parts.add(l10n.guildNavbarGuildMentions(mentionCount));
  } else if (hasUnread) {
    parts.add(l10n.guildNavbarGuildUnread);
  }
  if (isMuted) {
    parts.add(l10n.navigationItemMuted);
  }
  return parts.join(', ');
}
