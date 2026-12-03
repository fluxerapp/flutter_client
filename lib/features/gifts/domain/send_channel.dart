class GiftSendChannel {
  const GiftSendChannel({
    required this.id,
    required this.name,
    required this.isDm,
    required this.isGroupDm,
    required this.canPost,
    this.guildId,
    this.recipientId,
    this.recipientName,
    this.memberIds = const <String>[],
  });

  final String id;
  final String name;
  final bool isDm;
  final bool isGroupDm;
  final bool canPost;
  final String? guildId;
  final String? recipientId;
  final String? recipientName;
  final List<String> memberIds;

  bool get isPrivate => isDm || isGroupDm;
}
