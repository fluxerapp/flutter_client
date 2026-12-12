import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_roles_provider.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/features/guilds/utils/open_self_assignable_roles.dart';
import 'package:fluxer_app/features/settings/providers/guild/settings_repository_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_dart/export.dart';
import 'package:go_router/go_router.dart';

class SelfAssignableRolesSwitch extends ConsumerStatefulWidget {
  const SelfAssignableRolesSwitch({
    required this.guildId,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final String guildId;
  final EdgeInsetsGeometry padding;

  @override
  ConsumerState<SelfAssignableRolesSwitch> createState() =>
      _SelfAssignableRolesSwitchState();
}

class _SelfAssignableRolesSwitchState
    extends ConsumerState<SelfAssignableRolesSwitch> {
  bool _saving = false;

  Future<void> _setEnabled(SelfAssignableRolesState state, bool enabled) async {
    if (_saving) {
      return;
    }
    setState(() => _saving = true);
    try {
      await ref
          .read(guildSettingsRepositoryProvider)
          .updateGuild(
            guildId: widget.guildId,
            body: GuildUpdateRequest(
              features: setGuildFeatureEnabled(
                features: state.guild.features,
                feature: GuildFeatures.selfAssignableRolesEnabled,
                enabled: enabled,
              ),
            ),
          );
      await ref.read(guildRepositoryProvider).getServer(widget.guildId);
    } on Object catch (error) {
      await showApiErrorFromRoot(ApiErrorAction.generic, error);
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  void _editSections() {
    if (FluxerUnsavedChangesScope.read(
          context,
        )?.controller.blocksNavigation() ??
        false) {
      return;
    }
    final BuildContext? root = rootNavigatorKey.currentContext;
    context.pop();
    if (root != null && root.mounted) {
      openSelfAssignableRolesPage(root, widget.guildId, edit: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SelfAssignableRolesState? state = ref.watch(
      selfAssignableRolesProvider(widget.guildId),
    );
    if (state == null || (!state.offered && !state.canEdit)) {
      return const SizedBox.shrink();
    }
    final bool canChange = state.offered ? state.canManage : state.canEdit;
    return Padding(
      padding: widget.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          FluxerSwitchGroup(
            children: <Widget>[
              FluxerSwitchGroupItem(
                label: l10n.selfAssignableRolesSwitchLabel,
                description: l10n.selfAssignableRolesSwitchDescription,
                value: state.offered,
                enabled: canChange && !_saving,
                onChanged: (bool enabled) =>
                    unawaited(_setEnabled(state, enabled)),
              ),
            ],
          ),
          if (state.offered && state.canEdit) ...<Widget>[
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: FluxerButton.secondary(
                label: l10n.selfAssignableRolesEditSections,
                icon: PhosphorIconsFill.pencilSimple,
                size: FluxerButtonSize.compact,
                fitContent: true,
                onPressed: _editSections,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
