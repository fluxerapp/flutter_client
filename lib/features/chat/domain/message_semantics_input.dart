import 'package:flutter/foundation.dart';

@immutable
class MessageSemanticsInput {
  const MessageSemanticsInput({
    required this.author,
    required this.timestamp,
    required this.userNames,
    required this.roleNames,
    required this.channelNames,
  });

  final String author;
  final String timestamp;
  final Map<String, String> userNames;
  final Map<String, String> roleNames;
  final Map<String, String> channelNames;

  @override
  bool operator ==(Object other) =>
      other is MessageSemanticsInput &&
      other.author == author &&
      other.timestamp == timestamp &&
      mapEquals(other.userNames, userNames) &&
      mapEquals(other.roleNames, roleNames) &&
      mapEquals(other.channelNames, channelNames);

  @override
  int get hashCode => Object.hash(
    author,
    timestamp,
    Object.hashAllUnordered(userNames.values),
    Object.hashAllUnordered(roleNames.values),
    Object.hashAllUnordered(channelNames.values),
  );
}
