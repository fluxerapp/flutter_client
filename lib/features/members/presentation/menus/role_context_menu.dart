import 'dart:async';

import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

class RoleMenuActions {
  const RoleMenuActions({this.onDuplicate, this.onDelete});

  final VoidCallback? onDuplicate;
  final VoidCallback? onDelete;
}

typedef RoleMenuActionsBuilder = RoleMenuActions Function(String roleId);

Future<void> showRoleContextMenu(
  BuildContext context, {
  required Offset position,
  required String roleId,
  String? roleName,
  RoleMenuActions actions = const RoleMenuActions(),
}) {
  final VoidCallback? onDuplicate = actions.onDuplicate;
  final VoidCallback? onDelete = actions.onDelete;
  return FluxerActionMenu.show(
    context,
    position: position,
    sheetTitle: roleName,
    builder: (BuildContext menuContext, VoidCallback close) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(menuContext);
      VoidCallback run(VoidCallback action) => () {
        close();
        action();
      };
      return fluxerMenuGroups(<List<Widget>>[
        <Widget>[
          FluxerMenuItem(
            label: l10n.roleMenuCopyId,
            icon: PhosphorIconsBold.snowflake,
            onPressed: run(() {
              if (context.mounted) {
                unawaited(copyToClipboard(context: context, value: roleId));
              }
            }),
          ),
          if (onDuplicate != null)
            FluxerMenuItem(
              label: l10n.roleMenuDuplicate,
              icon: PhosphorIconsFill.copy,
              onPressed: run(onDuplicate),
            ),
        ],
        <Widget>[
          if (onDelete != null)
            FluxerMenuItem(
              label: l10n.guildSettingsRolesDeleteRole,
              icon: PhosphorIconsFill.trash,
              isDanger: true,
              onPressed: run(onDelete),
            ),
        ],
      ]);
    },
  );
}
