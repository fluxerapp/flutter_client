import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

List<QuickSwitcherResult> generateQuickSwitcherAccountResults({
  required String search,
  required List<StoredAccount> accounts,
  required FluxerLocalizations l10n,
}) {
  final String query = search.trim().toLowerCase();
  final bool showDomain = accountsSpanSeveralInstances(accounts);
  final List<QuickSwitcherAccountResult> matches = <QuickSwitcherAccountResult>[
    for (final StoredAccount account in accounts)
      if (account.matchesSearch(query))
        QuickSwitcherAccountResult(
          title: showDomain
              ? l10n.quickSwitcherAccountOnHost(
                  account.displayName,
                  account.instanceDomain,
                )
              : account.displayName,
          subtitle: account.isValid
              ? account.identifier
              : l10n.quickSwitcherAccountSessionExpired,
          account: account,
        ),
  ];
  if (matches.isEmpty) {
    return const <QuickSwitcherResult>[];
  }
  return <QuickSwitcherResult>[
    QuickSwitcherHeaderResult(title: l10n.quickSwitcherSectionOtherAccounts),
    ...matches,
  ];
}
