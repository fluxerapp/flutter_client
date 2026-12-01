import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_performance_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/members/presentation/menus/manage_roles_item.dart';
import 'package:fluxer_app/features/members/utils/guild_member_menu_state.dart';
import 'package:fluxer_app/features/profile/domain/user_menu_target.dart';
import 'package:fluxer_app/features/profile/presentation/menus/guild_member_moderation_menu_items.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/developer.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/identity.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/relationship.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/safety.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/sheet_header.dart';
import 'package:fluxer_app/features/profile/utils/profile_menu_capabilities.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/participant_menu_surface.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/camera_preview/modal.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/connection_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/entrance_sound_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/move_to_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/stream_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/settings_menus/volume_items.dart';
import 'package:fluxer_app/features/voice/providers/local_video_disabled_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_display_preferences_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_participant_volume_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/participant/menu_target.dart';
import 'package:fluxer_app/features/voice/utils/participant/move.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_menu_capabilities.dart';
import 'package:fluxer_app/features/voice/utils/participant/participant_moderation.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/watch_participant_stream.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/features/voice/utils/stage/role.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:fluxer_dart/gateway.dart';

class VoiceParticipantMenuContext {
  const VoiceParticipantMenuContext({
    required this.userState,
    required this.memberState,
    required this.moveTargets,
  });

  final UserMenuState userState;
  final GuildMemberMenuState? memberState;
  final List<Channel> moveTargets;
}

Future<VoiceParticipantMenuContext> resolveVoiceParticipantMenuContext(
  WidgetRef ref,
  VoiceParticipantMenuTarget target,
) async {
  final String userId = target.participant.userId;
  final String? guildId = target.guildId;
  final UserPartialResponse user =
      await resolveUserMenuUser(ref, userId) ??
      UserPartialResponse(
        id: userId,
        username: target.participant.user?.username ?? userId,
        discriminator: target.participant.user?.discriminator ?? '0',
        globalName: target.participant.user?.globalName,
        avatar: null,
        avatarColor: null,
        flags: 0,
      );
  final (
    UserMenuState userState,
    GuildMemberMenuState? memberState,
    List<Channel> moveTargets,
  ) = await (
    resolveUserMenuState(
      ref,
      UserMenuTarget(user: user, guildId: guildId, channelId: target.channelId),
    ),
    guildId == null
        ? Future<GuildMemberMenuState?>.value()
        : resolveGuildMemberMenuStateForUser(
            ref: ref,
            guildId: guildId,
            userId: userId,
          ),
    guildId == null
        ? Future<List<Channel>>.value(const <Channel>[])
        : loadVoiceMoveTargets(
            ref,
            guildId: guildId,
            userId: userId,
            currentChannelId: target.channelId,
          ),
  ).wait;
  return VoiceParticipantMenuContext(
    userState: userState,
    memberState: memberState,
    moveTargets: moveTargets,
  );
}

Future<void> showVoiceParticipantMenu(
  BuildContext context,
  WidgetRef ref, {
  required VoiceParticipantMenuTarget target,
  required Offset position,
}) async {
  final VoiceParticipantMenuContext menuContext =
      await resolveVoiceParticipantMenuContext(ref, target);
  if (!context.mounted) {
    return;
  }
  final UserMenuState state = menuContext.userState;
  await FluxerActionMenu.showReactive(
    context,
    position: position,
    sheetTitle: state.displayName,
    sheetLeading: UserMenuSheetAvatar(state: state),
    sheetSubtitle: UserMenuSheetSubtitle(state: state),
    builder:
        (
          BuildContext menuBuildContext,
          WidgetRef menuRef,
          VoidCallback close,
        ) => buildVoiceParticipantMenuItems(
          FluxerLocalizations.of(menuBuildContext),
          menuRef,
          hostContext: context,
          hostRef: ref,
          close: close,
          target: target,
          menuContext: menuContext,
        ),
  );
}

List<Widget> buildVoiceParticipantMenuItems(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required BuildContext hostContext,
  required WidgetRef hostRef,
  required VoidCallback close,
  required VoiceParticipantMenuTarget target,
  required VoiceParticipantMenuContext menuContext,
}) {
  final VoiceState voice = watchTargetVoiceState(ref, target);
  final VoiceParticipantMenuTarget live = voiceParticipantMenuTargetWithVoice(
    target: target,
    voice: voice,
  );
  final GuildMemberMenuState? memberState = menuContext.memberState;
  final ProfileMenuCapabilities guildCapabilities =
      memberState?.capabilities ?? ProfileMenuCapabilities.none;
  final VoiceParticipantMenuCapabilities capabilities =
      buildVoiceParticipantMenuCapabilities(
        ref: ref,
        target: live,
        voice: voice,
        guildCapabilities: guildCapabilities,
      );
  if (capabilities.isScreenShareTile) {
    return buildVoiceStreamMenuItems(
      l10n,
      ref,
      hostContext: hostContext,
      hostRef: hostRef,
      close: close,
      target: live,
      capabilities: capabilities,
    );
  }
  final bool callSurface =
      target.surface == VoiceParticipantMenuSurface.callTile;
  final bool touch = !usesDesktopPointerUi(hostContext);
  final UserMenuState userState = callSurface
      ? menuContext.userState.copyWith(canMention: false)
      : menuContext.userState;
  final UserMenuScope scope = UserMenuScope(
    hostContext: hostContext,
    ref: hostRef,
    close: close,
    l10n: l10n,
    state: userState,
  );
  final String userId = target.participant.userId;
  final String? guildId = target.guildId;
  final bool isSelf = capabilities.isCurrentUser;
  final bool isBot = userState.target.isBot;
  final bool inRoom = ref.watch(
    voiceSessionProvider.select(
      (s) => s.isInVoice && s.channelId == target.channelId,
    ),
  );
  final List<VoiceState> devices = _userDevices(ref, target, voice);
  final String identity = voiceParticipantIdentity(voice, userId: userId);
  final bool videoDisabled = ref.watch(
    voiceLocalVideoDisabledProvider.select(
      (Set<String> ids) => ids.contains(identity),
    ),
  );
  final bool onlyShowVideos = ref.watch(
    voiceCallDisplayPreferencesProvider.select(
      (VoiceCallDisplayPreferencesState s) => s.onlyShowVideos,
    ),
  );
  final bool canMoveOthers = guildCapabilities.showDisconnectFromVoice;
  final String? connectionId = voice.connectionId;
  final bool isLocalDevice =
      isSelf &&
      connectionId ==
          ref.watch(voiceSessionProvider.select((s) => s.activeConnectionId));

  final List<Widget> volume = <Widget>[
    if (capabilities.showVolume)
      voiceVolumeSliderItem(
        label: l10n.voiceParticipantMenuUserVolume,
        value: capabilities.volumePercent,
        commitOnEnd: true,
        onChanged: (int value) => unawaited(
          ref
              .read(voiceParticipantVolumeProvider.notifier)
              .setVolume(userId, value),
        ),
      ),
  ];

  final List<Widget> participant = <Widget>[
    if (touch && !callSurface && voice.selfStream && !isLocalDevice)
      FluxerMenuItem(
        label: l10n.voiceWatchStream,
        icon: PhosphorIconsFill.monitorPlay,
        onPressed: () {
          close();
          if (hostContext.mounted) {
            unawaited(
              watchParticipantStream(
                hostContext,
                hostRef,
                voice: voice,
                guildId: guildId,
                channelId: target.channelId,
              ),
            );
          }
        },
      ),
    if (capabilities.showSelfMute)
      FluxerMenuCheckboxItem(
        label: l10n.voiceControlMute,
        isChecked: capabilities.isSelfMuted,
        onPressed: () =>
            unawaited(ref.read(voiceSessionProvider.notifier).toggleSelfMute()),
      ),
    if (capabilities.showSelfDeafen)
      FluxerMenuCheckboxItem(
        label: l10n.voiceControlDeafen,
        isChecked: capabilities.isSelfDeafened,
        onPressed: () => unawaited(
          ref.read(voiceSessionProvider.notifier).toggleSelfDeafen(),
        ),
      ),
    if (capabilities.showVolume) ...<Widget>[
      FluxerMenuCheckboxItem(
        label: l10n.voiceControlMute,
        isChecked: capabilities.isLocallyMuted,
        onPressed: () => unawaited(
          ref
              .read(voiceParticipantVolumeProvider.notifier)
              .setMuted(userId, muted: !capabilities.isLocallyMuted),
        ),
      ),
      voiceEntranceSoundSubmenuItem(l10n, ref, userId: userId),
    ],
    if (capabilities.canFocus)
      FluxerMenuItem(
        label: capabilities.isFocused
            ? l10n.voiceParticipantMenuUnfocus
            : l10n.voiceParticipantMenuFocus,
        icon: capabilities.isFocused
            ? PhosphorIconsFill.eyeSlash
            : PhosphorIconsFill.eye,
        onPressed: () {
          final VoiceCallLayout layout = ref.read(
            voiceCallLayoutProvider.notifier,
          );
          if (capabilities.isFocused) {
            layout.unpin();
          } else {
            layout.pin(target.tileId);
          }
          close();
        },
      ),
    if (isSelf && callSurface && !voice.selfVideo)
      FluxerMenuItem(
        label: l10n.voiceMenuPreviewCamera,
        icon: PhosphorIconsFill.eye,
        onPressed: () {
          close();
          if (hostContext.mounted) {
            unawaited(showCameraPreviewModal(hostContext));
          }
        },
      ),
    if (!isSelf && inRoom && voice.selfVideo)
      FluxerMenuCheckboxItem(
        label: l10n.voiceMenuDisableVideoLocally,
        isChecked: videoDisabled,
        onPressed: () => ref
            .read(voiceLocalVideoDisabledProvider.notifier)
            .setDisabled(identity, disabled: !videoDisabled),
      ),
    if (!isSelf && !isBot) ...buildRelationshipActionItems(scope),
    ...buildUserSafetyItems(scope),
  ];

  final List<Widget> auxiliary = <Widget>[];
  if (guildId != null && memberState != null) {
    appendGuildMemberModerationMenuItems(
      items: auxiliary,
      context: hostContext,
      ref: hostRef,
      close: close,
      l10n: l10n,
      guildId: guildId,
      userId: userId,
      username: userState.user.username,
      capabilities: memberState.capabilities,
      currentNick: memberState.currentNick,
      isCurrentUser: isSelf,
      includeNickname: true,
      includeModerationActions: false,
    );
  }
  if (!isSelf && !isBot) {
    final Widget? invite = buildInviteToCommunityItem(scope);
    if (invite != null) {
      auxiliary.add(invite);
    }
  }

  final List<Widget> management = <Widget>[
    if (guildId != null &&
        memberState != null &&
        memberState.shouldShowRolesSubmenu)
      buildManageRolesMenuItem(
        hostContext: hostContext,
        ref: hostRef,
        l10n: l10n,
        close: close,
        position: Offset.zero,
        guildId: guildId,
        userId: userId,
        menuState: memberState,
      ),
    if (guildId != null &&
        menuContext.moveTargets.isNotEmpty &&
        devices.length <= 1 &&
        (isSelf || canMoveOthers))
      voiceMoveToSubmenuItem(
        l10n,
        hostRef,
        hostContext: hostContext,
        close: close,
        guildId: guildId,
        userId: userId,
        channels: menuContext.moveTargets,
      ),
    if (devices.length > 1) ...<Widget>[
      voiceDevicesSubmenuItem(
        l10n,
        ref,
        hostContext: hostContext,
        hostRef: hostRef,
        close: close,
        devices: devices,
        isCurrentUser: isSelf,
        canModerate: canMoveOthers,
        moveTargets: menuContext.moveTargets,
        guildId: guildId,
      ),
      if (callSurface) _toggleDevicesItem(l10n, ref, userId, devices, close),
    ],
  ];

  final List<Widget> visual = <Widget>[
    if (capabilities.showDisplayPreferences)
      FluxerMenuCheckboxItem(
        label: l10n.voicePrioritizeSpeakersLabel,
        isChecked: capabilities.prioritizeSpeakingParticipants,
        onPressed: () => unawaited(
          ref
              .read(voiceSettingsProvider.notifier)
              .setPrioritizeSpeakingParticipants(
                value: !capabilities.prioritizeSpeakingParticipants,
              ),
        ),
      ),
    if (callSurface && inRoom)
      FluxerMenuCheckboxItem(
        label: l10n.voiceMenuShowNonVideoParticipants,
        isChecked: !onlyShowVideos,
        onPressed: () => ref
            .read(voiceCallDisplayPreferencesProvider.notifier)
            .setOnlyShowVideos(value: !onlyShowVideos),
      ),
  ];

  final String stageChannelId = voice.channelId ?? target.channelId;
  final bool isStageTarget =
      guildId != null &&
      ref
          .read(stageChannelIndexProvider(readAccountUserId(ref)))
          .isStage(stageChannelId);
  final StageRole? stageRole = isStageTarget ? resolveStageRole(voice) : null;
  final bool canManageTargetStage =
      isStageTarget &&
      ref.watch(
        stagePermissionsProvider(
          stageChannelId,
        ).select((StagePermissions p) => p.canManageSpeakers),
      );
  final bool stageLive =
      isStageTarget && ref.watch(stageLiveProvider(stageChannelId));
  final List<Widget> moderation = <Widget>[
    if (guildId != null &&
        stageRole == StageRole.speaker &&
        (isSelf || canManageTargetStage))
      FluxerMenuItem(
        label: l10n.stageMoveToAudience,
        icon: PhosphorIconsFill.headphones,
        onPressed: () {
          close();
          final StageCommands commands = StageCommands(hostRef);
          unawaited(
            isSelf
                ? commands.moveSelfToAudience(guildId, stageChannelId)
                : commands.moveToAudience(guildId, stageChannelId, userId),
          );
        },
      ),
    if (guildId != null &&
        !isSelf &&
        canManageTargetStage &&
        stageRole == StageRole.invited)
      FluxerMenuItem(
        label: l10n.stageCancelInvite,
        icon: PhosphorIconsFill.headphones,
        onPressed: () {
          close();
          unawaited(
            StageCommands(
              hostRef,
            ).moveToAudience(guildId, stageChannelId, userId),
          );
        },
      ),
    if (guildId != null &&
        !isSelf &&
        canManageTargetStage &&
        stageLive &&
        (stageRole == StageRole.audience || stageRole == StageRole.requesting))
      FluxerMenuItem(
        label: l10n.stageInviteToSpeak,
        icon: PhosphorIconsFill.microphone,
        onPressed: () {
          close();
          unawaited(
            StageCommands(
              hostRef,
            ).inviteToSpeak(guildId, stageChannelId, userId),
          );
        },
      ),
    if (capabilities.showCommunityMute && guildId != null)
      FluxerMenuCheckboxItem(
        label: l10n.voiceParticipantMenuCommunityMute,
        isChecked: capabilities.isCommunityMuted,
        isDanger: true,
        onPressed: () => unawaited(
          updateVoiceParticipantCommunityMute(
            ref: hostRef,
            guildId: guildId,
            userId: userId,
            muted: !capabilities.isCommunityMuted,
            actionLabel: l10n.voiceParticipantMenuCommunityMute,
          ),
        ),
      ),
    if (capabilities.showCommunityDeafen && guildId != null)
      FluxerMenuCheckboxItem(
        label: l10n.voiceParticipantMenuCommunityDeafen,
        isChecked: capabilities.isCommunityDeafened,
        isDanger: true,
        onPressed: () => unawaited(
          updateVoiceParticipantCommunityDeafen(
            ref: hostRef,
            guildId: guildId,
            userId: userId,
            deafened: !capabilities.isCommunityDeafened,
            actionLabel: l10n.voiceParticipantMenuCommunityDeafen,
          ),
        ),
      ),
    if (capabilities.showDisconnect)
      FluxerMenuItem(
        label: l10n.voiceControlDisconnect,
        icon: PhosphorIconsFill.phoneDisconnect,
        isDanger: true,
        onPressed: () {
          close();
          if (!hostContext.mounted) {
            return;
          }
          if (isSelf) {
            unawaited(
              leaveVoiceFromCallView(context: hostContext, ref: hostRef),
            );
            return;
          }
          if (guildId == null) {
            return;
          }
          unawaited(
            disconnectVoiceParticipant(
              ref: hostRef,
              guildId: guildId,
              userId: userId,
              connectionId: connectionId,
              actionLabel: l10n.voiceControlDisconnect,
            ),
          );
        },
      ),
  ];
  if (guildId != null && memberState != null) {
    appendGuildMemberModerationMenuItems(
      items: moderation,
      context: hostContext,
      ref: hostRef,
      close: close,
      l10n: l10n,
      guildId: guildId,
      userId: userId,
      username: userState.user.username,
      capabilities: memberState.capabilities,
      currentNick: memberState.currentNick,
      isCurrentUser: isSelf,
    );
  }

  final List<Widget> advanced = <Widget>[
    ...buildUserDeveloperItems(scope),
    if (connectionId != null && (userState.developerMode || devices.length > 1))
      voiceCopyDeviceIdItem(
        l10n,
        hostContext: hostContext,
        close: close,
        connectionId: connectionId,
      ),
  ];

  return fluxerMenuGroups(<List<Widget>>[
    buildUserIdentityItems(scope),
    if (!isSelf) volume,
    participant,
    if (isSelf) volume,
    auxiliary,
    management,
    visual,
    moderation,
    advanced,
  ]);
}

Widget _toggleDevicesItem(
  FluxerLocalizations l10n,
  WidgetRef ref,
  String userId,
  List<VoiceState> devices,
  VoidCallback close,
) {
  final bool expanded = ref.watch(
    voiceCallLayoutProvider.select(
      (VoiceCallLayoutState s) => s.expandedUserIds.contains(userId),
    ),
  );
  return FluxerMenuItem(
    label: expanded
        ? l10n.voiceMenuCollapseDevices
        : l10n.voiceMenuExpandDevices(devices.length - 1),
    icon: PhosphorIconsFill.devices,
    onPressed: () {
      ref.read(voiceCallLayoutProvider.notifier).toggleExpandedUser(userId);
      close();
    },
  );
}

List<VoiceState> _userDevices(
  WidgetRef ref,
  VoiceParticipantMenuTarget target,
  VoiceState voice,
) {
  final String userId = target.participant.userId;
  final String? guildId = target.guildId;
  final List<VoiceState> states = guildId == null
      ? ref.watch(voiceStatesInPrivateChannelProvider(target.channelId))
      : ref.watch(voiceStatesInChannelProvider(guildId, target.channelId));
  final List<VoiceState> devices = <VoiceState>[
    for (final VoiceState state in states)
      if (state.userId == userId) state,
  ];
  return devices.isEmpty ? <VoiceState>[voice] : devices;
}
