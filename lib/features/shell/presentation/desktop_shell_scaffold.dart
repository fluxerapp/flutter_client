import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/guild_sidebar.dart';
import 'package:fluxer_app/features/discovery/presentation/widgets/discovery_sidebar_column.dart';
import 'package:fluxer_app/features/dm/presentation/widgets/dm_list.dart';
import 'package:fluxer_app/features/favorites/presentation/favorites_sidebar.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_navbar.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/shell/hosted_ui/iphone_duo_hosted_ui.dart';
import 'package:fluxer_app/features/shell/presentation/app_bottom_nav_bar.dart';
import 'package:fluxer_app/features/shell/presentation/resizable_shell_sidebar_layout.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/user_area.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/shell_strip.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/nagbar_container.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/sidebar_corner.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/concealed.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/layout.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_phone_surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/other_account_call_bar.dart';
import 'package:fluxer_app/features/voice/providers/desktop_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/pip_providers.dart';
import 'package:fluxer_app/material_ui.dart';

String shellContentSectionKey(String location) {
  final String path = Uri.tryParse(location)?.path ?? location;
  final List<String> segments = path
      .split('/')
      .where((String segment) => segment.isNotEmpty)
      .toList();
  if (segments.length >= 2 && segments.first == 'channels') {
    return '/channels/${segments[1]}';
  }
  return path;
}

Widget desktopSidebarForLocation(BuildContext context, String location) {
  if (isDiscoverRoute(location)) {
    return const DiscoverySidebarColumn();
  }
  if (location.startsWith('/channels/@me')) {
    return const DMList();
  }
  if (location.startsWith('/channels/@favorites')) {
    return const FavoritesSidebar();
  }
  return const GuildSidebar();
}

class WideShellScaffold extends ConsumerWidget {
  const WideShellScaffold({
    required this.shellLocation,
    required this.navigationShell,
    super.key,
  });

  final String shellLocation;
  final Widget navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool immersiveVoice = ref.watch(handheldVoiceImmersiveProvider);
    final bool fullScreenVoice =
        isHandheldVoiceOverlay(context) && immersiveVoice;
    final bool fullScreenStream = ref.watch(voiceDesktopFullscreenProvider);
    final Widget body = fullScreenVoice
        ? navigationShell
        : desktopShellScaffold(
            context: context,
            shellLocation: shellLocation,
            navigationShell: navigationShell,
            collapseSidebar: fullScreenStream,
          );
    return Scaffold(
      backgroundColor: fullScreenVoice || fullScreenStream
          ? context.colors.chatBackground
          : context.colors.backgroundPrimary,
      resizeToAvoidBottomInset: false,
      body: VoiceCallPhoneSurface(
        active: fullScreenVoice,
        child: ShellTabStrip(
          visible: !fullScreenVoice && !fullScreenStream,
          child: body,
        ),
      ),
    );
  }
}

Widget desktopShellScaffold({
  required BuildContext context,
  required String shellLocation,
  required Widget navigationShell,
  bool collapseSidebar = false,
}) {
  return SplitViewLayout(
    enabled: !collapseSidebar,
    builder: (BuildContext context, {required bool mainHidden}) =>
        ResizableShellSidebarLayout(
          collapsed: collapseSidebar,
          leftPanel: Column(
            children: <Widget>[
              Expanded(
                child: Row(
                  children: <Widget>[
                    const GuildNavbar(showEndBorder: false),
                    Expanded(
                      child: SplitConcealed(
                        hidden: mainHidden,
                        child: ShellSidebarCorner(
                          child: desktopSidebarForLocation(
                            context,
                            shellLocation,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SplitConcealed(
                hidden: mainHidden,
                child: Column(
                  children: <Widget>[
                    const OtherAccountCallBar(),
                    UserArea(
                      onSettingsTap: () => UserSettingsModal.show(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          rightChild: SplitConcealed(
            hidden: mainHidden,
            child: KeyedSubtree(
              key: ValueKey<String>(shellContentSectionKey(shellLocation)),
              child: navigationShell,
            ),
          ),
        ),
  );
}

Widget mobileSidebarForLocation(
  BuildContext context,
  String location, {
  double peekContentInset = 0,
}) {
  final Widget sidebar = desktopSidebarForLocation(context, location);
  return ColoredBox(
    color: context.colors.channelSidebarBackground,
    child: SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: EdgeInsetsDirectional.only(end: peekContentInset),
            child: const NagbarContainer(),
          ),
          Expanded(
            child: Row(
              children: <Widget>[
                const GuildNavbar(),
                Expanded(
                  child: peekContentInset > 0
                      ? Padding(
                          padding: EdgeInsetsDirectional.only(
                            end: peekContentInset,
                          ),
                          child: sidebar,
                        )
                      : sidebar,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget mobileBottomNav({
  required BuildContext context,
  required int currentIndex,
  required void Function(int index) onBranchSelected,
}) {
  final bool hostedUi = usesIphoneDuoHostedUi(context);
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      const VoiceCallBar(),
      const OtherAccountCallBar(),
      if (!hostedUi) ...<Widget>[
        Divider(height: 1, color: context.colors.borderColor),
        AppBottomNavBar(
          currentIndex: currentIndex,
          onBranchSelected: onBranchSelected,
        ),
      ],
    ],
  );
}
