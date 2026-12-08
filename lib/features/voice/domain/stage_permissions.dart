import 'package:flutter/foundation.dart';

@immutable
class StagePermissions {
  const StagePermissions({
    required this.canModerate,
    required this.canManageSpeakers,
    required this.canRequestToSpeak,
    required this.canMentionEveryone,
    required this.canConnect,
    required this.canStream,
    this.canEditRequestAccess = false,
  });

  static const StagePermissions none = StagePermissions(
    canModerate: false,
    canManageSpeakers: false,
    canRequestToSpeak: false,
    canMentionEveryone: false,
    canConnect: true,
    canStream: false,
  );

  final bool canModerate;
  final bool canManageSpeakers;
  final bool canRequestToSpeak;
  final bool canMentionEveryone;
  final bool canConnect;
  final bool canStream;
  final bool canEditRequestAccess;

  bool get handlesRequests => canModerate || canManageSpeakers;

  @override
  bool operator ==(Object other) =>
      other is StagePermissions &&
      other.canModerate == canModerate &&
      other.canManageSpeakers == canManageSpeakers &&
      other.canRequestToSpeak == canRequestToSpeak &&
      other.canMentionEveryone == canMentionEveryone &&
      other.canConnect == canConnect &&
      other.canStream == canStream &&
      other.canEditRequestAccess == canEditRequestAccess;

  @override
  int get hashCode => Object.hash(
    canModerate,
    canManageSpeakers,
    canRequestToSpeak,
    canMentionEveryone,
    canConnect,
    canStream,
    canEditRequestAccess,
  );
}
