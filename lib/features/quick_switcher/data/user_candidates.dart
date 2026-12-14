import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/recent_author.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';
import 'package:fluxer_app/shared/utils/user_tag.dart';

QuickSwitcherUserCandidate dmUserCandidate(
  DmConversation convo, {
  required String title,
  String? friendAlias,
  bool isFriend = false,
}) {
  final String username = convo.recipientUsername ?? convo.recipientName;
  return QuickSwitcherUserCandidate(
    id: convo.recipientId,
    title: title,
    subtitle: username,
    userId: convo.recipientId,
    dmChannelId: convo.id,
    avatar: convo.recipientAvatar,
    username: username,
    globalName: convo.recipientUsername == null ? null : convo.recipientName,
    friendAlias: friendAlias,
    isFriend: isFriend,
  );
}

QuickSwitcherUserCandidate friendUserCandidate(
  Friend friend, {
  String? dmChannelId,
  bool uniqueUsernames = false,
}) {
  final String title = friend.nickname ?? friend.displayName;
  final String subtitle = formatUserTag(
    friend.username,
    friend.discriminator,
    uniqueUsernames: uniqueUsernames,
  );
  return QuickSwitcherUserCandidate(
    id: friend.id,
    title: title,
    subtitle: subtitle,
    userId: friend.id,
    dmChannelId: dmChannelId,
    avatar: friend.avatar,
    avatarColor: friend.avatarColor,
    username: friend.username,
    globalName: friend.globalName,
    friendAlias: friend.nickname,
    isFriend: friend.friendStatus == FriendStatus.accepted,
  );
}

QuickSwitcherUserCandidate memberUserCandidate(
  Member member, {
  String? friendNickname,
}) {
  final String memberName = resolveDisplayName(
    guildNickname: member.nickname,
    friendNickname: friendNickname,
    globalName: member.globalName,
    username: member.username,
  );
  return QuickSwitcherUserCandidate(
    id: member.id,
    title: memberName,
    subtitle: member.username,
    userId: member.id,
    avatar: member.avatar,
    avatarColor: member.avatarColor,
    username: member.username,
    globalName: member.globalName,
    friendAlias: friendNickname,
    nicknames: <String>[?member.nickname],
  );
}

QuickSwitcherUserCandidate? recentAuthorCandidate(
  RecentAuthor author, {
  QuickSwitcherUserCandidate? existing,
  Member? member,
  String? friendNickname,
}) {
  if (existing != null) {
    return existing;
  }
  if (member != null) {
    return memberUserCandidate(member, friendNickname: friendNickname);
  }
  if (author.name.isEmpty) {
    return null;
  }
  return QuickSwitcherUserCandidate(
    id: author.userId,
    title: friendNickname ?? author.name,
    userId: author.userId,
    avatar: author.avatar,
    avatarColor: author.avatarColor,
    username: author.name,
    friendAlias: friendNickname,
  );
}

List<QuickSwitcherUserCandidate> mergeMemberSearchCandidates({
  required List<QuickSwitcherUserCandidate> baseCandidates,
  required List<Member> memberSearchResults,
  required String? currentUserId,
  Map<String, String?> friendNicknameById = const <String, String?>{},
}) {
  if (memberSearchResults.isEmpty) {
    return baseCandidates;
  }
  final Map<String, QuickSwitcherUserCandidate> candidateMap =
      <String, QuickSwitcherUserCandidate>{
        for (final QuickSwitcherUserCandidate candidate in baseCandidates)
          candidate.userId: candidate,
      };
  for (final Member member in memberSearchResults) {
    if (member.id == currentUserId) {
      continue;
    }
    candidateMap.putIfAbsent(
      member.id,
      () => memberUserCandidate(
        member,
        friendNickname: friendNicknameById[member.id],
      ),
    );
  }
  return candidateMap.values.toList();
}
