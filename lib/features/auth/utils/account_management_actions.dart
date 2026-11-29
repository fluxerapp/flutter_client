import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/add_account_screen.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> confirmAccountSignOut(
  BuildContext context,
  WidgetRef ref,
  StoredAccount account, {
  required bool isCurrent,
}) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  await FluxerConfirmModal.show(
    context,
    title: l10n.accountSignOutTitle(account.identifier),
    description: l10n.accountRemoveDescription,
    confirmLabel: l10n.signOut,
    isDanger: true,
    onConfirm: () {
      final AccountManager manager = ref.read(accountManagerProvider.notifier);
      if (isCurrent) {
        unawaited(manager.signOut(account.userId));
      } else {
        unawaited(manager.removeAccount(account.userId));
      }
    },
  );
}

Future<void> openAddAccountScreen({StoredAccount? expiredAccount}) async {
  final BuildContext? rootContext = rootNavigatorKey.currentContext;
  if (rootContext == null || !rootContext.mounted) {
    return;
  }
  await Navigator.of(rootContext, rootNavigator: true).push<void>(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => AddAccountScreen(expiredAccount: expiredAccount),
    ),
  );
}
