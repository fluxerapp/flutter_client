enum QuickSwitcherQueryMode { user, textChannel, voiceChannel, guild }

enum QuickSwitcherUserQueryVariant { community, allUsers }

const String kQuickSwitcherAllUsersPrefix = '@@';

QuickSwitcherQueryMode? parseQuickSwitcherQueryMode(String query) {
  if (query.isEmpty) {
    return null;
  }
  return switch (query[0]) {
    '@' => QuickSwitcherQueryMode.user,
    '#' => QuickSwitcherQueryMode.textChannel,
    '!' => QuickSwitcherQueryMode.voiceChannel,
    '*' => QuickSwitcherQueryMode.guild,
    _ => null,
  };
}

QuickSwitcherUserQueryVariant quickSwitcherUserQueryVariant(String query) =>
    query.startsWith(kQuickSwitcherAllUsersPrefix)
    ? QuickSwitcherUserQueryVariant.allUsers
    : QuickSwitcherUserQueryVariant.community;

String quickSwitcherQueryModeSearch(String query) {
  if (query.startsWith(kQuickSwitcherAllUsersPrefix)) {
    return query.substring(kQuickSwitcherAllUsersPrefix.length).trim();
  }
  return query.isEmpty ? '' : query.substring(1).trim();
}
