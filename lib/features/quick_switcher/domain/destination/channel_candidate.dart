class DestinationChannelCandidate {
  const DestinationChannelCandidate({
    required this.id,
    required this.name,
    required this.isVoice,
    this.guildId,
    this.guildName,
    this.parentName,
    this.hasFrecency = false,
    this.canAccess = true,
  });

  final String id;
  final String name;
  final bool isVoice;
  final String? guildId;
  final String? guildName;
  final String? parentName;
  final bool hasFrecency;
  final bool canAccess;
}
