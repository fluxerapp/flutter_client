class SearchUserCandidate {
  const SearchUserCandidate({
    required this.id,
    required this.username,
    required this.tag,
    required this.displayName,
    this.avatar,
    this.avatarColor,
  });

  final String id;
  final String username;
  final String tag;
  final String displayName;
  final String? avatar;
  final int? avatarColor;
}
