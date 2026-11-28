import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/members/domain/member_list_group_names.dart';
import 'package:fluxer_app/features/members/domain/member_list_layout.dart';
import 'package:fluxer_app/features/members/domain/member_list_range_utils.dart';
import 'package:fluxer_app/features/members/domain/member_list_viewport_state.dart';
import 'package:fluxer_app/features/members/presentation/widgets/member_list_member_row.dart';
import 'package:fluxer_app/features/members/presentation/widgets/member_list_shared_widgets.dart';
import 'package:fluxer_app/features/members/providers/guild_roles_provider.dart';
import 'package:fluxer_app/features/members/providers/member_list_access_provider.dart';
import 'package:fluxer_app/features/members/providers/member_list_desired_ranges_provider.dart';
import 'package:fluxer_app/features/members/providers/member_list_subscription_provider.dart';
import 'package:fluxer_app/features/members/providers/member_list_viewport_provider.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/members/utils/member_list_access.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/gateway.dart';

const double _kPanelWidth = 264;

class ChannelMembers extends ConsumerStatefulWidget {
  const ChannelMembers({
    required this.guildId,
    required this.channelId,
    super.key,
  });

  final String guildId;
  final String channelId;

  @override
  ConsumerState<ChannelMembers> createState() => _ChannelMembersState();
}

class _ChannelMembersState extends ConsumerState<ChannelMembers> {
  final ScrollController _scrollController = ScrollController();
  MemberListDesiredRanges? _memberListDesiredRanges;

  @override
  void initState() {
    super.initState();
    _memberListDesiredRanges = ref.read(
      memberListDesiredRangesProvider(readAccountUserId(ref)).notifier,
    );
    _scrollController.addListener(_handleScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      prefetchGuildRolesIfMissing(
        ref: ref,
        database: ref.read(fluxerDatabaseProvider),
        repository: ref.read(memberRepositoryProvider),
        guildId: widget.guildId,
      );
      _updateDesiredRanges();
    });
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    final MemberListDesiredRanges? desiredRanges = _memberListDesiredRanges;
    final String guildId = widget.guildId;
    final String channelId = widget.channelId;
    if (desiredRanges != null) {
      scheduleMicrotask(() {
        desiredRanges.clearChannel(guildId: guildId, channelId: channelId);
      });
    }
    super.dispose();
  }

  void _handleScroll() {
    _updateDesiredRanges();
  }

  void _updateDesiredRanges() {
    final String guildId = widget.guildId;
    final String channelId = widget.channelId;
    final MemberListAccess access = readMemberListAccess(
      ref,
      guildId: guildId,
      channelId: channelId,
    );
    if (!access.canSubscribe) {
      return;
    }
    final MemberListViewportListState? listState = ref
        .read(memberListViewportProvider(readAccountUserId(ref)).notifier)
        .getList(guildId: guildId, channelId: channelId);
    final int totalRows = listState?.totalRows ?? 0;
    if (!_scrollController.hasClients) {
      ref
          .read(
            memberListDesiredRangesProvider(readAccountUserId(ref)).notifier,
          )
          .setRanges(
            guildId: guildId,
            channelId: channelId,
            ranges: kMemberListInitialSubscriptionRanges,
          );
      return;
    }
    final List<MemberListGroupLayout> layouts = listState != null
        ? buildMemberListLayout(listState.groups)
        : const <MemberListGroupLayout>[];
    final List<MemberListRange> ranges = buildMemberListRangeWindow(
      scrollTop: _scrollController.position.pixels,
      clientHeight: _scrollController.position.viewportDimension,
      rowHeight: memberListRowHeightOf(context),
      totalRows: totalRows > 0 ? totalRows : null,
      layouts: layouts.isNotEmpty ? layouts : null,
    );
    ref
        .read(memberListDesiredRangesProvider(readAccountUserId(ref)).notifier)
        .setRanges(
          guildId: guildId,
          channelId: channelId,
          ranges: ranges.isEmpty
              ? kMemberListInitialSubscriptionRanges
              : ranges,
        );
  }

  @override
  Widget build(BuildContext context) {
    final String guildId = widget.guildId;
    final String channelId = widget.channelId;
    final MemberListAccess access = watchMemberListAccess(
      ref,
      guildId: guildId,
      channelId: channelId,
    );
    if (access.unavailableReason != null) {
      return _ChannelMembersPanel(
        child: MemberListUnavailableFallback(reason: access.unavailableReason!),
      );
    }
    ref.listen(
      memberListDetailsSubscriptionProvider(
        guildId,
        channelId,
        access.canSubscribe,
      ),
      (_, _) {},
    );
    final String channelKey = memberListChannelKey(guildId, channelId);
    final MemberListViewportListState? listState = ref.watch(
      memberListViewportProvider(
        readAccountUserId(ref),
      ).select((MemberListViewportState state) => state.listFor(channelKey)),
    );
    final Map<String, db.Role> rolesById =
        ref.watch(guildRolesByIdProvider(guildId)).value ?? <String, db.Role>{};
    final guild = ref.watch(guildByIdProvider(guildId)).asData?.value;
    final String? guildOwnerId = guild?.ownerId;
    if (listState == null || !listState.hasReceivedInitialPayload) {
      return _ChannelMembersPanel(
        child: ListView.builder(
          controller: _scrollController,
          padding: EdgeInsets.only(
            top: usesDesktopPointerUi(context) ? 4 : 10,
            left: context.layout.s2,
            right: context.layout.s2,
            bottom: context.layout.s4,
          ),
          itemCount: 12,
          itemBuilder: (BuildContext context, int index) {
            return MemberListSkeletonItem(index: index);
          },
        ),
      );
    }
    final List<MemberListGroupLayout> layouts = buildMemberListLayout(
      listState.groups,
    );
    final int totalRows = listState.totalRows > 0
        ? listState.totalRows
        : getTotalRowsFromLayout(layouts);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateDesiredRanges());
    return _ChannelMembersPanel(
      child: FluxerRovingFocusList(
        enabled: ref.watch(keyboardModeProvider),
        child: ListView.builder(
          controller: _scrollController,
          padding: EdgeInsets.only(
            top: usesDesktopPointerUi(context) ? 4 : 10,
            left: context.layout.s2,
            right: context.layout.s2,
            bottom: context.layout.s4,
          ),
          itemCount: totalRows,
          itemBuilder: (BuildContext context, int rowIndex) {
            final MemberListGroupHeaderData? header =
                resolveMemberListGroupHeader(
                  groups: listState.groups,
                  layouts: layouts,
                  rowIndex: rowIndex,
                  rolesById: rolesById,
                );
            if (header != null) {
              return MemberListSidebarGroupHeader(
                groupName: header.name,
                count: header.count,
                iconRole: header.iconRole,
                roleId: header.roleId,
              );
            }
            final MemberListViewportRow? row = listState.rows[rowIndex];
            if (row == null || row.type != MemberListViewportRowType.member) {
              return const MemberListSkeletonRow();
            }
            final MemberListMember? listMember = row.listMember;
            final String? userId = row.userId;
            if (listMember == null || userId == null) {
              return const MemberListSkeletonRow();
            }
            final MemberListGroupLayout? layout = getGroupLayoutForRow(
              layouts,
              rowIndex,
            );
            final bool dimmed = layout?.id == 'offline';
            return FluxerRovingFocusItem(
              child: MemberListSidebarMemberRow(
                guildId: guildId,
                channelId: channelId,
                listMember: listMember,
                userId: userId,
                rolesById: rolesById,
                dimmed: dimmed,
                isOwner: shouldShowOwnerCrown(
                  isOwner: guildOwnerId != null && userId == guildOwnerId,
                  features: guild?.features ?? const <String>[],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ChannelMembersPanel extends StatelessWidget {
  const _ChannelMembersPanel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _kPanelWidth,
      decoration: BoxDecoration(
        color: context.colors.memberListBackground,
        border: BorderDirectional(
          start: BorderSide(color: context.colors.borderColor),
        ),
      ),
      child: child,
    );
  }
}
