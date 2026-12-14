class DestinationUserCandidate {
  const DestinationUserCandidate({
    required this.id,
    required this.username,
    this.friendAlias,
    this.globalName,
    this.nicknames = const <String>[],
  });

  final String id;
  final String username;
  final String? friendAlias;
  final String? globalName;
  final List<String> nicknames;
}
