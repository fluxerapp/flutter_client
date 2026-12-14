import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/sheet/friend_row.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/sheet/friends_empty_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';

class QuickSwitcherFriendsList extends ConsumerWidget {
  const QuickSwitcherFriendsList({
    required this.searchQuery,
    required this.onNavigatedAway,
    required this.scrollController,
    super.key,
  });

  final String searchQuery;
  final VoidCallback onNavigatedAway;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = FluxerLocalizations.of(context);
    final friends = ref
        .watch(dmViewModelProvider)
        .friendsList
        .where((Friend f) => f.friendStatus == FriendStatus.accepted)
        .toList();
    final String query = searchQuery.trim().toLowerCase();
    final List<Friend> filtered = query.isEmpty
        ? friends
        : friends
              .where((Friend friend) => _matchesFriend(friend, query))
              .toList();
    if (friends.isEmpty) {
      return _buildScrollableEmpty(
        context,
        title: l10n.quickSwitcherFriendsEmptyTitle,
        hint: l10n.quickSwitcherFriendsEmptyHint,
      );
    }
    if (filtered.isEmpty) {
      return _buildScrollableEmpty(
        context,
        title: l10n.quickSwitcherFriendsNoMatchTitle,
        hint: l10n.quickSwitcherFriendsNoMatchHint,
      );
    }
    final Map<String, List<Friend>> groups = _groupFriends(filtered);
    final List<String> letters = groups.keys.toList()..sort();
    return ListView(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: FluxerBottomSheet.scrollViewPadding(
        context,
        padding: EdgeInsets.only(
          left: context.layout.s3,
          right: context.layout.s3,
        ),
      ),
      children: <Widget>[
        for (final String letter in letters) ...<Widget>[
          Padding(
            padding: EdgeInsets.only(bottom: context.layout.s1 + 2),
            child: Text(letter, style: context.textStyles.smallText),
          ),
          ...groups[letter]!.map(
            (Friend friend) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: QuickSwitcherFriendRow(
                friend: friend,
                onTap: () => unawaited(_openProfile(context, friend.id)),
              ),
            ),
          ),
          SizedBox(height: context.layout.s3),
        ],
      ],
    );
  }

  Future<void> _openProfile(BuildContext context, String userId) async {
    final GoRouteInformationProvider location = GoRouter.of(
      context,
    ).routeInformationProvider;
    bool navigated = false;
    void markNavigated() => navigated = true;
    location.addListener(markNavigated);
    try {
      await FluxerUserProfileSheet.show(context, userId: userId);
    } finally {
      location.removeListener(markNavigated);
    }
    if (navigated && context.mounted) {
      onNavigatedAway();
    }
  }

  bool _matchesFriend(Friend friend, String query) {
    final List<String> haystacks = <String>[
      friend.displayName,
      friend.username,
      if (friend.nickname != null) friend.nickname!,
    ];
    return haystacks.any((String value) => value.toLowerCase().contains(query));
  }

  Widget _buildScrollableEmpty(
    BuildContext context, {
    required String title,
    required String hint,
  }) {
    return ListView(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: context.layout.s8),
      children: <Widget>[
        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.25,
          child: QuickSwitcherFriendsEmptyState(title: title, hint: hint),
        ),
      ],
    );
  }

  Map<String, List<Friend>> _groupFriends(List<Friend> friends) {
    final Map<String, List<Friend>> groups = <String, List<Friend>>{};
    for (final Friend friend in friends) {
      final String letter = friend.displayName.isNotEmpty
          ? friend.displayName[0].toUpperCase()
          : '#';
      groups.putIfAbsent(letter, () => <Friend>[]).add(friend);
    }
    for (final List<Friend> group in groups.values) {
      group.sort(
        (Friend a, Friend b) =>
            a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()),
      );
    }
    return groups;
  }
}
