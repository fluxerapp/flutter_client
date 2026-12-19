import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String accountEntrySemanticLabel(
  AccountEntry entry,
  FluxerLocalizations l10n, {
  bool showsUnloaded = true,
}) => <String>[
  l10n.accountsRailNameOnHost(
    entry.account.displayName,
    entry.account.instanceDomain,
  ),
  ?accountEntryActivityLabel(entry, l10n),
  if (entry.callSince != null) l10n.accountsRailInCall,
  if (showsUnloaded ||
      entry.loadState != AccountLoadState.unloaded ||
      !entry.account.isValid)
    ?accountEntryStateLabel(entry, l10n),
].join(', ');

String? accountEntryActivityLabel(
  AccountEntry entry,
  FluxerLocalizations l10n,
) {
  if (entry.mentionCount > 0) {
    return l10n.accountsRailMentions(entry.mentionCount);
  }
  return entry.hasUnread ? l10n.accountsRailUnread : null;
}

String? accountEntryStateLabel(AccountEntry entry, FluxerLocalizations l10n) {
  if (!entry.account.isValid) {
    return l10n.accountExpired;
  }
  return switch (entry.loadState) {
    AccountLoadState.failed => l10n.accountsRailStopped,
    AccountLoadState.unloaded => l10n.accountsRailNotLoaded,
    AccountLoadState.loading || AccountLoadState.ready => null,
  };
}
