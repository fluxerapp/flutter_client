import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';

const Duration kGiftChatSendIntentMaxAge = Duration(minutes: 30);
const Duration kGiftChatSendCreatedAtSkew = Duration(minutes: 5);

class GiftChatSendIntent {
  const GiftChatSendIntent({
    required this.channelId,
    required this.startedAt,
    required this.knownCodes,
  });

  static GiftChatSendIntent? fromJson(LocalSettingJson json) {
    final Object? channelId = json['channel_id'];
    final Object? startedAt = json['started_at'];
    final Object? knownCodes = json['known_codes'];
    if (channelId is! String || startedAt is! num) {
      return null;
    }
    return GiftChatSendIntent(
      channelId: channelId,
      startedAt: DateTime.fromMillisecondsSinceEpoch(startedAt.toInt()),
      knownCodes: knownCodes is List
          ? knownCodes.whereType<String>().toList()
          : const <String>[],
    );
  }

  final String channelId;
  final DateTime startedAt;
  final List<String> knownCodes;

  LocalSettingJson toJson() => <String, Object?>{
    'channel_id': channelId,
    'started_at': startedAt.millisecondsSinceEpoch,
    'known_codes': knownCodes,
  };
}
