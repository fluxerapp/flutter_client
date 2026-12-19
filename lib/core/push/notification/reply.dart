import 'package:dio/dio.dart';
import 'package:fluxer_app/core/api/fluxer_api_features.dart';
import 'package:fluxer_app/core/api/session_authorization_header.dart';
import 'package:fluxer_app/core/database/background_databases.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/push/notification/localization.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:fluxer_app/features/auth/data/token_storage.dart';
import 'package:fluxer_app/features/chat/data/message_repository.dart';
import 'package:fluxer_app/features/chat/utils/composer/mention_reply_preference_utils.dart';

const String kPushReplyActionId = 'fluxer_reply';

enum PushReplyResult { sent, skipped, failed }

class PushReplyAccount {
  const PushReplyAccount({required this.token, required this.apiBaseUrl});

  final String token;
  final String apiBaseUrl;
}

class PushReplySend {
  const PushReplySend({
    required this.apiBaseUrl,
    required this.token,
    required this.channelId,
    required this.body,
  });

  final String apiBaseUrl;
  final String token;
  final String channelId;
  final Map<String, dynamic> body;
}

bool pushNotificationCanReply(Map<String, String> payload) {
  if (isNotificationClearPayload(payload)) {
    return false;
  }
  final String? channelId = _nonEmpty(payload['channel_id']);
  final String? messageId = _nonEmpty(payload['message_id']);
  return channelId != null && messageId != null;
}

class AndroidNotificationReplyTarget {
  const AndroidNotificationReplyTarget({
    required this.channelId,
    required this.messageId,
    required this.userId,
  });

  final String channelId;
  final String messageId;
  final String userId;
}

AndroidNotificationReplyTarget? androidNotificationReplyTarget(
  Map<String, String> payload,
) {
  if (!pushNotificationCanReply(payload)) {
    return null;
  }
  final String? userId = _nonEmpty(payload['target_user_id']);
  final String? channelId = _nonEmpty(payload['channel_id']);
  final String? messageId = _nonEmpty(payload['message_id']);
  if (userId == null || channelId == null || messageId == null) {
    return null;
  }
  return AndroidNotificationReplyTarget(
    channelId: channelId,
    messageId: messageId,
    userId: userId,
  );
}

String pushReplyActionTitle() {
  return pushNotificationLocalizations().chatMessageReply;
}

String pushReplyHint() {
  return pushNotificationLocalizations().notificationReplyPlaceholder;
}

String pushReplyFailedBody() {
  return pushNotificationLocalizations().notificationReplyFailed;
}

Future<bool> resolvePushReplyMention(
  Map<String, String> payload, {
  Future<int> Function(String authorId, String guildId)? lookupPreference,
}) async {
  final String? guildId = isDmPushPayload(payload)
      ? null
      : _nonEmpty(payload['guild_id']);
  final String? authorId = _nonEmpty(payload['author_id']);
  final bool isOwnMessage =
      authorId != null && authorId == _nonEmpty(payload['target_user_id']);
  int flags = 0;
  if (guildId != null && authorId != null && !isOwnMessage) {
    try {
      flags = lookupPreference != null
          ? await lookupPreference(authorId, guildId)
          : await _readPushReplyPreference(
              accountUserId: _nonEmpty(payload['target_user_id']),
              authorId: authorId,
              guildId: guildId,
            );
    } on Object {
      flags = 0;
    }
  }
  return getDefaultReplyMention(
    isOwnMessage: isOwnMessage,
    guildId: guildId,
    flags: flags,
  );
}

Future<int> _readPushReplyPreference({
  required String? accountUserId,
  required String authorId,
  required String guildId,
}) async {
  final int? flags = await withAccountDatabaseIfReady<int>(
    accountUserId,
    (FluxerDatabase database) => resolveMentionReplyFlagsFromDb(
      database: database,
      authorId: authorId,
      guildId: guildId,
    ),
  );
  return flags ?? 0;
}

Future<PushReplyResult> sendPushNotificationReply({
  required Map<String, String> payload,
  required String? text,
  Future<PushReplyAccount?> Function(String userId)? lookupAccount,
  Future<void> Function(PushReplySend send)? post,
  Future<bool> Function(Map<String, String> payload)? resolveReplyMention,
}) async {
  final String? content = _nonEmpty(text?.trim());
  final String? channelId = _nonEmpty(payload['channel_id']);
  final String? messageId = _nonEmpty(payload['message_id']);
  final String? userId = _nonEmpty(payload['target_user_id']);
  if (content == null ||
      channelId == null ||
      messageId == null ||
      userId == null ||
      isNotificationClearPayload(payload)) {
    return PushReplyResult.skipped;
  }
  try {
    final PushReplyAccount? account =
        await (lookupAccount ?? lookupPushReplyAccount)(userId);
    if (account == null ||
        account.token.isEmpty ||
        account.apiBaseUrl.isEmpty) {
      return PushReplyResult.failed;
    }
    final bool replyMention =
        await (resolveReplyMention ?? resolvePushReplyMention)(payload);
    await (post ?? postPushReply)(
      PushReplySend(
        apiBaseUrl: account.apiBaseUrl,
        token: account.token,
        channelId: channelId,
        body: buildMessageCreateBody(
          content: content,
          replyToId: messageId,
          replyMention: replyMention,
        ),
      ),
    );
  } on Object {
    return PushReplyResult.failed;
  }
  return PushReplyResult.sent;
}

Future<PushReplyAccount?> lookupPushReplyAccount(
  String userId, {
  AuthTokenStorage? tokenStorage,
}) async {
  final AuthTokenStorage storage = tokenStorage ?? SecureAuthTokenStorage();
  final String? token = await storage.readToken(userId);
  if (token == null || token.isEmpty) {
    return null;
  }
  final String? stored = await storage.readApiBaseUrl(userId);
  if (stored == null || stored.isEmpty) {
    return null;
  }
  return PushReplyAccount(token: token, apiBaseUrl: stored);
}

Map<String, String> pushReplyHeaders(String token) => <String, String>{
  'Authorization': formatSessionAuthorizationHeader(token),
  'Content-Type': 'application/json',
  fluxerApiFeaturesHeaderName: buildFluxerApiFeaturesHeaderValue(),
};

Dio pushReplyDio({required String apiBaseUrl, required String token}) => Dio(
  BaseOptions(
    baseUrl: apiBaseUrl,
    connectTimeout: const Duration(seconds: 20),
    sendTimeout: const Duration(seconds: 20),
    receiveTimeout: const Duration(seconds: 20),
    headers: pushReplyHeaders(token),
  ),
);

Future<void> postPushReply(PushReplySend send) async {
  final Dio dio = pushReplyDio(apiBaseUrl: send.apiBaseUrl, token: send.token);
  try {
    final String channelId = Uri.encodeComponent(send.channelId);
    await dio.post<void>('/channels/$channelId/messages', data: send.body);
  } finally {
    dio.close();
  }
}

String? _nonEmpty(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }
  return value;
}
