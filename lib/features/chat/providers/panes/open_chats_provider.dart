import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/visibility.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/chat/domain/pane_role.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/panes/side_overrides.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';

@immutable
class ChatPanesState {
  const ChatPanesState({
    this.sideChannelId,
    this.sideGuildId,
    this.mainHidden = false,
    this.sideHidden = false,
    this.focus = ChatPaneRole.main,
  });

  final String? sideChannelId;
  final String? sideGuildId;
  final bool mainHidden;
  final bool sideHidden;
  final ChatPaneRole focus;

  bool get sideShown => sideChannelId != null;

  bool get sideVisible => sideShown && !sideHidden;

  bool get sideFocused => sideVisible && focus == ChatPaneRole.side;

  bool hidden(ChatPaneRole role) =>
      role == ChatPaneRole.main ? mainHidden : sideHidden;

  ChatPanesState copyWith({
    String? Function()? sideChannelId,
    String? Function()? sideGuildId,
    bool? mainHidden,
    bool? sideHidden,
    ChatPaneRole? focus,
  }) => ChatPanesState(
    sideChannelId: sideChannelId == null ? this.sideChannelId : sideChannelId(),
    sideGuildId: sideGuildId == null ? this.sideGuildId : sideGuildId(),
    mainHidden: mainHidden ?? this.mainHidden,
    sideHidden: sideHidden ?? this.sideHidden,
    focus: focus ?? this.focus,
  );

  @override
  bool operator ==(Object other) =>
      other is ChatPanesState &&
      other.sideChannelId == sideChannelId &&
      other.sideGuildId == sideGuildId &&
      other.mainHidden == mainHidden &&
      other.sideHidden == sideHidden &&
      other.focus == focus;

  @override
  int get hashCode =>
      Object.hash(sideChannelId, sideGuildId, mainHidden, sideHidden, focus);
}

Future<void> reloadChannelEverywhere(
  ProviderContainer container,
  String channelId,
) async {
  for (final ProviderContainer chat
      in container.read(chatPanesProvider.notifier).all) {
    if (chat.read(chatViewModelProvider).channelId == channelId) {
      await chat.read(chatViewModelProvider.notifier).reloadCurrentChannel();
    }
  }
}

final NotifierProvider<ChatPanes, ChatPanesState> chatPanesProvider =
    NotifierProvider<ChatPanes, ChatPanesState>(ChatPanes.new);

class ChatPanes extends Notifier<ChatPanesState> {
  ProviderContainer? _side;

  @override
  ChatPanesState build() {
    ref.onDispose(() {
      _side?.dispose();
      _side = null;
    });
    return const ChatPanesState();
  }

  ProviderContainer get main => ref.container;

  bool get alive => ref.mounted;

  ProviderContainer get side => _side ??= ProviderContainer(
    parent: ref.container,
    overrides: sideChatOverrides(),
  );

  ProviderContainer? get sideIfCreated => _side;

  List<ProviderContainer> get all => <ProviderContainer>[main, ?_side];

  ProviderContainer get focused => state.sideFocused ? side : main;

  bool sideShows(String channelId) => state.sideChannelId == channelId;

  String? onScreenOrNull(String channelId) =>
      isOnScreen(channelId) ? channelId : null;

  bool get anyComposerHasFocus =>
      main.read(composerFocusCoordinatorProvider).composerHasFocus() ||
      (_side?.read(composerFocusCoordinatorProvider).composerHasFocus() ??
          false);

  bool isOnScreen(String channelId) =>
      channelId.isNotEmpty &&
      isActiveSession(ref) &&
      ((state.sideVisible && state.sideChannelId == channelId) ||
          (!state.mainHidden &&
              ref.read(activeChannelIdProvider) == channelId));

  ProviderContainer? showing(String channelId) {
    if (channelId.isEmpty) {
      return null;
    }
    if (state.sideChannelId == channelId) {
      return side;
    }
    return ref.read(activeChannelIdProvider) == channelId ? main : null;
  }

  ProviderContainer chatFor(String channelId) => showing(channelId) ?? main;

  Iterable<String> get onScreenChannelIds sync* {
    if (!isActiveSession(ref)) {
      return;
    }
    final String? mainChannelId = ref.read(activeChannelIdProvider);
    if (mainChannelId != null && !state.mainHidden) {
      yield mainChannelId;
    }
    final String? sideChannelId = state.sideChannelId;
    if (sideChannelId != null && !state.sideHidden) {
      yield sideChannelId;
    }
  }

  void switchMainAhead(String channelId, {String? targetMessageId}) {
    if (state.sideChannelId == channelId) {
      return;
    }
    unawaited(
      main
          .read(chatViewModelProvider.notifier)
          .switchChannel(channelId, targetMessageId: targetMessageId),
    );
  }

  bool takeNavigation(String path) {
    final String location = Uri.tryParse(path)?.path ?? path;
    final String? channelId = extractChannelId(location);
    if (channelId == null ||
        channelId != state.sideChannelId ||
        classifyRoute(location) == RouteKind.dmCall) {
      return false;
    }
    focus(ChatPaneRole.side);
    final String? messageId = extractMessageId(location);
    if (messageId != null) {
      side
          .read(channelJumpTargetLedgerProvider.notifier)
          .request(channelId: channelId, messageId: messageId);
      unawaited(
        side
            .read(chatViewModelProvider.notifier)
            .goToRepliedMessage(channelId: channelId, messageId: messageId),
      );
    }
    return true;
  }

  void showSide({
    required String channelId,
    required String? guildId,
    bool hidden = false,
  }) {
    state = state.copyWith(
      sideChannelId: () => channelId,
      sideGuildId: () => guildId,
      sideHidden: hidden,
    );
  }

  void hideSide() {
    if (!state.sideShown) {
      return;
    }
    state = state.copyWith(
      sideChannelId: () => null,
      sideGuildId: () => null,
      mainHidden: false,
      sideHidden: false,
      focus: ChatPaneRole.main,
    );
    final ProviderContainer? side = _side;
    if (side != null && side.read(chatViewModelProvider.exists)) {
      final ChatViewModel chat = side.read(chatViewModelProvider.notifier);
      unawaited(chat.leave().whenComplete(chat.releaseParkedWindows));
    }
  }

  void setMainHidden({required bool hidden}) {
    if (state.mainHidden != hidden) {
      state = state.copyWith(mainHidden: hidden);
    }
  }

  void focus(ChatPaneRole role) {
    if (state.focus != role) {
      state = state.copyWith(focus: role);
    }
  }
}
