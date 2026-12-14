import 'package:fluxer_app/features/channels/domain/channel.dart';

class SearchChannelCandidate {
  const SearchChannelCandidate({
    required this.id,
    required this.name,
    required this.type,
    this.guildId,
  });

  final String id;
  final String name;
  final ChannelType type;
  final String? guildId;

  bool get isPrivate => guildId == null;
}
