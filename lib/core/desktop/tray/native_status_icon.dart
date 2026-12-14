import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/desktop/tray/status_icon.dart';
import 'package:path/path.dart' as p;
import 'package:tray_manager/tray_manager.dart' as native;

class NativeStatusIcon implements StatusIcon {
  NativeStatusIcon._(this._icon, this._onActivated) {
    _icon.setContextMenuTrigger(
      Platform.isMacOS
          ? native.ContextMenuTrigger.clicked
          : native.ContextMenuTrigger.rightClicked,
    );
    _listenerId = _icon.addListener(_onEvent);
  }

  static StatusIcon create({required VoidCallback onActivated}) {
    final native.TrayIcon? icon = native.TrayIcon.create();
    if (icon == null) {
      throw StateError('Unable to create the tray icon');
    }
    return NativeStatusIcon._(icon, onActivated);
  }

  final native.TrayIcon _icon;
  final VoidCallback _onActivated;
  late final native.ListenerId _listenerId;
  native.Image? _image;
  _NativeMenu? _menu;

  void _onEvent(native.TrayIconEvent event) {
    switch (event) {
      case native.TrayIconClickedEvent():
        if (!Platform.isMacOS) {
          _onActivated();
        }
      case native.TrayIconRightClickedEvent():
        if (Platform.isMacOS) {
          _icon.openContextMenu();
        }
      case native.TrayIconDoubleClickedEvent():
        break;
    }
  }

  @override
  void setIcon(String path, {required bool template}) {
    final native.Image? image = p.isAbsolute(path)
        ? native.Image.fromFile(path)
        : native.ImageAsset.fromAsset(path);
    if (image == null) {
      throw ArgumentError.value(path, 'path', 'Unable to load tray icon');
    }
    _icon
      ..isIconTemplate = template
      ..icon = image
      ..setVisible(true);
    _image?.dispose();
    _image = image;
  }

  @override
  void setTooltip(String? tooltip) {
    _icon.setTooltip(tooltip);
  }

  @override
  void setMenu(List<StatusMenuEntry> entries) {
    final _NativeMenu menu = _NativeMenu(entries);
    _icon.setContextMenu(menu.root);
    _menu?.dispose();
    _menu = menu;
  }

  @override
  void dispose() {
    _icon
      ..removeListener(_listenerId)
      ..setVisible(false)
      ..setContextMenu(null)
      ..dispose();
    _menu?.dispose();
    _menu = null;
    _image?.dispose();
    _image = null;
  }
}

class _NativeMenu {
  _NativeMenu(List<StatusMenuEntry> entries) {
    root = _build(entries);
  }

  late final native.Menu root;
  final List<native.Menu> _menus = <native.Menu>[];
  final List<native.MenuItem> _items = <native.MenuItem>[];
  final List<(native.MenuItem, native.ListenerId)> _listeners =
      <(native.MenuItem, native.ListenerId)>[];

  native.Menu _build(List<StatusMenuEntry> entries) {
    final native.Menu? menu = native.Menu.create();
    if (menu == null) {
      throw StateError('Unable to create the tray menu');
    }
    _menus.add(menu);
    for (final StatusMenuEntry entry in entries) {
      switch (entry) {
        case StatusMenuSeparator():
          menu.addSeparator();
        case StatusMenuSubmenu(:final String label, :final entries):
          final native.MenuItem item = _createItem(
            label,
            native.MenuItemType.submenu,
          )..submenu = _build(entries);
          menu.addItem(item);
        case StatusMenuAction(
          :final String label,
          :final bool? checked,
          :final VoidCallback onSelected,
        ):
          final native.MenuItemState? state = checked == null
              ? null
              : checked
              ? native.MenuItemState.checked
              : native.MenuItemState.unchecked;
          final native.MenuItem item = _createItem(
            label,
            state == null
                ? native.MenuItemType.normal
                : native.MenuItemType.checkbox,
          );
          if (state != null) {
            item.state = state;
          }
          final native.ListenerId listenerId = item.addListener((
            native.MenuEvent event,
          ) {
            if (event is! native.MenuItemClickedEvent) {
              return;
            }
            if (state != null) {
              item.state = state;
            }
            onSelected();
          });
          _listeners.add((item, listenerId));
          menu.addItem(item);
      }
    }
    return menu;
  }

  native.MenuItem _createItem(String label, native.MenuItemType type) {
    final native.MenuItem? item = native.MenuItem.createWithLabelAndType(
      label,
      type,
    );
    if (item == null) {
      throw StateError('Unable to create the tray menu item $label');
    }
    _items.add(item);
    return item;
  }

  void dispose() {
    for (final (native.MenuItem item, native.ListenerId listenerId)
        in _listeners) {
      item.removeListener(listenerId);
    }
    _listeners.clear();
    for (final native.MenuItem item in _items) {
      item.dispose();
    }
    _items.clear();
    for (final native.Menu menu in _menus) {
      menu.dispose();
    }
    _menus.clear();
  }
}
