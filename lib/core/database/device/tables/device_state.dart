import 'package:drift/drift.dart';

@DataClassName('DeviceStateRow')
class DeviceState extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get activeUserId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
