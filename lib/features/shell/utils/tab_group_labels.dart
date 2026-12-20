import 'package:fluxer_app/features/shell/domain/tab_group.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String tabGroupName(TabGroup group, FluxerLocalizations l10n) =>
    group.name.isEmpty ? l10n.tabsGroupUnnamed : group.name;

String tabGroupSemanticLabel(
  TabGroup group,
  FluxerLocalizations l10n, {
  required int count,
  required int mentions,
  required bool unread,
}) {
  final String label = l10n.tabsGroupLabel(tabGroupName(group, l10n), count);
  return mentions > 0
      ? l10n.tabsWithMentions(label, mentions)
      : unread
      ? l10n.tabsWithUnread(label)
      : label;
}

String tabGroupColorLabel(TabGroupColor color, FluxerLocalizations l10n) =>
    switch (color) {
      TabGroupColor.grey => l10n.tabsGroupColorGrey,
      TabGroupColor.blue => l10n.tabsGroupColorBlue,
      TabGroupColor.teal => l10n.tabsGroupColorTeal,
      TabGroupColor.green => l10n.tabsGroupColorGreen,
      TabGroupColor.yellow => l10n.tabsGroupColorYellow,
      TabGroupColor.orange => l10n.tabsGroupColorOrange,
      TabGroupColor.red => l10n.tabsGroupColorRed,
      TabGroupColor.pink => l10n.tabsGroupColorPink,
      TabGroupColor.purple => l10n.tabsGroupColorPurple,
    };
