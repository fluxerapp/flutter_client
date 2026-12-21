import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_dart/export.dart';

class SavedMessagesRepository {
  SavedMessagesRepository({required this._database, required this._client});

  final db.FluxerDatabase _database;
  final FluxerClient _client;

  Future<void> saveMessage({
    required String channelId,
    required String messageId,
  }) async {
    await _client.users.saveMessage(
      body: SaveMessageRequest(channelId: channelId, messageId: messageId),
    );
    await _database.savedMessageDao.addSavedMessage(messageId);
  }

  Future<bool?> fetchSavedState({
    required String channelId,
    required String messageId,
  }) async {
    final MessageResponseSchema message = await _client.channels.getMessage(
      channelId: channelId,
      messageId: messageId,
      withSaved: 'true',
    );
    return message.saved;
  }

  Future<void> unsaveMessage(String messageId) async {
    await _database.savedMessageDao.removeSavedMessage(messageId);
    try {
      await _client.users.unsaveMessage(messageId: messageId);
    } on Object {
      await _database.savedMessageDao.addSavedMessage(messageId);
      rethrow;
    }
  }
}
