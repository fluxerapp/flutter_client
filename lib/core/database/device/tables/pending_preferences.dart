import 'package:drift/drift.dart';

@DataClassName('PendingPreferencesRow')
class PendingPreferences extends Table {
  TextColumn get userId => text()();
  TextColumn get valuesJson => text()();

  @override
  Set<Column> get primaryKey => {userId};
}
