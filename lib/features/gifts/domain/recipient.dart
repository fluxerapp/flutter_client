class GiftRecipient {
  const GiftRecipient({
    required this.id,
    required this.name,
    this.avatarUrl,
    this.avatarColor,
  });

  final String id;
  final String name;
  final String? avatarUrl;
  final int? avatarColor;
}
