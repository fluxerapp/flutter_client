import 'package:flutter/foundation.dart';

@immutable
class StagePermissions {
  const StagePermissions({
    required this.canModerate,
    required this.canManageSpeakers,
    required this.canRequestToSpeak,
    required this.canMoveMembers,
    required this.canMentionEveryone,
    required this.canConnect,
    required this.canStream,
  });

  static const StagePermissions none = StagePermissions(
    canModerate: false,
    canManageSpeakers: false,
    canRequestToSpeak: false,
    canMoveMembers: false,
    canMentionEveryone: false,
    canConnect: true,
    canStream: false,
  );

  final bool canModerate;
  final bool canManageSpeakers;
  final bool canRequestToSpeak;
  final bool canMoveMembers;
  final bool canMentionEveryone;
  final bool canConnect;
  final bool canStream;

  bool get handlesRequests => canModerate || canManageSpeakers;

  bool get canRaiseHand => canRequestToSpeak && !canManageSpeakers;

  bool get canEndForEveryone => canModerate && canMoveMembers;

  @override
  bool operator ==(Object other) =>
      other is StagePermissions &&
      other.canModerate == canModerate &&
      other.canManageSpeakers == canManageSpeakers &&
      other.canRequestToSpeak == canRequestToSpeak &&
      other.canMoveMembers == canMoveMembers &&
      other.canMentionEveryone == canMentionEveryone &&
      other.canConnect == canConnect &&
      other.canStream == canStream;

  @override
  int get hashCode => Object.hash(
    canModerate,
    canManageSpeakers,
    canRequestToSpeak,
    canMoveMembers,
    canMentionEveryone,
    canConnect,
    canStream,
  );
}
