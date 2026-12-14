import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/desktop/tray/status_icon.dart';

class FakeStatusIcons {
  final List<FakeStatusIcon> created = <FakeStatusIcon>[];

  StatusIcon create({required VoidCallback onActivated}) {
    final FakeStatusIcon icon = FakeStatusIcon(onActivated);
    created.add(icon);
    return icon;
  }

  FakeStatusIcon get last => created.last;
}

class FakeStatusIcon implements StatusIcon {
  FakeStatusIcon(this.onActivated);

  final VoidCallback onActivated;
  final List<String> calls = <String>[];
  String? iconPath;
  String? tooltip;
  List<StatusMenuEntry> menu = const <StatusMenuEntry>[];
  bool disposed = false;

  List<String> get menuLabels => <String>[
    for (final StatusMenuEntry entry in menu)
      switch (entry) {
        StatusMenuAction(:final String label) => label,
        StatusMenuSubmenu(:final String label) => label,
        StatusMenuSeparator() => '',
      },
  ];

  @override
  void setIcon(String path, {required bool template}) {
    calls.add('setIcon');
    iconPath = path;
  }

  @override
  void setTooltip(String? tooltip) {
    calls.add('setTooltip');
    this.tooltip = tooltip;
  }

  @override
  void setMenu(List<StatusMenuEntry> entries) {
    calls.add('setMenu');
    menu = entries;
  }

  @override
  void dispose() {
    calls.add('dispose');
    disposed = true;
  }
}
