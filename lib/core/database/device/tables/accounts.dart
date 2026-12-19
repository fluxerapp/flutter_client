import 'package:drift/drift.dart';

@DataClassName('AccountRow')
class Accounts extends Table {
  TextColumn get userId => text()();
  TextColumn get username => text().nullable()();
  TextColumn get globalName => text().nullable()();
  TextColumn get discriminator => text().nullable()();
  TextColumn get avatar => text().nullable()();
  TextColumn get email => text().nullable()();
  BoolColumn get isValid => boolean().withDefault(const Constant(true))();
  TextColumn get instanceSnapshotJson => text().nullable()();
  DateTimeColumn get lastFocusedAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {userId};
}
