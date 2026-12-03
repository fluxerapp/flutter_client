import 'package:fluxer_app/core/local_settings/local_setting_codec.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_topic_defaults_provider.g.dart';

@Riverpod(keepAlive: true)
StageTopicDefaults stageTopicDefaults(Ref ref) => StageTopicDefaults(ref);

class StageTopicDefaults {
  StageTopicDefaults(this.ref);

  final Ref ref;

  LocalSettingsStore get _store => ref.read(localSettingsStoreProvider);

  String? lastTopic(String channelId) {
    final String? userId = accountUserIdOrNull(ref);
    if (userId == null) {
      return null;
    }
    final Object? topic = _store.readAccount(
      LocalSettingKeys.stageLastTopics,
      userId: userId,
    )[channelId];
    return topic is String && topic.isNotEmpty ? topic : null;
  }

  bool? notifyEveryone(String channelId) {
    final String? userId = accountUserIdOrNull(ref);
    if (userId == null) {
      return null;
    }
    final Object? value = _store.readAccount(
      LocalSettingKeys.stageNotifyEveryone,
      userId: userId,
    )[channelId];
    return value is bool ? value : null;
  }

  void remember(
    String channelId, {
    required String topic,
    bool? notifyEveryone,
  }) {
    final String? userId = accountUserIdOrNull(ref);
    if (userId == null) {
      return;
    }
    _store.writeAccount(LocalSettingKeys.stageLastTopics, <String, Object?>{
      ..._store.readAccount(LocalSettingKeys.stageLastTopics, userId: userId),
      channelId: topic,
    }, userId: userId);
    if (notifyEveryone != null) {
      final LocalSettingJson current = _store.readAccount(
        LocalSettingKeys.stageNotifyEveryone,
        userId: userId,
      );
      _store.writeAccount(
        LocalSettingKeys.stageNotifyEveryone,
        <String, Object?>{...current, channelId: notifyEveryone},
        userId: userId,
      );
    }
  }
}
