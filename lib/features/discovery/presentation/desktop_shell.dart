import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/discovery/presentation/discovery_layout.dart';
import 'package:fluxer_app/features/discovery/presentation/widgets/discovery_sidebar_column.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_navbar.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/shell/presentation/resizable_shell_sidebar_layout.dart';
import 'package:fluxer_app/features/shell/presentation/user_area.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/sidebar_corner.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/concealed.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/layout.dart';
import 'package:fluxer_app/material_ui.dart';

class DiscoveryDesktopShell extends ConsumerWidget {
  const DiscoveryDesktopShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: context.colors.backgroundPrimary,
      body: SplitViewLayout(
        builder: (BuildContext context, {required bool mainHidden}) =>
            ResizableShellSidebarLayout(
              leftPanel: Column(
                children: <Widget>[
                  Expanded(
                    child: Row(
                      children: <Widget>[
                        const GuildNavbar(showEndBorder: false),
                        Expanded(
                          child: SplitConcealed(
                            hidden: mainHidden,
                            child: const ShellSidebarCorner(
                              child: DiscoverySidebarColumn(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SplitConcealed(
                    hidden: mainHidden,
                    child: UserArea(
                      onSettingsTap: () => UserSettingsModal.show(context),
                    ),
                  ),
                ],
              ),
              rightChild: SplitConcealed(
                hidden: mainHidden,
                child: const DiscoveryLayout(),
              ),
            ),
      ),
    );
  }
}
