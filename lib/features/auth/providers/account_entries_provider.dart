import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';

final NotifierProvider<SessionsRevision, int> accountSessionsRevisionProvider =
    NotifierProvider<SessionsRevision, int>(SessionsRevision.new);

class SessionsRevision extends Notifier<int> {
  @override
  int build() {
    final AccountSessionsController? sessions = ref.watch(
      accountSessionsProvider,
    );
    void onChanged() => state = state + 1;
    sessions?.addListener(onChanged);
    ref.onDispose(() => sessions?.removeListener(onChanged));
    return 0;
  }
}

final StreamProvider<Map<String, AccountSummaryRow>> accountSummariesProvider =
    StreamProvider<Map<String, AccountSummaryRow>>(
      (Ref ref) =>
          ref.watch(deviceDatabaseProvider).accountDao.watchSummaries(),
    );

final Provider<List<AccountEntry>> accountEntriesProvider =
    Provider<List<AccountEntry>>((Ref ref) {
      ref.watch(accountSessionsRevisionProvider);
      final AccountSessionsController? sessions = ref.watch(
        accountSessionsProvider,
      );
      final String? currentUserId = ref.watch(currentUserIdProvider);
      final Map<String, AccountSummaryRow> summaries =
          ref.watch(accountSummariesProvider).value ??
          const <String, AccountSummaryRow>{};
      final List<AccountEntry> entries = <AccountEntry>[
        for (final StoredAccount account in ref.watch(switcherAccountsProvider))
          AccountEntry(
            account: account,
            loadState:
                sessions?.loadStateOf(account.userId) ??
                AccountLoadState.unloaded,
            isCurrent: account.userId == currentUserId,
            mentionCount: summaries[account.userId]?.mentionCount ?? 0,
            hasUnread: summaries[account.userId]?.hasUnread ?? false,
            callSince: sessions?.sessionFor(account.userId)?.callSince,
          ),
      ];
      return <AccountEntry>[
        for (final List<AccountEntry> group in groupAccountEntries(entries))
          ...group,
      ];
    });

final Provider<({int mentions, bool unread})> otherAccountsActivityProvider =
    Provider<({int mentions, bool unread})>((Ref ref) {
      int mentions = 0;
      bool unread = false;
      for (final AccountEntry entry in ref.watch(accountEntriesProvider)) {
        if (!entry.isCurrent) {
          mentions += entry.mentionCount;
          unread = unread || entry.hasUnread;
        }
      }
      return (mentions: mentions, unread: unread);
    });

final Provider<bool> accountTabsEnabledProvider = Provider<bool>((Ref ref) {
  ref.watch(accountSessionsRevisionProvider);
  return ref.watch(accountSessionsProvider)?.tabsEnabled ?? false;
});

final Provider<String?> otherAccountInCallProvider = Provider<String?>((
  Ref ref,
) {
  ref.watch(accountSessionsRevisionProvider);
  return ref
      .watch(accountSessionsProvider)
      ?.loaded
      .where(
        (AccountSession session) =>
            session.callSince != null &&
            session.accountId != ref.read(currentUserIdProvider),
      )
      .firstOrNull
      ?.accountId;
});
