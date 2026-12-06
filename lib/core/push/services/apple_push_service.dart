import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/push/android/local_notifications.dart';
import 'package:fluxer_app/core/push/notification/mark_read.dart';
import 'package:fluxer_app/core/push/notification/reply.dart';
import 'package:fluxer_app/core/push/notification/sound_settings.dart';
import 'package:fluxer_app/core/push/push_message.dart';
import 'package:fluxer_app/core/push/push_service.dart';

class ApplePushService implements PushService {
  const ApplePushService();
  static const MethodChannel _channel = MethodChannel('fluxer_app/apple_push');
  static bool _replyHandlerInstalled = false;
  static bool? _apnsSandbox;
  static bool _replyReadyAnnounced = false;
  static Future<void>? _replyInstall;
  static const EventChannel _messageChannel = EventChannel(
    'fluxer_app/apple_push/messages',
  );
  static bool _shouldUseNativeChannel() {
    return defaultTargetPlatform == TargetPlatform.iOS;
  }

  static Future<void> syncActiveUserId(String? userId) async {
    if (!_shouldUseNativeChannel()) {
      return;
    }
    try {
      await _channel.invokeMethod<void>('setActiveUserId', userId);
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
  }

  static Future<void> syncNotificationSoundSettings(
    String userId,
    PushNotificationSoundSettings settings,
  ) async {
    if (!_shouldUseNativeChannel()) {
      return;
    }
    try {
      await _channel
          .invokeMethod<void>('setNotificationSoundSettings', <String, Object>{
            'userId': userId,
            'message': settings.message,
            'directMessage': settings.directMessage,
          });
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
  }

  static Future<void> syncNotificationSoundCooldown(int cooldownMs) async {
    if (!_shouldUseNativeChannel()) {
      return;
    }
    try {
      await _channel.invokeMethod<void>(
        'setNotificationSoundCooldown',
        <String, Object>{'cooldownMs': cooldownMs},
      );
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
  }

  static Future<void> syncGroupDmNames(
    String userId,
    Map<String, String> names,
  ) async {
    if (!_shouldUseNativeChannel()) {
      return;
    }
    try {
      await _channel.invokeMethod<void>('setGroupDmNames', <String, Object>{
        'userId': userId,
        'names': names,
      });
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
  }

  static Future<void> installReplyHandler() {
    if (!_shouldUseNativeChannel() || _replyReadyAnnounced) {
      return Future<void>.value();
    }
    return _replyInstall ??= _announceReplyHandler().whenComplete(() {
      _replyInstall = null;
    });
  }

  static Future<void> _announceReplyHandler() async {
    if (!_replyHandlerInstalled) {
      _replyHandlerInstalled = true;
      _channel.setMethodCallHandler(_onActionCall);
    }
    for (var attempt = 0; attempt < 25; attempt++) {
      try {
        await _channel.invokeMethod<void>('replyHandlerReady');
        _replyReadyAnnounced = true;
        return;
      } on MissingPluginException {
        await Future<void>.delayed(const Duration(milliseconds: 200));
      } on PlatformException catch (error) {
        if (error.code != 'notImplemented') {
          return;
        }
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
    }
  }

  static Future<void> _onActionCall(MethodCall call) async {
    final Object? arguments = call.arguments;
    if (arguments is! Map) {
      return;
    }
    final Map<String, String> payload = _actionPayload(arguments);
    switch (call.method) {
      case 'sendNotificationReply':
        final PushReplyResult result = await sendPushNotificationReply(
          payload: payload,
          text: arguments['text']?.toString(),
        );
        if (result == PushReplyResult.failed) {
          await LocalPushNotifications().showReplyFailed();
        }
      case 'markNotificationRead':
        final PushMarkReadResult result = await sendPushNotificationMarkRead(
          payload: payload,
        );
        if (result == PushMarkReadResult.failed) {
          await LocalPushNotifications().showMarkReadFailed();
        }
    }
  }

  static Map<String, String> _actionPayload(Map<Object?, Object?> arguments) {
    final Object? rawPayload = arguments['payload'];
    final Map<String, String> payload = <String, String>{};
    if (rawPayload is Map) {
      for (final MapEntry<Object?, Object?> entry in rawPayload.entries) {
        final String? value = entry.value?.toString();
        if (value == null || value.isEmpty) {
          continue;
        }
        payload[entry.key.toString()] = value;
      }
    }
    return payload;
  }

  @override
  Future<void> initialize() async {
    if (!_shouldUseNativeChannel()) {
      return;
    }
    unawaited(installReplyHandler());
    try {
      await _channel.invokeMethod<Object?>('registerRemoteNotifications');
    } on MissingPluginException {
      return;
    } on PlatformException {
      return;
    }
  }

  @override
  Future<String?> getToken() async {
    if (!_shouldUseNativeChannel()) {
      return null;
    }
    try {
      final Object? token = await _channel.invokeMethod<Object?>(
        'getDeviceToken',
      );
      if (token is String && token.isNotEmpty) {
        return token;
      }
      return null;
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  static Future<bool> apnsUsesSandbox() async {
    final bool? cached = _apnsSandbox;
    if (cached != null) {
      return cached;
    }
    if (!_shouldUseNativeChannel()) {
      return kDebugMode;
    }
    try {
      final Object? environment = await _channel.invokeMethod<Object?>(
        'getApnsEnvironment',
      );
      final bool sandbox = environment is String
          ? environment == 'development'
          : kDebugMode;
      _apnsSandbox = sandbox;
      return sandbox;
    } on MissingPluginException {
      return kDebugMode;
    } on PlatformException {
      return kDebugMode;
    }
  }

  static Future<String?> getVoipToken() async {
    if (!_shouldUseNativeChannel()) {
      return null;
    }
    try {
      final Object? token = await _channel.invokeMethod<Object?>(
        'getVoipDeviceToken',
      );
      if (token is String && token.isNotEmpty) {
        return token;
      }
      return null;
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  @override
  Stream<PushMessage> watchMessages() {
    if (!_shouldUseNativeChannel()) {
      return const Stream<PushMessage>.empty();
    }
    return _messageChannel.receiveBroadcastStream().asyncExpand(
      _mapPushMessageEvent,
    );
  }

  Stream<PushMessage> _mapPushMessageEvent(Object? event) async* {
    final Map<String, Object?>? eventMap = _castMap(event);
    if (eventMap == null) {
      return;
    }
    final Map<String, Object?>? data = _castMap(eventMap['data']);
    if (data == null) {
      return;
    }
    final Map<String, String> payload = data.map(
      (String key, Object? value) =>
          MapEntry<String, String>(key, value?.toString() ?? ''),
    );
    final Map<String, Object?>? notification = _castMap(
      eventMap['notification'],
    );
    final String? title = notification?['title']?.toString();
    final String? body = notification?['body']?.toString();
    final String id = _resolveMessageId(eventMap);
    yield PushMessage(id: id, title: title, body: body, payload: payload);
  }

  String _resolveMessageId(Map<String, Object?> eventMap) {
    final String? messageId = eventMap['messageId']?.toString();
    if (messageId != null && messageId.isNotEmpty) {
      return messageId;
    }
    return DateTime.now().microsecondsSinceEpoch.toString();
  }

  Map<String, Object?>? _castMap(Object? value) {
    if (value is Map<Object?, Object?>) {
      return value.map(
        (Object? key, Object? mapValue) =>
            MapEntry<String, Object?>(key.toString(), mapValue),
      );
    }
    return null;
  }
}
