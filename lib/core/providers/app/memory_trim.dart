import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/bootstrap/image_cache_config.dart';
import 'package:fluxer_app/core/desktop/linux_runtime.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/utils/media/media_kit_player_lifecycle.dart';
import 'package:fluxer_app/shared/utils/emoji/sprite_sheet.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

const Duration kBackgroundMemoryTrimDelay = Duration(seconds: 30);

void pauseFluxerAppMedia() {
  unawaited(MediaKitPlayerLifecycleCoordinator.instance.pauseAll());
}

void trimFluxerAppMemory(WidgetRef ref, {required bool aggressive}) {
  clearFluxerImageCache();
  EmojiSpriteSheet.release();
  pauseFluxerAppMedia();
  for (final ProviderContainer chat
      in ref.read(chatPanesProvider.notifier).all) {
    try {
      chat.read(chatViewModelProvider.notifier).releaseParkedDisplayWarmers();
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[Memory] Failed to release parked display warmers',
        error,
        stackTrace,
      );
    }
  }
  unawaited(_trimMessageCache(ref));
  if (!aggressive) {
    unawaited(trimLinuxNativeHeap());
    return;
  }
  clearMarkdownParseCaches();
  EmojiAssetCache.clearMemory();
  for (final ProviderContainer chat
      in ref.read(chatPanesProvider.notifier).all) {
    try {
      chat.read(chatViewModelProvider.notifier).releaseParkedWindows();
    } on Object catch (error, stackTrace) {
      talker.warning(
        '[Memory] Failed to release parked windows',
        error,
        stackTrace,
      );
    }
  }
  unawaited(_finishAggressiveTrim(ref));
  talker.debug('[Memory] Trimmed app memory (aggressive: $aggressive)');
}

Future<void> _finishAggressiveTrim(WidgetRef ref) async {
  await flushFluxerLinuxGpuResourceCache();
  await _shrinkDatabaseMemory(ref);
  await trimLinuxNativeHeap();
}

const int kMaxCachedMessagesPerChannel = 1000;

const Duration kMessageCacheTrimInterval = Duration(hours: 1);

DateTime? _lastMessageCacheTrimAt;

Future<void> _trimMessageCache(WidgetRef ref) async {
  final DateTime now = DateTime.now();
  final DateTime? last = _lastMessageCacheTrimAt;
  if (last != null && now.difference(last) < kMessageCacheTrimInterval) {
    return;
  }
  _lastMessageCacheTrimAt = now;
  try {
    final int deleted = await ref
        .read(fluxerDatabaseProvider)
        .messageDao
        .trimOversizedChannels(kMaxCachedMessagesPerChannel);
    if (deleted > 0) {
      talker.debug('[Memory] Trimmed $deleted cached messages');
    }
  } on Object catch (error, stackTrace) {
    talker.warning('[Memory] Failed to trim message cache', error, stackTrace);
  }
}

Future<void> _shrinkDatabaseMemory(WidgetRef ref) async {
  try {
    await ref
        .read(fluxerDatabaseProvider)
        .customStatement('PRAGMA shrink_memory;');
  } on Object catch (error, stackTrace) {
    talker.warning(
      '[Memory] Failed to shrink database memory',
      error,
      stackTrace,
    );
  }
}
