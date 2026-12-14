typedef ChannelIdResolver = String? Function(String channelName);
typedef UserIdResolver = String? Function(String tag);

class SearchParseContext {
  const SearchParseContext({
    this.currentUserId,
    this.resolveChannelByName,
    this.resolveUserByTag,
    this.firstDayOfWeek = DateTime.monday,
  });

  final String? currentUserId;
  final int firstDayOfWeek;
  final ChannelIdResolver? resolveChannelByName;
  final UserIdResolver? resolveUserByTag;
}
