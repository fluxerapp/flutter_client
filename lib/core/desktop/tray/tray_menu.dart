import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/desktop/tray/status_icon.dart';
import 'package:fluxer_app/core/desktop/tray/tray_actions.dart';
import 'package:fluxer_app/core/desktop/tray/tray_state.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/profile/domain/presence_status_labels.dart';
import 'package:fluxer_app/features/profile/presentation/sheets/status_change_sheet.dart';
import 'package:fluxer_app/features/profile/providers/user_status_service.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

List<StatusMenuEntry> buildDesktopTrayMenu({
  required DesktopTrayMenuState state,
  required String visibilityLabel,
  required VoidCallback onToggleWindow,
  required DesktopTrayActions actions,
}) {
  final _MenuBuilder builder = _MenuBuilder();
  builder
    ..item(builder.root, visibilityLabel, onToggleWindow)
    ..accountSection(state, actions)
    ..voiceSection(state, actions)
    ..appSection(state, actions);
  return builder.root;
}

class _MenuBuilder {
  final List<StatusMenuEntry> root = <StatusMenuEntry>[];

  void item(
    List<StatusMenuEntry> target,
    String label,
    VoidCallback onClick, {
    bool? checked,
  }) {
    target.add(
      StatusMenuAction(
        label: label,
        checked: checked,
        onSelected: () => _runMenuAction(onClick),
      ),
    );
  }

  List<StatusMenuEntry> submenu(String label) {
    final List<StatusMenuEntry> entries = <StatusMenuEntry>[];
    root.add(StatusMenuSubmenu(label: label, entries: entries));
    return entries;
  }

  void separator(List<StatusMenuEntry> target) {
    target.add(const StatusMenuSeparator());
  }

  void accountSection(DesktopTrayMenuState state, DesktopTrayActions actions) {
    if (!state.signedIn) {
      return;
    }
    final FluxerLocalizations l10n = state.l10n;
    item(root, l10n.desktopTrayOpenSettings, actions.openSettings);
    separator(root);
    final List<StatusMenuEntry> statusMenu = submenu(l10n.desktopTrayStatus);
    for (final PresenceStatus status in kSelectablePresenceStatuses) {
      final String value = status.json ?? 'online';
      item(
        statusMenu,
        presenceStatusLabel(value, l10n),
        () => actions.setStatus(status),
        checked: state.presenceStatus == value,
      );
    }
    if (state.accounts.isEmpty) {
      return;
    }
    final List<StatusMenuEntry> accountsMenu = submenu(
      l10n.desktopTrayAccounts,
    );
    for (final DesktopTrayAccount account in state.accounts) {
      item(
        accountsMenu,
        account.label,
        () => unawaited(actions.switchAccount(account.userId)),
        checked: account.isCurrent,
      );
    }
    separator(accountsMenu);
    item(accountsMenu, l10n.accountManageTitle, actions.openAccountSwitcher);
  }

  void voiceSection(DesktopTrayMenuState state, DesktopTrayActions actions) {
    if (!state.inVoice) {
      return;
    }
    final FluxerLocalizations l10n = state.l10n;
    final String? channelLabel = state.voiceChannelLabel;
    separator(root);
    item(
      root,
      state.selfMute ? l10n.desktopTrayUnmuteMic : l10n.desktopTrayMuteMic,
      actions.toggleMute,
    );
    item(
      root,
      state.selfDeaf ? l10n.desktopTrayUndeafen : l10n.desktopTrayDeafen,
      actions.toggleDeafen,
    );
    item(
      root,
      channelLabel == null
          ? l10n.desktopTrayDisconnectVoice
          : l10n.desktopTrayDisconnectFrom(channelLabel),
      actions.disconnectVoice,
    );
  }

  void appSection(DesktopTrayMenuState state, DesktopTrayActions actions) {
    final FluxerLocalizations l10n = state.l10n;
    separator(root);
    if (state.updaterEnabled) {
      if (state.updateAvailable) {
        item(
          root,
          l10n.desktopTrayUpdateNow(state.productName),
          actions.applyUpdate,
        );
      }
      item(root, l10n.desktopTrayCheckForUpdates, actions.checkForUpdates);
    }
    item(
      root,
      l10n.desktopTrayCopyBuildInfo,
      () => unawaited(actions.copyBuildInfo()),
    );
    separator(root);
    item(
      root,
      l10n.desktopTrayRestart(state.productName),
      () => unawaited(actions.restart()),
    );
    item(root, l10n.desktopTrayQuit(state.productName), actions.quit);
  }
}

void _runMenuAction(VoidCallback action) {
  void run() {
    try {
      action();
    } on Object catch (error, stackTrace) {
      talker.error('[DesktopTray] Menu action failed', error, stackTrace);
    }
  }

  if (Platform.isLinux) {
    Timer(const Duration(milliseconds: 25), run);
  } else {
    Timer.run(run);
  }
}
