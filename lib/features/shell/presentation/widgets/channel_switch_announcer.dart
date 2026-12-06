import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/utils/channel_semantics.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

const Duration _kAnnounceDelay = Duration(milliseconds: 450);
const Duration _kChannelLookupTimeout = Duration(seconds: 2);

class ChannelSwitchAnnouncer extends ConsumerStatefulWidget {
  const ChannelSwitchAnnouncer({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<ChannelSwitchAnnouncer> createState() =>
      _ChannelSwitchAnnouncerState();
}

class _ChannelSwitchAnnouncerState
    extends ConsumerState<ChannelSwitchAnnouncer> {
  Timer? _timer;
  bool _sawChannel = false;

  @override
  void initState() {
    super.initState();
    _sawChannel = ref.read(activeChannelIdProvider) != null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _schedule(String? previous, String? next) {
    _timer?.cancel();
    if (next == null || next == previous) {
      return;
    }
    if (!_sawChannel) {
      _sawChannel = true;
      return;
    }
    _timer = Timer(_kAnnounceDelay, () => unawaited(_announce(next)));
  }

  Future<void> _announce(String channelId) async {
    if (!mounted || !ref.read(screenReaderActiveProvider)) {
      return;
    }
    final String? label = await _resolveLabel(channelId);
    if (!mounted ||
        label == null ||
        label.isEmpty ||
        ref.read(activeChannelIdProvider) != channelId) {
      return;
    }
    announceForScreenReader(context, label);
  }

  Future<String?> _resolveLabel(String channelId) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? currentUserId = ref.read(currentUserIdProvider);
    if (channelId == currentUserId) {
      return l10n.personalNotesTitle;
    }
    for (final DmConversation dm
        in ref.read(dmViewModelProvider).conversations) {
      if (dm.id != channelId) {
        continue;
      }
      final String? friendNickname = dm.isGroup
          ? null
          : ref.read(friendNicknameProvider(dm.recipientId)).value;
      return dm.displayNameWith(
        friendNickname,
        l10n: l10n,
        currentUserId: currentUserId,
      );
    }
    final Channel? channel = await _channel(channelId);
    if (channel == null || !mounted) {
      return null;
    }
    return <String?>[
      channel.name,
      channelKindSemanticWord(l10n, channel.type),
    ].whereType<String>().where((String part) => part.isNotEmpty).join(', ');
  }

  Future<Channel?> _channel(String channelId) {
    final Completer<Channel?> completer = Completer<Channel?>();
    final ProviderSubscription<AsyncValue<Channel?>> subscription = ref
        .listenManual(channelByIdProvider(channelId), (
          AsyncValue<Channel?>? _,
          AsyncValue<Channel?> next,
        ) {
          if (!completer.isCompleted && !next.isLoading) {
            completer.complete(next.value);
          }
        }, fireImmediately: true);
    return completer.future
        .timeout(_kChannelLookupTimeout, onTimeout: () => null)
        .whenComplete(subscription.close);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<String?>(activeChannelIdProvider, _schedule);
    return widget.child;
  }
}
