class DestinationGroupDmCandidate {
  const DestinationGroupDmCandidate({
    required this.id,
    required this.name,
    this.memberFields = const <String>[],
  });

  final String id;
  final String name;
  final List<String> memberFields;
}
