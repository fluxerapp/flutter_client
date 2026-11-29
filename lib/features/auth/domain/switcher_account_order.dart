import 'package:fluxer_app/features/auth/domain/stored_account.dart';

List<StoredAccount> switcherAccountOrder(
  List<StoredAccount> accounts, {
  List<String> savedOrder = const <String>[],
}) {
  final DateTime epoch = DateTime.fromMillisecondsSinceEpoch(0);
  int rank(StoredAccount account) {
    final int index = savedOrder.indexOf(account.userId);
    return index < 0 ? savedOrder.length : index;
  }

  return List<StoredAccount>.from(accounts)
    ..sort((StoredAccount a, StoredAccount b) {
      final int bySaved = rank(a).compareTo(rank(b));
      if (bySaved != 0) {
        return bySaved;
      }
      final int byCreated = (a.createdAt ?? epoch).compareTo(
        b.createdAt ?? epoch,
      );
      return byCreated != 0 ? byCreated : a.userId.compareTo(b.userId);
    });
}

List<String> movedAccountOrder(
  List<StoredAccount> ordered, {
  required String userId,
  required int toIndex,
}) {
  final List<String> ids = <String>[
    for (final StoredAccount account in ordered) account.userId,
  ];
  final int from = ids.indexOf(userId);
  if (from < 0) {
    return ids;
  }
  ids.removeAt(from);
  ids.insert(toIndex.clamp(0, ids.length), userId);
  return ids;
}
