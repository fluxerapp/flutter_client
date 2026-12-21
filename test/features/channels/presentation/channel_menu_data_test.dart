import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/channel_menu_data.dart';
import 'package:fluxer_app/features/channels/utils/invite_capability.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/constants.dart';

import '../../../helpers/test_l10n.dart';

List<ChannelMenuAction> _flattenChannelMenuActions(
  List<ChannelMenuGroup> groups,
) {
  return <ChannelMenuAction>[
    for (final ChannelMenuGroup group in groups)
      for (final ChannelMenuEntry entry in group) entry.action,
  ];
}

List<String> _flattenChannelMenuLabels(List<ChannelMenuGroup> groups) {
  return <String>[
    for (final ChannelMenuGroup group in groups)
      for (final ChannelMenuEntry entry in group) entry.label,
  ];
}

bool _channelMenuEntryIsDanger(
  List<ChannelMenuGroup> groups,
  ChannelMenuAction action,
) {
  for (final ChannelMenuGroup group in groups) {
    for (final ChannelMenuEntry entry in group) {
      if (entry.action == action) {
        return entry.isDanger;
      }
    }
  }
  return false;
}

void main() {
  final FluxerLocalizations l10n = testL10n;

  const Guild guild = Guild(id: 'guild-1', name: 'Guild');
  final Channel textChannel = Channel(
    id: 'text-1',
    guildId: guild.id,
    name: 'general',
  );
  final Channel voiceChannel = Channel(
    id: 'voice-1',
    guildId: guild.id,
    name: 'voice',
    type: ChannelType.guildVoice,
  );
  final Channel linkChannel = Channel(
    id: 'link-1',
    guildId: guild.id,
    name: 'links',
    type: ChannelType.guildLink,
    url: 'https://example.com',
  );

  group('resolveChannelInviteCapability', () {
    test('allows invite with createInstantInvite permission', () {
      final ChannelInviteCapability capability = resolveChannelInviteCapability(
        permissionBits: PermissionBits.createInstantInvite,
        channel: textChannel,
        guildId: guild.id,
      );
      expect(capability.canInvite, isTrue);
      expect(capability.useVanityUrl, isFalse);
    });

    test(
      'allows invite with vanity URL when channel is visible to everyone',
      () {
        final ChannelInviteCapability capability =
            resolveChannelInviteCapability(
              permissionBits: PermissionBits.viewChannel,
              channel: textChannel,
              guildId: guild.id,
              vanityUrlCode: 'fluxer',
            );
        expect(capability.canInvite, isTrue);
        expect(capability.useVanityUrl, isTrue);
        expect(capability.vanityUrlCode, 'fluxer');
      },
    );

    test('denies invite without permission or vanity URL', () {
      final ChannelInviteCapability capability = resolveChannelInviteCapability(
        permissionBits: PermissionBits.viewChannel,
        channel: textChannel,
        guildId: guild.id,
      );
      expect(capability.canInvite, isFalse);
    });
  });

  group('resolveChannelMenuState', () {
    test('offers a new tab only for channels with a page to show', () {
      List<String> labels(Channel channel, {bool tabsShown = true}) =>
          _flattenChannelMenuLabels(
            buildChannelMenuGroups(
              state: resolveChannelMenuState(
                channel: channel,
                guild: guild,
                parentCategory: null,
                permissionBits: PermissionBits.viewChannel,
                hasUnread: true,
                showFavorites: false,
                isFavorite: false,
                matureAccess: MatureAccess.allowed,
                hasAgreedToMatureContent: false,
                isMuted: false,
                developerMode: false,
                voiceChannelJoinRequiresDoubleClick: false,
                tabsShown: tabsShown,
              ),
              l10n: l10n,
            ),
          );

      expect(labels(textChannel).take(2), <String>[
        l10n.dmMarkAsRead,
        l10n.tabsOpenInNew,
      ]);
      for (final List<String> entries in <List<String>>[
        labels(textChannel, tabsShown: false),
        labels(voiceChannel),
        labels(linkChannel),
      ]) {
        expect(entries, isNot(contains(l10n.tabsOpenInNew)));
      }
    });

    test('hides mark as read when channel is already read', () {
      final ChannelMenuState state = resolveChannelMenuState(
        channel: textChannel,
        guild: guild,
        parentCategory: null,
        permissionBits: PermissionBits.viewChannel,
        hasUnread: false,
        showFavorites: false,
        isFavorite: false,
        isMuted: false,
        developerMode: false,
        matureAccess: MatureAccess.allowed,
        hasAgreedToMatureContent: false,
        voiceChannelJoinRequiresDoubleClick: false,
      );
      expect(state.showMarkAsRead, isFalse);
    });

    test(
      'allows edit with updateRtcRegion on voice without manageChannels',
      () {
        final ChannelMenuState state = resolveChannelMenuState(
          channel: voiceChannel,
          guild: guild,
          parentCategory: null,
          permissionBits: PermissionBits.updateRtcRegion,
          hasUnread: false,
          showFavorites: false,
          isFavorite: false,
          isMuted: false,
          developerMode: false,
          matureAccess: MatureAccess.allowed,
          hasAgreedToMatureContent: false,
          voiceChannelJoinRequiresDoubleClick: false,
        );
        expect(state.showEditChannel, isTrue);
        expect(state.showDuplicateChannel, isFalse);
        expect(state.showOpenChat, isTrue);
      },
    );

    test('offers move to category only with manage channels', () {
      ChannelMenuState stateFor(int bits) => resolveChannelMenuState(
        channel: textChannel,
        guild: guild,
        parentCategory: null,
        permissionBits: bits,
        hasUnread: false,
        showFavorites: false,
        isFavorite: false,
        isMuted: false,
        developerMode: false,
        matureAccess: MatureAccess.allowed,
        hasAgreedToMatureContent: false,
        voiceChannelJoinRequiresDoubleClick: false,
      );
      final ChannelMenuState manager = stateFor(PermissionBits.manageChannels);
      expect(manager.showMoveToCategory, isTrue);
      final List<ChannelMenuGroup> groups = buildChannelMenuGroups(
        l10n: l10n,
        state: manager,
      );
      final List<ChannelMenuAction> actions = _flattenChannelMenuActions(
        groups,
      );
      expect(
        actions.indexOf(ChannelMenuAction.moveToCategory),
        actions.indexOf(ChannelMenuAction.editChannel) + 1,
      );
      expect(_flattenChannelMenuLabels(groups), contains('Move to category'));

      final ChannelMenuState member = stateFor(
        PermissionBits.viewChannel | PermissionBits.manageRoles,
      );
      expect(member.showMoveToCategory, isFalse);
      expect(
        _flattenChannelMenuActions(
          buildChannelMenuGroups(l10n: l10n, state: member),
        ),
        isNot(contains(ChannelMenuAction.moveToCategory)),
      );
    });

    test('blocks edit and duplicate for minors on NSFW channels', () {
      final Channel nsfwChannel = Channel(
        id: 'nsfw-1',
        guildId: guild.id,
        name: 'nsfw',
        nsfwOverride: true,
      );
      final ChannelMenuState state = resolveChannelMenuState(
        channel: nsfwChannel,
        guild: guild,
        parentCategory: null,
        permissionBits: PermissionBits.manageChannels,
        hasUnread: false,
        showFavorites: false,
        isFavorite: false,
        isMuted: false,
        developerMode: false,
        matureAccess: MatureAccess.minor,
        hasAgreedToMatureContent: false,
        voiceChannelJoinRequiresDoubleClick: false,
      );
      expect(state.showEditChannel, isFalse);
      expect(state.showDuplicateChannel, isFalse);
      expect(state.showDeleteChannel, isTrue);
    });

    test('hides open chat when voice join requires double click', () {
      final ChannelMenuState state = resolveChannelMenuState(
        channel: voiceChannel,
        guild: guild,
        parentCategory: null,
        permissionBits: PermissionBits.viewChannel,
        hasUnread: false,
        showFavorites: false,
        isFavorite: false,
        isMuted: false,
        developerMode: false,
        matureAccess: MatureAccess.allowed,
        hasAgreedToMatureContent: false,
        voiceChannelJoinRequiresDoubleClick: true,
      );
      expect(state.showOpenChat, isFalse);
    });
  });

  group('buildChannelMenuGroups', () {
    ChannelMenuState fullTextState({
      bool hasUnread = true,
      int? permissionBits,
    }) {
      return resolveChannelMenuState(
        channel: textChannel,
        guild: guild,
        parentCategory: null,
        permissionBits:
            permissionBits ??
            (PermissionBits.manageChannels |
                PermissionBits.createInstantInvite),
        hasUnread: hasUnread,
        showFavorites: true,
        isFavorite: false,
        isMuted: false,
        developerMode: true,
        matureAccess: MatureAccess.allowed,
        hasAgreedToMatureContent: true,
        voiceChannelJoinRequiresDoubleClick: false,
      );
    }

    test('omits mark as read when channel has no unread', () {
      final List<ChannelMenuGroup> groups = buildChannelMenuGroups(
        l10n: l10n,
        state: fullTextState(hasUnread: false),
      );
      final List<ChannelMenuAction> actions = _flattenChannelMenuActions(
        groups,
      );
      expect(actions, isNot(contains(ChannelMenuAction.markAsRead)));
    });

    test('includes notification settings for link channels without mute', () {
      final ChannelMenuState state = resolveChannelMenuState(
        channel: linkChannel,
        guild: guild,
        parentCategory: null,
        permissionBits: PermissionBits.viewChannel,
        hasUnread: false,
        showFavorites: false,
        isFavorite: false,
        isMuted: false,
        developerMode: false,
        matureAccess: MatureAccess.allowed,
        hasAgreedToMatureContent: false,
        voiceChannelJoinRequiresDoubleClick: false,
      );
      final List<ChannelMenuGroup> groups = buildChannelMenuGroups(
        l10n: l10n,
        state: state,
      );
      final List<ChannelMenuAction> actions = _flattenChannelMenuActions(
        groups,
      );
      final List<String> labels = _flattenChannelMenuLabels(groups);
      expect(actions, contains(ChannelMenuAction.notificationSettings));
      expect(actions, isNot(contains(ChannelMenuAction.mute)));
      expect(actions, contains(ChannelMenuAction.openLink));
      expect(actions, contains(ChannelMenuAction.copyRedirectLink));
      expect(actions, contains(ChannelMenuAction.copyLink));
      expect(labels, contains('Copy channel link'));
      expect(labels, contains('Copy redirect link'));
    });

    test('hides redirect link action on non-link channels', () {
      final ChannelMenuState state = resolveChannelMenuState(
        channel: textChannel,
        guild: guild,
        parentCategory: null,
        permissionBits: PermissionBits.viewChannel,
        hasUnread: false,
        showFavorites: false,
        isFavorite: false,
        isMuted: false,
        developerMode: false,
        matureAccess: MatureAccess.allowed,
        hasAgreedToMatureContent: false,
        voiceChannelJoinRequiresDoubleClick: false,
      );
      final List<ChannelMenuGroup> groups = buildChannelMenuGroups(
        l10n: l10n,
        state: state,
      );
      final List<ChannelMenuAction> actions = _flattenChannelMenuActions(
        groups,
      );
      final List<String> labels = _flattenChannelMenuLabels(groups);
      expect(actions, contains(ChannelMenuAction.copyLink));
      expect(actions, isNot(contains(ChannelMenuAction.copyRedirectLink)));
      expect(labels, contains('Copy link'));
      expect(labels, isNot(contains('Copy redirect link')));
    });

    test('orders destructive actions last and marks them danger', () {
      final List<ChannelMenuGroup> groups = buildChannelMenuGroups(
        l10n: l10n,
        state: fullTextState(),
      );
      final List<ChannelMenuAction> actions = _flattenChannelMenuActions(
        groups,
      );
      expect(actions.last, ChannelMenuAction.deleteMyMessages);
      expect(
        _channelMenuEntryIsDanger(groups, ChannelMenuAction.deleteChannel),
        isTrue,
      );
      expect(
        _channelMenuEntryIsDanger(groups, ChannelMenuAction.deleteMyMessages),
        isTrue,
      );
    });

    test('shows reset mature content only when previously agreed', () {
      final ChannelMenuState withoutAgreement = resolveChannelMenuState(
        channel: textChannel,
        guild: guild,
        parentCategory: null,
        permissionBits: PermissionBits.viewChannel,
        hasUnread: false,
        showFavorites: false,
        isFavorite: false,
        isMuted: false,
        developerMode: true,
        matureAccess: MatureAccess.allowed,
        hasAgreedToMatureContent: false,
        voiceChannelJoinRequiresDoubleClick: false,
      );
      final List<ChannelMenuGroup> withoutGroups = buildChannelMenuGroups(
        l10n: l10n,
        state: withoutAgreement,
      );
      expect(
        _flattenChannelMenuActions(withoutGroups),
        isNot(contains(ChannelMenuAction.resetMatureContentAgree)),
      );
      final ChannelMenuState withAgreement = resolveChannelMenuState(
        channel: textChannel,
        guild: guild,
        parentCategory: null,
        permissionBits: PermissionBits.viewChannel,
        hasUnread: false,
        showFavorites: false,
        isFavorite: false,
        isMuted: false,
        developerMode: true,
        matureAccess: MatureAccess.allowed,
        hasAgreedToMatureContent: true,
        voiceChannelJoinRequiresDoubleClick: false,
      );
      final List<ChannelMenuGroup> withGroups = buildChannelMenuGroups(
        l10n: l10n,
        state: withAgreement,
      );
      expect(
        _flattenChannelMenuActions(withGroups),
        contains(ChannelMenuAction.resetMatureContentAgree),
      );
    });

    for (final bool favoritesEnabled in <bool>[false, true]) {
      test('names the favorite toggle for favorites on: $favoritesEnabled', () {
        ChannelMenuEntry entryFor({required bool isFavorite}) {
          final ChannelMenuState state = resolveChannelMenuState(
            channel: textChannel,
            guild: guild,
            parentCategory: null,
            permissionBits: PermissionBits.viewChannel,
            hasUnread: false,
            showFavorites: true,
            isFavorite: isFavorite,
            favoritesEnabled: favoritesEnabled,
            isMuted: false,
            developerMode: false,
            matureAccess: MatureAccess.allowed,
            hasAgreedToMatureContent: false,
            voiceChannelJoinRequiresDoubleClick: false,
          );
          return <ChannelMenuEntry>[
            for (final ChannelMenuGroup group in buildChannelMenuGroups(
              l10n: l10n,
              state: state,
            ))
              ...group,
          ].singleWhere(
            (ChannelMenuEntry entry) =>
                entry.action == ChannelMenuAction.toggleFavorite,
          );
        }

        final ChannelMenuEntry add = entryFor(isFavorite: false);
        final ChannelMenuEntry remove = entryFor(isFavorite: true);
        expect(
          add.label,
          favoritesEnabled
              ? l10n.favoritesAddToFavoriteChannels
              : l10n.favoritesAddToFavorites,
        );
        expect(
          remove.label,
          favoritesEnabled
              ? l10n.favoritesRemoveFromFavoriteChannels
              : l10n.favoritesRemoveFromFavorites,
        );
        expect(add.icon, PhosphorIconsBold.star);
        expect(remove.icon, PhosphorIconsFill.star);
      });
    }
  });

  group('thread-only channel menu', () {
    for (final ChannelType type in <ChannelType>[
      ChannelType.guildForum,
      ChannelType.guildMedia,
    ]) {
      test('${type.name} long-press menu matches web', () {
        final Channel channel = Channel(
          id: 'forum-1',
          guildId: guild.id,
          name: 'forum',
          type: type,
        );
        final ChannelMenuState state = resolveChannelMenuState(
          channel: channel,
          guild: guild,
          parentCategory: null,
          permissionBits:
              PermissionBits.manageChannels |
              PermissionBits.createInstantInvite,
          hasUnread: true,
          showFavorites: true,
          isFavorite: false,
          isMuted: false,
          developerMode: false,
          matureAccess: MatureAccess.allowed,
          hasAgreedToMatureContent: false,
          voiceChannelJoinRequiresDoubleClick: false,
        );
        final List<ChannelMenuAction> actions = _flattenChannelMenuActions(
          buildChannelMenuGroups(l10n: l10n, state: state),
        );
        expect(actions, <ChannelMenuAction>[
          ChannelMenuAction.markAsRead,
          ChannelMenuAction.copyLink,
          ChannelMenuAction.mute,
          ChannelMenuAction.notificationSettings,
          ChannelMenuAction.editChannel,
          ChannelMenuAction.moveToCategory,
          ChannelMenuAction.duplicateChannel,
          ChannelMenuAction.copyChannelId,
          ChannelMenuAction.deleteChannel,
        ]);
      });
    }
  });
}
