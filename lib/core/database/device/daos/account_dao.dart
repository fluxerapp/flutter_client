import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/device/tables/account_summaries.dart';
import 'package:fluxer_app/core/database/device/tables/accounts.dart';
import 'package:fluxer_app/core/database/device/tables/device_state.dart';

part 'account_dao.g.dart';

const int _kDeviceStateId = 1;

@DriftAccessor(tables: [Accounts, DeviceState, AccountSummaries])
class AccountDao extends DatabaseAccessor<DeviceDatabase>
    with _$AccountDaoMixin {
  AccountDao(super.attachedDatabase);

  Future<List<AccountRow>> getAccounts() =>
      (select(accounts)..orderBy([
            (Accounts table) => OrderingTerm.desc(table.lastFocusedAt),
          ]))
          .get();

  Future<AccountRow?> getAccount(String userId) => (select(
    accounts,
  )..where((Accounts table) => table.userId.equals(userId))).getSingleOrNull();

  Future<String?> getActiveUserId() async {
    final DeviceStateRow? state =
        await (select(deviceState)
              ..where((DeviceState table) => table.id.equals(_kDeviceStateId)))
            .getSingleOrNull();
    return state?.activeUserId;
  }

  Future<void> setActiveUserId(String? userId) => transaction(() async {
    await into(deviceState).insertOnConflictUpdate(
      DeviceStateCompanion.insert(
        id: const Value(_kDeviceStateId),
        activeUserId: Value(userId),
      ),
    );
    if (userId != null) {
      await (update(accounts)
            ..where((Accounts table) => table.userId.equals(userId)))
          .write(AccountsCompanion(lastFocusedAt: Value(DateTime.now())));
    }
  });

  Future<String?> getNextValidUserId({String? except}) async {
    for (final AccountRow account in await getAccounts()) {
      if (account.isValid && account.userId != except) {
        return account.userId;
      }
    }
    return null;
  }

  Future<void> saveAccount({
    required String userId,
    String? username,
    String? discriminator,
    String? avatar,
    String? instanceSnapshotJson,
  }) => into(accounts).insertOnConflictUpdate(
    AccountsCompanion.insert(
      userId: userId,
      username: Value(username),
      discriminator: Value(discriminator),
      avatar: Value(avatar),
      instanceSnapshotJson: Value(instanceSnapshotJson),
      isValid: const Value(true),
      lastFocusedAt: Value(DateTime.now()),
    ),
  );

  Future<String?> getInstanceSnapshotJson(String userId) async =>
      (await getAccount(userId))?.instanceSnapshotJson;

  Future<void> updateInstance({
    required String userId,
    required String instanceSnapshotJson,
  }) =>
      (update(
        accounts,
      )..where((Accounts table) => table.userId.equals(userId))).write(
        AccountsCompanion(instanceSnapshotJson: Value(instanceSnapshotJson)),
      );

  Future<void> updateProfile({
    required String userId,
    required String? username,
    required String? discriminator,
    required String? avatar,
    required String? email,
    required String? globalName,
  }) =>
      (update(
        accounts,
      )..where((Accounts table) => table.userId.equals(userId))).write(
        AccountsCompanion(
          username: Value(username),
          globalName: Value(globalName),
          discriminator: Value(discriminator),
          avatar: Value(avatar),
          email: Value(email),
        ),
      );

  Future<void> markInvalid(String userId) =>
      (update(accounts)..where((Accounts table) => table.userId.equals(userId)))
          .write(const AccountsCompanion(isValid: Value(false)));

  Future<void> removeAccount(String userId) => transaction(() async {
    await (delete(
      accounts,
    )..where((Accounts table) => table.userId.equals(userId))).go();
    await (delete(
      accountSummaries,
    )..where((AccountSummaries table) => table.userId.equals(userId))).go();
    await (update(deviceState)
          ..where((DeviceState table) => table.activeUserId.equals(userId)))
        .write(const DeviceStateCompanion(activeUserId: Value(null)));
  });

  Stream<Map<String, AccountSummaryRow>> watchSummaries() =>
      select(accountSummaries).watch().map(
        (List<AccountSummaryRow> rows) => <String, AccountSummaryRow>{
          for (final AccountSummaryRow row in rows) row.userId: row,
        },
      );

  Future<void> saveSummary({
    required String userId,
    required int mentionCount,
    required bool hasUnread,
  }) => transaction(() async {
    if (await getAccount(userId) == null) {
      return;
    }
    final AccountSummaryRow? saved =
        await (select(accountSummaries)
              ..where((AccountSummaries table) => table.userId.equals(userId)))
            .getSingleOrNull();
    if (saved?.mentionCount == mentionCount && saved?.hasUnread == hasUnread) {
      return;
    }
    await into(accountSummaries).insertOnConflictUpdate(
      AccountSummariesCompanion.insert(
        userId: userId,
        mentionCount: Value(mentionCount),
        hasUnread: Value(hasUnread),
      ),
    );
  });
}
