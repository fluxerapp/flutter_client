import 'package:drift/drift.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/tables/account_meta.dart';

part 'account_meta_dao.g.dart';

const int _kAccountMetaId = 1;

@DriftAccessor(tables: [AccountMeta])
class AccountMetaDao extends DatabaseAccessor<FluxerDatabase>
    with _$AccountMetaDaoMixin {
  AccountMetaDao(super.attachedDatabase);

  Future<AccountMetaRow?> read() =>
      (select(accountMeta)
            ..where((AccountMeta table) => table.id.equals(_kAccountMetaId)))
          .getSingleOrNull();

  Future<void> stampOwner(String userId) => into(accountMeta).insert(
    AccountMetaCompanion.insert(
      id: const Value(_kAccountMetaId),
      userId: userId,
    ),
  );

  Future<void> markShellCacheLive({
    required int generation,
    required DateTime liveAt,
  }) =>
      (update(
        accountMeta,
      )..where((AccountMeta table) => table.id.equals(_kAccountMetaId))).write(
        AccountMetaCompanion(
          shellCacheGeneration: Value(generation),
          shellCacheLiveAt: Value(liveAt),
        ),
      );
}
