import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/domain/switcher_account_order.dart';

StoredAccount _account(String id, int createdDay, {String? globalName}) =>
    StoredAccount(
      userId: id,
      isValid: true,
      mediaBaseUrl: 'https://media.example',
      username: 'user$id',
      globalName: globalName,
      createdAt: DateTime.utc(2026, 1, createdDay),
    );

void main() {
  final List<StoredAccount> accounts = <StoredAccount>[
    _account('c', 3),
    _account('a', 1),
    _account('b', 2),
  ];

  List<String> ids(List<StoredAccount> list) =>
      list.map((StoredAccount a) => a.userId).toList();

  test('orders by date added when no order is saved', () {
    expect(ids(switcherAccountOrder(accounts)), <String>['a', 'b', 'c']);
  });

  test('saved order wins and unknown accounts follow by date', () {
    expect(
      ids(switcherAccountOrder(accounts, savedOrder: <String>['c', 'a'])),
      <String>['c', 'a', 'b'],
    );
  });

  test('movedAccountOrder moves one account to a new position', () {
    final List<StoredAccount> ordered = switcherAccountOrder(accounts);
    expect(movedAccountOrder(ordered, userId: 'c', toIndex: 0), <String>[
      'c',
      'a',
      'b',
    ]);
    expect(movedAccountOrder(ordered, userId: 'a', toIndex: 1), <String>[
      'b',
      'a',
      'c',
    ]);
  });

  test('display name prefers the global name and keeps the username tag', () {
    final StoredAccount account = _account('a', 1, globalName: 'Elias');
    expect(account.displayName, 'Elias');
    expect(account.identifier, 'usera');
  });
}
