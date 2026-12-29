import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/domain/permission_overwrite_update.dart';
import 'package:fluxer_app/features/channels/domain/permission_spec.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:fluxer_app/features/settings/domain/guild/roles/permission_spec.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/permissions/overwrite_category.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/permissions/permission_state_buttons.dart';
import 'package:fluxer_app/features/settings/providers/guild/permission_layout_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_active_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelPermissionEditorPanel extends ConsumerStatefulWidget {
  const ChannelPermissionEditorPanel({
    required this.channel,
    required this.entry,
    required this.canEdit,
    required this.onEntryChanged,
    this.showMobileBack = false,
    this.onMobileBack,
    this.scrollController,
    super.key,
  });

  final Channel channel;
  final ChannelPermissionOverwriteEntry entry;
  final bool canEdit;
  final ValueChanged<ChannelPermissionOverwriteEntry> onEntryChanged;
  final bool showMobileBack;
  final VoidCallback? onMobileBack;
  final ScrollController? scrollController;

  @override
  ConsumerState<ChannelPermissionEditorPanel> createState() =>
      _ChannelPermissionEditorPanelState();
}

class _ChannelPermissionEditorPanelState
    extends ConsumerState<ChannelPermissionEditorPanel> {
  String _searchQuery = '';

  String _subtitle(FluxerLocalizations l10n) {
    if (widget.entry.isEveryone) {
      return l10n.channelSettingsPermissionsConfigureBaseAccess;
    }
    if (widget.entry.type == 0) {
      return l10n.channelSettingsPermissionsConfigureRoleOverrides;
    }
    return l10n.channelSettingsPermissionsConfigureMemberOverrides;
  }

  ChannelPermissionState? _allPermissionsState(
    List<GuildPermissionCategorySpec> specs,
  ) {
    if (specs.isEmpty) {
      return null;
    }
    final List<int> permissions = specs
        .expand((GuildPermissionCategorySpec spec) => spec.permissions)
        .map((GuildPermissionEntry entry) => entry.flag)
        .toList();
    if (permissions.isEmpty) {
      return null;
    }
    final ChannelPermissionState firstState = resolvePermissionState(
      permissionBit: BigInt.from(permissions.first),
      allow: widget.entry.allow,
      deny: widget.entry.deny,
    );
    final bool allSame = permissions.every(
      (int permission) =>
          resolvePermissionState(
            permissionBit: BigInt.from(permission),
            allow: widget.entry.allow,
            deny: widget.entry.deny,
          ) ==
          firstState,
    );
    return allSame ? firstState : null;
  }

  void _setAllPermissions(ChannelPermissionState state) {
    ChannelPermissionOverwriteEntry next = widget.entry;
    final List<GuildPermissionCategorySpec> specs =
        generateChannelPermissionSpec(
          FluxerLocalizations.of(context),
          widget.channel.type,
          threads: ref
              .read(threadGuildsProvider(readAccountUserId(ref)))
              .contains(widget.channel.guildId),
          stages: ref.read(stageGuildEnabledProvider(widget.channel.guildId)),
          polls: ref.read(pollsActiveProvider(widget.channel.guildId)),
          soundboard: ref.read(
            guildHasSoundboardProvider(widget.channel.guildId),
          ),
        );
    for (final GuildPermissionCategorySpec spec in specs) {
      for (final GuildPermissionEntry permission in spec.permissions) {
        next = setPermissionState(
          entry: next,
          permissionBit: BigInt.from(permission.flag),
          state: state,
        );
      }
    }
    widget.onEntryChanged(next);
  }

  void _onPermissionChanged(int permission, ChannelPermissionState state) {
    widget.onEntryChanged(
      setPermissionState(
        entry: widget.entry,
        permissionBit: BigInt.from(permission),
        state: state,
      ),
    );
  }

  Widget _buildHeader({
    required BuildContext context,
    required FluxerLocalizations l10n,
    required PermissionLayoutState layout,
    required ChannelPermissionState? allPermissionsState,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (widget.showMobileBack && widget.onMobileBack != null) ...<Widget>[
          FluxerButton.secondary(
            onPressed: widget.onMobileBack,
            label: l10n.channelSettingsPermissionsBackToOverrides,
            size: FluxerButtonSize.small,
            fitContent: true,
          ),
          SizedBox(height: context.layout.s4),
        ],
        Semantics(
          header: true,
          child: Text(
            l10n.channelSettingsPermissionsEditAccessFor(widget.entry.label),
            style: context.textStyles.heading,
          ),
        ),
        SizedBox(height: context.layout.s1),
        Text(
          _subtitle(l10n),
          style: context.textStyles.bodySmall.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        SizedBox(height: context.layout.s6),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l10n.permissionOverwriteSetAllHelp,
                style: context.textStyles.bodySmall.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
            PermissionStateButtons(
              currentState:
                  allPermissionsState ?? ChannelPermissionState.inherit,
              disabled: !widget.canEdit,
              permissionName: l10n.navA11yAllPermissions,
              onStateChange: _setAllPermissions,
            ),
          ],
        ),
        SizedBox(height: context.layout.s4),
        Row(
          children: <Widget>[
            Expanded(
              child: PickerSearchInput.inline(
                hintText: l10n.channelSettingsPermissionsSearchPlaceholder,
                onChanged: (String value) =>
                    setState(() => _searchQuery = value),
              ),
            ),
            SizedBox(width: context.layout.s2),
            FluxerTooltip(
              message: layout.isComfy
                  ? l10n.guildSettingsRolesDenseLayout
                  : l10n.guildSettingsRolesComfyLayout,
              child: IconButton(
                onPressed: () => ref
                    .read(permissionLayoutProvider.notifier)
                    .toggleLayoutMode(),
                icon: PhosphorIcon(
                  layout.isComfy
                      ? PhosphorIconsBold.rows
                      : PhosphorIconsBold.listBullets,
                ),
              ),
            ),
            FluxerTooltip(
              message: layout.isGrid
                  ? l10n.guildSettingsRolesSingleColumn
                  : l10n.guildSettingsRolesTwoColumns,
              child: IconButton(
                onPressed: () => ref
                    .read(permissionLayoutProvider.notifier)
                    .toggleGridMode(),
                icon: PhosphorIcon(
                  layout.isGrid
                      ? PhosphorIconsBold.list
                      : PhosphorIconsBold.gridFour,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: context.layout.s2),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final PermissionLayoutState layout = ref.watch(permissionLayoutProvider);
    final bool threads = ref.watch(
      threadGuildsProvider(
        watchAccountUserId(ref),
      ).select((Set<String> ids) => ids.contains(widget.channel.guildId)),
    );
    final List<GuildPermissionCategorySpec> specs = filterGuildPermissionSpec(
      specs: generateChannelPermissionSpec(
        l10n,
        widget.channel.type,
        threads: threads,
        stages: ref.watch(stageGuildEnabledProvider(widget.channel.guildId)),
        polls: ref.watch(pollsActiveProvider(widget.channel.guildId)),
        soundboard: ref.watch(
          guildHasSoundboardProvider(widget.channel.guildId),
        ),
      ),
      query: _searchQuery,
    );
    final ChannelPermissionState? allPermissionsState = _allPermissionsState(
      specs,
    );
    final EdgeInsets contentPadding = EdgeInsets.fromLTRB(
      context.layout.s4,
      context.layout.s4,
      context.layout.s4,
      context.layout.s20,
    );
    return CustomScrollView(
      controller: widget.scrollController,
      slivers: <Widget>[
        SliverPadding(
          padding: contentPadding.copyWith(bottom: 0),
          sliver: SliverToBoxAdapter(
            child: _buildHeader(
              context: context,
              l10n: l10n,
              layout: layout,
              allPermissionsState: allPermissionsState,
            ),
          ),
        ),
        if (specs.isEmpty)
          SliverPadding(
            padding: contentPadding.copyWith(top: context.layout.s4),
            sliver: SliverToBoxAdapter(
              child: Text(
                l10n.guildSettingsRolesNoPermissionsFound,
                style: context.textStyles.bodySmall.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: contentPadding.copyWith(top: 0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((
                BuildContext context,
                int index,
              ) {
                return PermissionOverwriteCategory(
                  spec: specs[index],
                  allow: widget.entry.allow,
                  deny: widget.entry.deny,
                  disabled: !widget.canEdit,
                  isFirst: index == 0,
                  onPermissionChanged: _onPermissionChanged,
                  permissionDisabledReason: (_) => null,
                );
              }, childCount: specs.length),
            ),
          ),
      ],
    );
  }
}
