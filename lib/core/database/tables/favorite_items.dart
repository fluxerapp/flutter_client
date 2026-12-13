import 'package:drift/drift.dart';

class FavoriteItemsTable extends Table {
  TextColumn get id => text()();
  TextColumn get data => text()();

  @override
  String get tableName => 'favorite_items';

  @override
  Set<Column> get primaryKey => {id};
}

class FavoriteItemsVersionTable extends Table {
  TextColumn get userId => text()();
  TextColumn get version => text()();

  @override
  String get tableName => 'favorite_items_version';

  @override
  Set<Column> get primaryKey => {userId};
}
