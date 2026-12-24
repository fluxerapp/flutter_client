import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show VoidCallback;
import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/tray/linux_status_notifier_icon.dart';
import 'package:fluxer_app/core/desktop/tray/native_status_icon.dart';
import 'package:fluxer_app/core/desktop/tray/status_icon.dart';
import 'package:fluxer_app/core/desktop/tray/status_notifier_host_provider.dart';
import 'package:fluxer_app/core/desktop/tray/tray_actions.dart';
import 'package:fluxer_app/core/desktop/tray/tray_icon.dart';
import 'package:fluxer_app/core/desktop/tray/tray_menu.dart';
import 'package:fluxer_app/core/desktop/tray/tray_state.dart';
import 'package:fluxer_app/core/desktop/window/main_window.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';
import 'package:window_manager/window_manager.dart';

// Plasma registers its tray host seconds after kded starts the watcher at
// login, and a restarted panel re-registers within a few seconds.
const Duration _kTrayHostGrace = Duration(seconds: 10);

class DesktopTray with WindowListener {
  DesktopTray._(this._container, this._createIcon) {
    _actions = _actionsFor(_container);
  }

  DesktopTrayActions _actionsFor(ProviderContainer container) =>
      DesktopTrayActions(container, showWindow: _showWindow, quit: _quit);

  static void rebind(ProviderContainer container) {
    final DesktopTray? tray = _instance;
    if (tray == null || identical(tray._container, container)) {
      return;
    }
    for (final ProviderSubscription<Object?> subscription
        in tray._subscriptions) {
      subscription.close();
    }
    tray
      .._subscriptions.clear()
      .._container = container
      .._actions = tray._actionsFor(container)
      .._attach()
      .._rebuildMenu(tray._menuState);
  }

  static DesktopTray? _instance;

  ProviderContainer _container;
  final List<ProviderSubscription<Object?>> _subscriptions =
      <ProviderSubscription<Object?>>[];
  final StatusIconFactory _createIcon;
  late DesktopTrayActions _actions;
  StatusIcon? _icon;
  int _trayGeneration = 0;
  bool _trayVisible = false;
  bool _quitting = false;
  bool _trayHostAvailable = false;
  Timer? _trayHostLossTimer;
  ({bool colored, MonochromeTrayIconTone tone, DesktopTrayBadge badge})?
  _iconStyle;
  String? _visibilityLabelShown;

  static StatusIcon _defaultCreateIcon({required VoidCallback onActivated}) =>
      Platform.isLinux
      ? LinuxStatusNotifierIcon.create(onActivated: onActivated)
      : NativeStatusIcon.create(onActivated: onActivated);

  static Future<void> start(
    ProviderContainer container, {
    StatusIconFactory createIcon = _defaultCreateIcon,
  }) async {
    if (_instance != null) {
      return;
    }
    final DesktopTray tray = DesktopTray._(container, createIcon);
    _instance = tray;
    await tray._start();
  }

  static void quit(ProviderContainer container) {
    final DesktopTray? tray = _instance;
    if (tray == null) {
      unawaited(quitDesktopApp(container));
      return;
    }
    tray._quit();
  }

  DesktopBehaviorPreferencesState get _preferences =>
      _container.read(desktopBehaviorPreferencesProvider);

  DesktopTrayMenuState get _menuState =>
      _container.read(desktopTrayMenuStateProvider);

  Future<void> _start() async {
    windowManager.addListener(this);
    desktopMainWindow.addListener(_syncVisibilityLabel);
    WidgetsBinding.instance.addPostFrameCallback((_) => _attach());
  }

  void _attach() {
    _subscriptions
      ..add(
        _container.listen<DesktopBehaviorPreferencesState>(
          desktopBehaviorPreferencesProvider,
          (_, next) => _applyPreferences(next),
        ),
      )
      ..add(
        _container.listen<DesktopTrayMenuState>(
          desktopTrayMenuStateProvider,
          (_, next) => _rebuildMenu(next),
        ),
      );
    if (Platform.isLinux) {
      _subscriptions.add(
        _container.listen<AsyncValue<bool>>(
          statusNotifierHostRegisteredProvider,
          (_, next) => _onTrayHostChanged(next),
        ),
      );
    }
    _applyPreferences(_preferences);
  }

  void _applyPreferences(DesktopBehaviorPreferencesState preferences) {
    if (!preferences.showTrayIcon) {
      _disposeTray();
    } else if (!_trayVisible) {
      unawaited(_createTray());
    } else {
      unawaited(_refreshIcon());
    }
  }

  ({bool colored, MonochromeTrayIconTone tone, DesktopTrayBadge badge})
  _currentIconStyle() => (
    colored: _preferences.coloredTrayIcon,
    tone: _preferences.monochromeTrayIconTone,
    badge: _menuState.badge,
  );

  Future<void> _refreshIcon() async {
    final ({bool colored, MonochromeTrayIconTone tone, DesktopTrayBadge badge})
    style = _currentIconStyle();
    if (style == _iconStyle) {
      return;
    }
    _iconStyle = style;
    final String iconPath = await resolveDesktopTrayIcon(
      _preferences,
      badge: style.badge,
    );
    final StatusIcon? icon = _icon;
    if (icon == null) {
      return;
    }
    _guard(
      'update icon',
      () => icon.setIcon(iconPath, template: Platform.isMacOS),
    );
  }

  Future<void> _createTray() async {
    _trayVisible = true;
    final int generation = ++_trayGeneration;
    final ({bool colored, MonochromeTrayIconTone tone, DesktopTrayBadge badge})
    style = _currentIconStyle();
    _iconStyle = style;
    StatusIcon? icon;
    try {
      final String iconPath = await resolveDesktopTrayIcon(
        _preferences,
        badge: style.badge,
      );
      if (!_trayVisible || generation != _trayGeneration) {
        return;
      }
      icon = _createIcon(onActivated: _toggleWindow)
        ..setIcon(iconPath, template: Platform.isMacOS);
    } on Object catch (error, stackTrace) {
      if (generation == _trayGeneration) {
        _trayVisible = false;
      }
      if (icon != null) {
        _guard('destroy', icon.dispose);
      }
      talker.error(
        '[DesktopTray] Unable to create tray icon',
        error,
        stackTrace,
      );
      return;
    }
    _icon = icon;
    _rebuildMenu(_menuState);
    if (_iconStyle != style) {
      _iconStyle = null;
      unawaited(_refreshIcon());
    }
  }

  void _disposeTray() {
    if (_trayVisible) {
      _trayVisible = false;
      _iconStyle = null;
      _visibilityLabelShown = null;
      final StatusIcon? icon = _icon;
      _icon = null;
      if (icon != null) {
        _guard('destroy', icon.dispose);
      }
    }
    if (!_quitting && !isDesktopMainWindowShown()) {
      _showWindow();
    }
  }

  void _rebuildMenu(DesktopTrayMenuState state) {
    final StatusIcon? icon = _icon;
    if (icon == null) {
      return;
    }
    final String visibilityLabel = _visibilityLabel(state);
    _visibilityLabelShown = visibilityLabel;
    final List<StatusMenuEntry> menu = buildDesktopTrayMenu(
      state: state,
      visibilityLabel: visibilityLabel,
      onToggleWindow: _toggleWindow,
      actions: _actions,
    );
    _guard('update menu', () {
      icon
        ..setTooltip(state.tooltip)
        ..setMenu(menu);
    });
    if (_iconStyle != null && _currentIconStyle() != _iconStyle) {
      unawaited(_refreshIcon());
    }
  }

  void _guard(String action, void Function() run) {
    try {
      run();
    } on Object catch (error, stackTrace) {
      talker.warning('[DesktopTray] Failed to $action', error, stackTrace);
    }
  }

  @override
  void onWindowClose() {
    if (_quitting) {
      return;
    }
    if (_preferences.closeToTray && _canHideToTray) {
      _hideWindow();
    } else {
      _quit();
    }
  }

  @override
  void onWindowMinimize() {
    if (_preferences.minimizeToTray && _canHideToTray) {
      _hideWindow();
    }
  }

  // Without a StatusNotifier host the Linux icon is never drawn, so a hidden
  // window would have no way back.
  bool get _canHideToTray =>
      _trayVisible && (!Platform.isLinux || _trayHostAvailable);

  void _onTrayHostChanged(AsyncValue<bool> host) {
    if (host.isLoading || _quitting) {
      return;
    }
    if (host.value ?? false) {
      _trayHostLossTimer?.cancel();
      _trayHostLossTimer = null;
      _trayHostAvailable = true;
    } else {
      _trayHostLossTimer ??= Timer(_kTrayHostGrace, _onTrayHostLost);
    }
  }

  void _onTrayHostLost() {
    _trayHostLossTimer = null;
    _trayHostAvailable = false;
    if (!desktopMainWindow.isVisible) {
      _showWindow();
    }
  }

  String _visibilityLabel(DesktopTrayMenuState state) {
    return isDesktopMainWindowShown()
        ? state.l10n.desktopTrayHide(state.productName)
        : state.l10n.desktopTrayShow(state.productName);
  }

  void _syncVisibilityLabel() {
    if (_trayVisible && _visibilityLabel(_menuState) != _visibilityLabelShown) {
      _rebuildMenu(_menuState);
    }
  }

  void _showWindow() {
    revealDesktopMainWindow();
  }

  void _hideWindow() {
    hideDesktopMainWindow();
  }

  void _toggleWindow() {
    if (isDesktopMainWindowShown()) {
      _hideWindow();
    } else {
      _showWindow();
    }
  }

  void _quit() {
    if (_quitting) {
      return;
    }
    _quitting = true;
    _trayHostLossTimer?.cancel();
    _trayHostLossTimer = null;
    _disposeTray();
    unawaited(quitDesktopApp(_container));
  }
}
