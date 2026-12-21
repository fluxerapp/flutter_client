import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';

AccountEntry testAccountEntry(
  String id, {
  String? name,
  String? domain,
  bool current = false,
  bool valid = true,
  int mentions = 0,
  bool unread = false,
  DateTime? callSince,
  AccountLoadState loadState = AccountLoadState.ready,
}) => AccountEntry(
  account: StoredAccount(
    userId: id,
    isValid: valid,
    mediaBaseUrl: 'https://media.example',
    username: id,
    globalName: name ?? id,
    displayDomain: domain,
  ),
  loadState: loadState,
  isCurrent: current,
  mentionCount: mentions,
  hasUnread: unread,
  callSince: callSince,
);

List<Override> accountEntriesOverrides(List<AccountEntry> entries) =>
    <Override>[
      accountTabsEnabledProvider.overrideWithValue(true),
      accountEntriesProvider.overrideWithValue(entries),
      accountSessionsRevisionProvider.overrideWithBuild((_, _) => 0),
    ];
