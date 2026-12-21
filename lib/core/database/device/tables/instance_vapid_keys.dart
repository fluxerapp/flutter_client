import 'package:drift/drift.dart';

@DataClassName('InstanceVapidKeyRow')
class InstanceVapidKeys extends Table {
  TextColumn get instanceId => text()();
  TextColumn get publicKey => text()();

  @override
  Set<Column> get primaryKey => {instanceId};
}
