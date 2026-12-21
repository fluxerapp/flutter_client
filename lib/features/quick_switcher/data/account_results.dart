import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/quick_switcher/data/other_account_results.dart';
import 'package:fluxer_app/features/quick_switcher/domain/other_account_index.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

List<QuickSwitcherResult> generateQuickSwitcherAccountResults({
  required String search,
  required List<StoredAccount> accounts,
  required FluxerLocalizations l10n,
  List<QuickSwitcherOtherAccountIndex> loaded =
      const <QuickSwitcherOtherAccountIndex>[],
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
  final List<QuickSwitcherResult> destinations =
      generateOtherAccountDestinationResults(
        search: search,
        accounts: loaded,
        l10n: l10n,
      );
  if (matches.isEmpty && destinations.isEmpty) {
    return const <QuickSwitcherResult>[];
  }
  return <QuickSwitcherResult>[
    QuickSwitcherHeaderResult(title: l10n.quickSwitcherSectionOtherAccounts),
    ...matches,
    ...destinations,
  ];
}
