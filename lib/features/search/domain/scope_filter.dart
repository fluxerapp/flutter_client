enum MessageSearchScopeFilter {
  current('current'),
  openDms('open_dms'),
  allDms('all_dms'),
  allGuilds('all_guilds'),
  all('all'),
  openDmsAndAllGuilds('open_dms_and_all_guilds');

  const MessageSearchScopeFilter(this.token);

  final String token;

  static MessageSearchScopeFilter? fromToken(String value) {
    final String normalized = value.trim().toLowerCase();
    for (final MessageSearchScopeFilter scope in values) {
      if (scope.token == normalized) {
        return scope;
      }
    }
    return null;
  }

  bool isAvailable({required bool isGuildChannel}) =>
      isGuildChannel || this != allGuilds;
}

List<MessageSearchScopeFilter> searchScopeOptions({
  required bool isGuildChannel,
}) {
  if (isGuildChannel) {
    return const <MessageSearchScopeFilter>[
      MessageSearchScopeFilter.current,
      MessageSearchScopeFilter.allGuilds,
      MessageSearchScopeFilter.allDms,
      MessageSearchScopeFilter.openDms,
      MessageSearchScopeFilter.all,
      MessageSearchScopeFilter.openDmsAndAllGuilds,
    ];
  }
  return const <MessageSearchScopeFilter>[
    MessageSearchScopeFilter.current,
    MessageSearchScopeFilter.allDms,
    MessageSearchScopeFilter.openDms,
    MessageSearchScopeFilter.all,
    MessageSearchScopeFilter.openDmsAndAllGuilds,
  ];
}

MessageSearchScopeFilter resolveMessageSearchScope({
  required MessageSearchScopeFilter? parsedScope,
  required MessageSearchScopeFilter activeScope,
  required bool isGuildChannel,
}) {
  if (parsedScope != null &&
      parsedScope.isAvailable(isGuildChannel: isGuildChannel)) {
    return parsedScope;
  }
  if (activeScope.isAvailable(isGuildChannel: isGuildChannel)) {
    return activeScope;
  }
  return MessageSearchScopeFilter.current;
}

bool shouldShowGuildMetaForSearchScope(MessageSearchScopeFilter scope) =>
    switch (scope) {
      MessageSearchScopeFilter.allGuilds ||
      MessageSearchScopeFilter.all ||
      MessageSearchScopeFilter.openDmsAndAllGuilds => true,
      _ => false,
    };
