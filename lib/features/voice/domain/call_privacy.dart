import 'package:flutter/foundation.dart';

enum StreamPrivacyState { code, securing, notWatched, noViewers }

@immutable
class StreamPrivacy {
  const StreamPrivacy({
    required this.connectionId,
    required this.userId,
    required this.state,
    this.code,
  });

  final String connectionId;
  final String userId;
  final StreamPrivacyState state;
  final String? code;

  @override
  bool operator ==(Object other) =>
      other is StreamPrivacy &&
      other.connectionId == connectionId &&
      other.userId == userId &&
      other.state == state &&
      other.code == code;

  @override
  int get hashCode => Object.hash(connectionId, userId, state, code);
}

@immutable
class PersonPrivacy {
  const PersonPrivacy({
    required this.connectionId,
    required this.userId,
    required this.publicKey,
    this.isVerified = false,
  });

  final String connectionId;
  final String userId;
  final String publicKey;
  final bool isVerified;

  @override
  bool operator ==(Object other) =>
      other is PersonPrivacy &&
      other.connectionId == connectionId &&
      other.userId == userId &&
      other.publicKey == publicKey &&
      other.isVerified == isVerified;

  @override
  int get hashCode => Object.hash(connectionId, userId, publicKey, isVerified);
}

@immutable
class CallPrivacy {
  const CallPrivacy({
    this.code,
    this.isAlone = false,
    this.streams = const <StreamPrivacy>[],
    this.people = const <PersonPrivacy>[],
    this.sharesPreviews = false,
    this.onlyThisCall = false,
  });

  final String? code;
  final bool isAlone;
  final List<StreamPrivacy> streams;
  final List<PersonPrivacy> people;
  final bool sharesPreviews;
  final bool onlyThisCall;

  bool get isEncrypted => isAlone || code != null;

  PersonPrivacy? person(String userId, {String? connectionId}) => people
      .where(
        (PersonPrivacy person) =>
            person.userId == userId &&
            (connectionId == null || person.connectionId == connectionId),
      )
      .firstOrNull;

  @override
  bool operator ==(Object other) =>
      other is CallPrivacy &&
      other.code == code &&
      other.isAlone == isAlone &&
      listEquals(other.streams, streams) &&
      listEquals(other.people, people) &&
      other.sharesPreviews == sharesPreviews &&
      other.onlyThisCall == onlyThisCall;

  @override
  int get hashCode => Object.hash(
    code,
    isAlone,
    Object.hashAll(streams),
    Object.hashAll(people),
    sharesPreviews,
    onlyThisCall,
  );
}
