import 'package:flutter/foundation.dart';

sealed class StatusMenuEntry {
  const StatusMenuEntry();
}

final class StatusMenuAction extends StatusMenuEntry {
  const StatusMenuAction({
    required this.label,
    required this.onSelected,
    this.checked,
  });

  final String label;
  final VoidCallback onSelected;
  final bool? checked;
}

final class StatusMenuSubmenu extends StatusMenuEntry {
  const StatusMenuSubmenu({required this.label, required this.entries});

  final String label;
  final List<StatusMenuEntry> entries;
}

final class StatusMenuSeparator extends StatusMenuEntry {
  const StatusMenuSeparator();
}

abstract interface class StatusIcon {
  void setIcon(String path, {required bool template});

  void setTooltip(String? tooltip);

  void setMenu(List<StatusMenuEntry> entries);

  void dispose();
}

typedef StatusIconFactory =
    StatusIcon Function({required VoidCallback onActivated});
