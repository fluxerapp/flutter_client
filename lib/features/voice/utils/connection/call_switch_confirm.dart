import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

Future<String?> accountCallChannelName(AccountSession session) async {
  final String? channelId = session.container
      .read(voiceSessionProvider)
      .channelId;
  if (channelId == null) {
    return null;
  }
  final channel = await session.database.channelDao.getChannelById(channelId);
  final String? name = channel?.name.trim();
  return name == null || name.isEmpty ? null : name;
}

Future<StoredAccount?> accountOfSession(AccountSession session) async {
  await session.container.read(accountManagerProvider.notifier).loadAccounts();
  return session.container
      .read(accountManagerProvider)
      .accounts
      .where((StoredAccount account) => account.userId == session.accountId)
      .firstOrNull;
}

Future<bool> confirmCallSwitch(AccountSession holder) async {
  final (String? channel, StoredAccount? account) = await (
    accountCallChannelName(holder),
    accountOfSession(holder),
  ).wait;
  final BuildContext? context = rootNavigatorKey.currentContext;
  if (context == null || !context.mounted || account == null) {
    return false;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final bool? confirmed = await FluxerConfirmModal.show(
    context,
    title: l10n.callSwitchTitle,
    description: channel == null
        ? l10n.callSwitchBodyNoChannel(
            account.identifier,
            account.instanceDomain,
          )
        : l10n.callSwitchBody(
            channel,
            account.identifier,
            account.instanceDomain,
          ),
    confirmLabel: l10n.callSwitchConfirm,
    onConfirm: () {},
  );
  return confirmed ?? false;
}

Future<bool> confirmLeaveAccountCall(
  BuildContext context,
  AccountSession session,
) async {
  final (String? channel, StoredAccount? account) = await (
    accountCallChannelName(session),
    accountOfSession(session),
  ).wait;
  if (!context.mounted || account == null) {
    return false;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final bool? confirmed = await FluxerConfirmModal.show(
    context,
    title: l10n.callLeaveTitle,
    description: channel == null
        ? l10n.callLeaveBodyNoChannel(account.identifier)
        : l10n.callLeaveBody(account.identifier, channel),
    confirmLabel: l10n.callLeaveConfirm,
    isDanger: true,
    onConfirm: () {},
  );
  return confirmed ?? false;
}
