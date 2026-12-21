import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/roles_view.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_role_editor_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/utils/popup_navigation.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';

void openSelfAssignableRolesPage(
  BuildContext context,
  String guildId, {
  bool edit = false,
}) {
  if (edit) {
    ProviderScope.containerOf(
      context,
      listen: false,
    ).read(selfAssignableRoleEditorProvider.notifier).requestOpen(guildId);
  }
  if (!isMobileLayout(context)) {
    popShellCoveringPages();
    context.go(RoutePaths.guildRoles(guildId));
    return;
  }
  unawaited(
    FluxerBottomSheet.showScrollable<void>(
      context,
      title: FluxerLocalizations.of(context).selfAssignableRolesPageTitle,
      useRootNavigator: true,
      builder:
          (
            BuildContext sheetContext,
            ScrollController scrollController,
            VoidCallback close,
          ) => SelfAssignableRolesView(
            guildId: guildId,
            variant: SelfAssignableRolesViewVariant.sheet,
            scrollController: scrollController,
          ),
    ),
  );
}
