import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/material_ui.dart';

class ShellNavigatorKeys {
  ShellNavigatorKeys();

  static ShellNavigatorKeys current = ShellNavigatorKeys();

  final GlobalKey<NavigatorState> root = GlobalKey<NavigatorState>(
    debugLabel: 'root',
  );
  final GlobalKey<NavigatorState> home = GlobalKey<NavigatorState>(
    debugLabel: 'home',
  );
  final GlobalKey<NavigatorState> notifications = GlobalKey<NavigatorState>(
    debugLabel: 'notifications',
  );
  final GlobalKey<NavigatorState> you = GlobalKey<NavigatorState>(
    debugLabel: 'you',
  );
  final GlobalKey<NavigatorState> tabOverlay = GlobalKey<NavigatorState>(
    debugLabel: 'shellTabOverlay',
  );

  late final List<GlobalKey<NavigatorState>> branches =
      List<GlobalKey<NavigatorState>>.unmodifiable(<GlobalKey<NavigatorState>>[
        home,
        notifications,
        you,
      ]);
}

final Provider<ShellNavigatorKeys> shellNavigatorKeysProvider =
    Provider<ShellNavigatorKeys>((Ref ref) => ShellNavigatorKeys.current);

GlobalKey<NavigatorState> get rootNavigatorKey =>
    ShellNavigatorKeys.current.root;

GlobalKey<NavigatorState> get shellTabOverlayNavigatorKey =>
    ShellNavigatorKeys.current.tabOverlay;

List<GlobalKey<NavigatorState>> get shellBranchNavigatorKeys =>
    ShellNavigatorKeys.current.branches;
