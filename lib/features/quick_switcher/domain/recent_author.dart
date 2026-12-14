class RecentAuthor {
  const RecentAuthor({
    required this.userId,
    required this.name,
    this.avatar,
    this.avatarColor,
  });

  final String userId;
  final String name;
  final String? avatar;
  final int? avatarColor;
}
