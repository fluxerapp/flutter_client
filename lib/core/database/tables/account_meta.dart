import 'package:drift/drift.dart';

@DataClassName('AccountMetaRow')
class AccountMeta extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get userId => text()();
  IntColumn get shellCacheGeneration => integer().nullable()();
  DateTimeColumn get shellCacheLiveAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
