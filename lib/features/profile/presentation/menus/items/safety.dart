import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/friends/utils/relationship_actions.dart';
import 'package:fluxer_app/features/moderation/domain/iar_context.dart';
import 'package:fluxer_app/features/moderation/presentation/report_flow/open_report_flow.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

List<Widget> buildUserSafetyItems(UserMenuScope scope) {
  final UserMenuState state = scope.state;
  if (state.isSelf || state.isRestricted) {
    return const <Widget>[];
  }
  final Message? message = state.target.message;
  return <Widget>[
    if (message != null && message.isReportable)
      FluxerMenuItem(
        label: scope.l10n.userMenuReportMessage,
        icon: PhosphorIconsFill.flag,
        isDanger: true,
        onPressed: scope.run(
          (BuildContext host) => openReportFlow(
            host,
            iarContext: IarMessageContext(
              message: message,
              guildId: state.target.guildId,
            ),
          ),
        ),
      ),
    FluxerMenuItem(
      label: scope.l10n.userMenuReportProfile,
      icon: PhosphorIconsFill.flag,
      isDanger: true,
      onPressed: scope.run(
        (BuildContext host) => openReportFlow(
          host,
          iarContext: IarUserContext(
            userId: state.userId,
            username: state.tag,
            displayName: state.displayName,
            avatarUrl: state.avatarUrl,
            avatarColor: state.user.avatarColor,
            guildId: state.target.guildId,
          ),
        ),
      ),
    ),
    _blockToggleItem(scope),
  ];
}

Widget _blockToggleItem(UserMenuScope scope) {
  final UserMenuState state = scope.state;
  if (state.isBlocked) {
    return FluxerMenuItem(
      label: scope.l10n.userMenuUnblock,
      icon: PhosphorIconsFill.prohibit,
      onSelect: scope.runWithModifiers(
        (BuildContext host, FluxerKeyModifiers modifiers) => confirmUnblockUser(
          host,
          scope.ref,
          userId: state.userId,
          displayName: state.displayName,
          skipConfirm: modifiers.shift,
        ),
      ),
    );
  }
  return FluxerMenuItem(
    label: scope.l10n.userMenuBlock,
    icon: PhosphorIconsFill.prohibit,
    isDanger: true,
    onSelect: scope.runWithModifiers(
      (BuildContext host, FluxerKeyModifiers modifiers) => confirmBlockUser(
        host,
        scope.ref,
        userId: state.userId,
        displayName: state.displayName,
        skipConfirm: modifiers.shift,
      ),
    ),
  );
}
