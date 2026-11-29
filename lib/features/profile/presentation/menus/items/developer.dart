import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_app/shared/widgets/debug_bottom_sheet.dart';
import 'package:fluxer_dart/export.dart';

List<Widget> buildUserDeveloperItems(UserMenuScope scope) {
  final UserMenuState state = scope.state;
  final GuildMemberResponse? member = state.target.member;
  return <Widget>[
    if (state.developerMode)
      FluxerMenuItem(
        label: scope.l10n.userMenuDebugUser,
        icon: PhosphorIconsFill.bugBeetle,
        onPressed: scope.run((BuildContext host) async {
          Map<String, Object?> data = state.user.toJson();
          try {
            data =
                (await scope.ref
                        .read(fluxerClientProvider)
                        .users
                        .getUserById(userId: state.userId))
                    .toJson();
          } on Object catch (error) {
            talker.warning('[UserMenu] debug user fetch failed: $error');
          }
          if (host.mounted) {
            await showDebugBottomSheet(
              host,
              title: scope.l10n.userMenuDebugUser,
              data: data,
            );
          }
        }),
      ),
    if (state.developerMode && member != null)
      FluxerMenuItem(
        label: scope.l10n.userMenuDebugMember,
        icon: PhosphorIconsFill.bugBeetle,
        onPressed: scope.run(
          (BuildContext host) => showDebugBottomSheet(
            host,
            title: scope.l10n.userMenuDebugMember,
            data: member.toJson(),
          ),
        ),
      ),
    buildCopyUserIdItem(scope),
  ];
}

Widget buildCopyUserIdItem(UserMenuScope scope) {
  return FluxerMenuItem(
    label: scope.l10n.userMenuCopyUserId,
    icon: PhosphorIconsBold.snowflake,
    onPressed: scope.run(
      (BuildContext host) =>
          copyToClipboard(context: host, value: scope.state.userId),
    ),
  );
}
