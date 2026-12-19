import 'package:drift/drift.dart';

@DataClassName('AccountSummaryRow')
class AccountSummaries extends Table {
  TextColumn get userId => text()();
  IntColumn get mentionCount => integer().withDefault(const Constant(0))();
  BoolColumn get hasUnread => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {userId};
}
