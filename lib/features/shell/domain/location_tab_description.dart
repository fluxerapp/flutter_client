import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';

enum LocationTabPage {
  friends,
  favorites,
  explore,
  bookmarks,
  mentions,
  notifications,
  you,
  unknown,
}

sealed class LocationTabDescription {
  const LocationTabDescription();
}

class LocationTabPageDescription extends LocationTabDescription {
  const LocationTabPageDescription(this.page);

  final LocationTabPage page;
}

class LocationTabChannelDescription extends LocationTabDescription {
  const LocationTabChannelDescription({required this.name, required this.type});

  final String name;
  final ChannelType type;
}

class LocationTabDmDescription extends LocationTabDescription {
  const LocationTabDmDescription(this.conversation);

  final DmConversation conversation;
}

class LocationTabGuildDescription extends LocationTabDescription {
  const LocationTabGuildDescription(this.guild);

  final Guild guild;
}
