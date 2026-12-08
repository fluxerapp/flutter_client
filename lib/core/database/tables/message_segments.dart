import 'package:drift/drift.dart';

class MessageSegments extends Table {
  TextColumn get channelId => text()();
  IntColumn get oldest => integer()();
  IntColumn get newest => integer()();

  @override
  Set<Column> get primaryKey => {channelId, oldest};
}
