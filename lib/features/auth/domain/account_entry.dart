import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';

class AccountEntry {
  const AccountEntry({
    required this.account,
    required this.loadState,
    required this.isCurrent,
    this.mentionCount = 0,
    this.hasUnread = false,
    this.callSince,
  });

  final StoredAccount account;
  final AccountLoadState loadState;
  final bool isCurrent;
  final int mentionCount;
  final bool hasUnread;
  final DateTime? callSince;

  bool get isDimmed =>
      !account.isValid ||
      loadState == AccountLoadState.unloaded ||
      loadState == AccountLoadState.failed;
}

List<List<AccountEntry>> groupAccountEntries(List<AccountEntry> entries) {
  final Map<String, List<AccountEntry>> groups = <String, List<AccountEntry>>{};
  for (final AccountEntry entry in entries) {
    groups
        .putIfAbsent(entry.account.instanceDomain, () => <AccountEntry>[])
        .add(entry);
  }
  final List<List<AccountEntry>> ordered = groups.values.toList();
  final int official = ordered.indexWhere(
    (List<AccountEntry> group) => group.first.account.isOfficialInstance,
  );
  if (official > 0) {
    ordered.insert(0, ordered.removeAt(official));
  }
  return ordered;
}

final RegExp _ipHost = RegExp(r'^(\[.*\]|\d{1,3}(\.\d{1,3}){3})(:\d+)?$');

const int _kShortSecondLevelLabel = 3;

String instanceShortName(String host) {
  if (_ipHost.hasMatch(host)) {
    return host;
  }
  final List<String> labels = host
      .replaceFirst(RegExp(r':\d+$'), '')
      .split('.')
      .where((String label) => label.isNotEmpty)
      .toList();
  if (labels.length < 2) {
    return host;
  }
  final String secondLevel = labels[labels.length - 2];
  return labels.length >= 3 && secondLevel.length <= _kShortSecondLevelLabel
      ? labels[labels.length - 3]
      : secondLevel;
}

Map<String, String> instanceGroupLabels(Iterable<AccountEntry> entries) {
  final Set<String> hosts = <String>{
    for (final AccountEntry entry in entries)
      if (!entry.account.isOfficialInstance) entry.account.instanceDomain,
  };
  final Map<String, int> uses = <String, int>{};
  for (final String host in hosts) {
    uses.update(
      instanceShortName(host),
      (int count) => count + 1,
      ifAbsent: () => 1,
    );
  }
  return <String, String>{
    for (final String host in hosts)
      host: uses[instanceShortName(host)]! > 1 ? host : instanceShortName(host),
  };
}
