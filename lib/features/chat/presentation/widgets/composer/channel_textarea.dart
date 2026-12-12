import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/cloud_composer_attachments.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/menus/composer_attach_source_menu.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/attachment_area.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/announcement_follow_barrier.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/autocomplete_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/blocked_user_composer_barrier.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_composer_barrier.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/mobile_composer_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/pending_sticker_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slash_command_param_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/system_dm_composer_barrier.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/textarea_input.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_controller.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_action_stack.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_preview.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/composer/watch_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/guild/composer_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/bottom_input_slot_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/pending_composer_sticker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/sticker_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/chat/services/composer_keyboard_session.dart';
import 'package:fluxer_app/features/chat/services/composer_mention_controller.dart';
import 'package:fluxer_app/features/chat/services/composer_text_session.dart';
import 'package:fluxer_app/features/chat/utils/composer/bottom_input_slot_layout.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_panel.dart';
import 'package:fluxer_app/features/favorites/domain/selection.dart';
import 'package:fluxer_app/features/favorites/providers/picker_request_provider.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/gifts/domain/chat_send_offer.dart';
import 'package:fluxer_app/features/gifts/presentation/widgets/chat_send_bar.dart';
import 'package:fluxer_app/features/gifts/providers/chat_send_provider.dart';
import 'package:fluxer_app/features/guilds/services/guild_verification.dart';
import 'package:fluxer_app/features/input/providers/chat_keybind_effects_provider.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/input/providers/physical_keyboard_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/input/inline_token_clipboard.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

final RegExp _customEmojiIdPattern = RegExp(r'<a?:[^:]+:(\d+)>');

final class CustomEmojiSendContext {
  const CustomEmojiSendContext({
    required this.markdownByName,
    required this.knownIds,
    required this.usableIds,
  });
  const CustomEmojiSendContext.empty()
    : markdownByName = const <String, String>{},
      knownIds = const <String>{},
      usableIds = const <String>{};

  final Map<String, String> markdownByName;
  final Set<String> knownIds;
  final Set<String> usableIds;

  String? lookupMarkdown(String nameLower) => markdownByName[nameLower];

  bool blocksContent(String content) {
    if (!content.contains('<') || knownIds.isEmpty) {
      return false;
    }
    for (final RegExpMatch match in _customEmojiIdPattern.allMatches(content)) {
      final String id = match.group(1)!;
      if (knownIds.contains(id) && !usableIds.contains(id)) {
        return true;
      }
    }
    return false;
  }
}

class ChannelTextarea extends ConsumerStatefulWidget {
  const ChannelTextarea({
    this.autocompletePanelHost,
    this.autocompletePanelScrollController,
    super.key,
  });

  final ComposerAutocompletePanelHost? autocompletePanelHost;
  final ScrollController? autocompletePanelScrollController;

  @override
  ConsumerState<ChannelTextarea> createState() => _ChannelTextareaState();
}

class _ChannelTextareaState extends ConsumerState<ChannelTextarea>
    with WidgetsBindingObserver {
  late final ComposerContext _ctx = ComposerContext(
    context: () => context,
    ref: () => ref,
    widget: () => widget,
    mounted: () => mounted,
    setState: setState,
  );

  @override
  void initState() {
    super.initState();
    _ctx.focusNode = FocusNode();
    _ctx.composerFocus = ref.read(composerFocusCoordinatorProvider);
    _ctx.requestComposerFocus = () {
      if (_ctx.focusNode.canRequestFocus) {
        _ctx.focusNode.requestFocus();
      }
    };
    _ctx.composerFocus.register(
      requestFocus: _ctx.requestComposerFocus,
      readText: _ctx.send.sendableWireText,
      hasFocus: () => _ctx.focusNode.hasFocus,
      insertTypedText: _ctx.keys.typeIntoComposer,
      claimsKeyEvent: _ctx.keys.composerClaimsKeyEvent,
      handleArrowUpEmpty: _ctx.keys.handleArrowUpOnEmptyComposer,
      insertUserMention: _ctx.keys.insertUserMentionAtCursor,
      toggleExpressionPicker: _ctx.toggleExpressionPickerFromKeybind,
    );
    _ctx.chatKeybindEffectsSubscription = listenChatKeybindEffects(
      ref,
      (ChatKeybindEffect effect) {
        if (!mounted) {
          return;
        }
        if (effect == ChatKeybindEffect.sendVoiceMessage) {
          _ctx.startVoiceMessageFromKeybind();
          return;
        }
        unawaited(
          _ctx.attachments.pickAttachments(
            source:
                usesInlineAttachmentPanel(
                  isNativeMobileOs: isFluxerNativeMobileOs,
                  isMobileLayout: isMobileLayout(context),
                )
                ? ComposerAttachSource.gallery
                : ComposerAttachSource.files,
          ),
        );
      },
      where: (ChatKeybindEffect effect) =>
          effect == ChatKeybindEffect.triggerUpload ||
          effect == ChatKeybindEffect.sendVoiceMessage,
    );
    WidgetsBinding.instance.addObserver(this);
    _ctx.controller = ComposerMentionController(ref: ref);
    _ctx.textSession = ComposerTextSession(
      ref: ref,
      controller: _ctx.controller,
      focusNode: _ctx.focusNode,
    );
    _ctx.keyboardSession = ComposerKeyboardSession(
      ref: ref,
      focusNode: _ctx.focusNode,
      isMounted: () => mounted,
      isMobileLayout: () => isMobileLayout(context),
      isSlashSessionActive: () => _ctx.slashSession.isActive,
      composerEntryFocused: _ctx.keys.composerEntryFocused,
    );
    _ctx.focusNode.onKeyEvent = _ctx.keys.handleComposerFieldKeyEvent;
    _ctx.composerFocused = _ctx.focusNode.hasFocus;
    _ctx.focusNode.addListener(_ctx.handleComposerFocusChange);
    _ctx.controller.addListener(_ctx.onComposerControllerChanged);
    _ctx.slashSession.addListener(_ctx.onSlashSessionChanged);
    _ctx.voiceRecording = VoiceMessageRecordingController(
      ref: ref,
      onPrepareUi: _ctx.prepareVoiceRecordingUi,
    );
    _ctx.textSession.onChannelChanged();
    unawaited(FluxerHaptics.warmSend());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _ctx.keyboardSession.handleAppLifecycle(state);
  }

  @override
  void activate() {
    super.activate();
    _ctx.keyboardSession.onComposerActivated(context);
  }

  @override
  void deactivate() {
    _ctx.keyboardSession.deactivate();
    super.deactivate();
  }

  @override
  void dispose() {
    _ctx.textSession.dispose();
    _ctx.keyboardSession.dispose();
    _ctx.chatKeybindEffectsSubscription?.close();
    _ctx.composerFocus.unregister(_ctx.requestComposerFocus);
    WidgetsBinding.instance.removeObserver(this);
    _ctx.focusNode
      ..removeListener(_ctx.handleComposerFocusChange)
      ..unfocus()
      ..dispose();
    _ctx.slashSession
      ..removeListener(_ctx.onSlashSessionChanged)
      ..dispose();
    _ctx.composerScrollController.dispose();
    _ctx.controller
      ..removeListener(_ctx.onComposerControllerChanged)
      ..dispose();
    _ctx.showComposerCounter.dispose();
    _ctx.voiceRecording.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isFluxerNativeMobileOs) {
      ref.watch(physicalKeyboardConnectedProvider);
    }
    ref
      ..listen<String>(
        chatViewModelProvider.select((state) => state.messageText),
        (_, String _) => _ctx.textSession.syncFromViewModelIfNeeded(),
      )
      ..listen<({String name, String surrogates})?>(
        pendingEmojiInsertProvider,
        (_, pending) {
          if (pending == null) {
            return;
          }
          ref.read(pendingEmojiInsertProvider.notifier).consume();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) {
              return;
            }
            _ctx.insert.insertEmoji(pending.name, pending.surrogates);
          });
        },
      )
      ..listen<int>(pendingComposerBackspaceProvider, (
        int? previous,
        int next,
      ) {
        if (previous == null || next <= previous) {
          return;
        }
        _ctx.controller.deleteBackward();
      })
      ..listen<FluxerSelectedGif?>(pendingGifSelectionProvider, (_, pending) {
        if (pending == null) {
          return;
        }
        ref.read(pendingGifSelectionProvider.notifier).consume();
        _ctx.insert.handleGifSelection(pending);
      })
      ..listen<StickerEntry?>(pendingStickerSelectionProvider, (_, pending) {
        if (pending == null) {
          return;
        }
        ref.read(pendingStickerSelectionProvider.notifier).consume();
        _ctx.insert.handleStickerSelection(pending);
      })
      ..listen<FavoriteMemeSelection?>(pendingFavoriteMemeSelectionProvider, (
        _,
        pending,
      ) {
        if (pending == null) {
          return;
        }
        ref.read(pendingFavoriteMemeSelectionProvider.notifier).consume();
        _ctx.insert.handleFavoriteMemeSelection(pending);
      })
      ..listen<int>(favoritesPickerRequestProvider, (int? previous, int next) {
        if (previous != null && next != previous) {
          _ctx.openFavoritesPickerFromRequest();
        }
      })
      ..listen<FavoriteItemSelection?>(pendingFavoriteItemSelectionProvider, (
        _,
        pending,
      ) {
        if (pending == null) {
          return;
        }
        ref.read(pendingFavoriteItemSelectionProvider.notifier).consume();
        _ctx.insert.handleFavoriteItemSelection(pending);
      })
      ..listen<Message?>(
        chatViewModelProvider.select((ChatViewState state) => state.replyingTo),
        (Message? previous, Message? next) {
          if (next != null && previous == null) {
            _ctx.focusComposerAfterReplyOrEdit(forEdit: false);
          }
        },
      )
      ..listen<Message?>(
        chatViewModelProvider.select(
          (ChatViewState state) => state.editingMessage,
        ),
        (Message? previous, Message? next) {
          if (next != null && previous == null) {
            _ctx.focusComposerAfterReplyOrEdit(forEdit: true);
          } else if (next == null && previous != null) {
            unawaited(
              _ctx.textSession.applyWireTextForEdit(
                stripPrivateUseCharacters(
                  ref.read(chatViewModelProvider).messageText,
                ),
              ),
            );
          }
        },
      );

    final channelId = ref.watch(
      chatViewModelProvider.select((s) => s.channelId),
    );
    final ComposerWatch? dm = ref.watch(composerWatchProvider(channelId));
    if (dm != null && dm.isSystemDm) {
      return const SystemDmComposerBarrier();
    }
    final bool directMessagesDisabled = ref.watch(
      instanceRuntimeConfigProvider.select(
        (InstanceRuntimeConfig config) => config.directMessagesDisabled,
      ),
    );
    if (directMessagesDisabled && dm != null && !dm.isPersonalNotes) {
      return SystemDmComposerBarrier(
        message: FluxerLocalizations.of(context).channelNoSendPermissionHint,
      );
    }
    final Set<String> blockedUserIds = ref.watch(blockedUserIdsProvider);
    final bool isBlockedDmRecipient =
        dm != null &&
        !dm.isGroup &&
        !dm.isPersonalNotes &&
        blockedUserIds.contains(dm.recipientId);
    ref
      ..listen<Set<String>>(blockedUserIdsProvider, (
        Set<String>? previous,
        Set<String> next,
      ) {
        if (dm == null || dm.isGroup || dm.isPersonalNotes) {
          return;
        }
        final bool wasBlocked = previous?.contains(dm.recipientId) ?? false;
        final bool isBlocked = next.contains(dm.recipientId);
        if (!wasBlocked && isBlocked) {
          _ctx.clearComposerForBlockedAccess();
        }
      })
      ..listen<String>(
        chatViewModelProvider.select((ChatViewState state) => state.channelId),
        (String? previous, String next) {
          if (previous != null && previous != next && mounted) {
            _ctx.insert.clearSlashSession();
            _ctx.onComposerChannelChanged();
          }
          final ComposerWatch? nextDm = ref.read(composerWatchProvider(next));
          if (nextDm == null || nextDm.isGroup || nextDm.isPersonalNotes) {
            return;
          }
          final Set<String> blocked = ref.read(blockedUserIdsProvider);
          if (blocked.contains(nextDm.recipientId)) {
            _ctx.clearComposerForBlockedAccess();
          }
        },
      );
    if (isBlockedDmRecipient) {
      return BlockedUserComposerBarrier(
        username: dm.recipientName,
        onUnblock: () => unawaited(
          _ctx.handleUnblock(context, dm.recipientId, dm.recipientName),
        ),
      );
    }
    final AsyncValue<GuildComposerAccess> composerAccessAsync = ref.watch(
      guildComposerAccessProvider(channelId),
    );
    ref.listen<AsyncValue<GuildComposerAccess>>(
      guildComposerAccessProvider(channelId),
      (
        AsyncValue<GuildComposerAccess>? previous,
        AsyncValue<GuildComposerAccess> next,
      ) {
        final bool? wasAllowed = previous?.value?.canAccess;
        final bool isAllowed = next.value?.canAccess ?? true;
        if ((wasAllowed ?? true) && !isAllowed) {
          _ctx.clearComposerForBlockedAccess();
        }
      },
    );
    ref.listen(channelMessagePermissionsProvider(channelId), (
      AsyncValue<ChannelMessagePermissions>? previous,
      AsyncValue<ChannelMessagePermissions> next,
    ) {
      final bool wasDenied = channelMessagePermissionsForComposer(
        previous ?? const AsyncValue<ChannelMessagePermissions>.loading(),
      ).showsNoSendPermissionHint;
      final bool isDenied = channelMessagePermissionsForComposer(
        next,
      ).showsNoSendPermissionHint;
      if (!wasDenied && isDenied) {
        _ctx.clearComposerForBlockedAccess();
      }
    });

    final GuildComposerAccess composerAccess = composerAccessAsync.hasError
        ? GuildComposerAccess.allowed
        : composerAccessAsync.value ?? GuildComposerAccess.allowed;
    if (!composerAccess.canAccess) {
      return ChannelComposerBarrier(access: composerAccess);
    }

    final chatNotifier = ref.read(chatViewModelProvider.notifier);
    final Message? replyTo = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.replyingTo),
    );
    final Message? editingMessage = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.editingMessage),
    );
    final bool replyMentioning = ref.watch(
      chatViewModelProvider.select((ChatViewState s) => s.replyMentioning),
    );
    final ChannelMessagePermissions perms =
        watchChannelMessagePermissionsForComposer(ref, channelId);
    final Channel? composerChannel = ref
        .watch(channelByIdProvider(channelId))
        .value;
    if (composerChannel != null &&
        isGuildAnnouncementChannelType(composerChannel.type) &&
        perms.showsNoSendPermissionHint) {
      return AnnouncementFollowBarrier(channel: composerChannel);
    }
    final String guildId = resolveGuildIdForChannel(ref, channelId) ?? '';
    final bool mobileComposer = isMobileLayout(context);
    final bool isPanelOpen = isComposerPanelOpen(
      expressionPanelOpen: ref.watch(expressionPanelProvider),
      attachmentPanelOpen: ref.watch(attachmentPanelProvider),
    );
    final double bottomSlotHeight = ref.watch(
      bottomInputSlotProvider.select(
        (BottomInputSlotState state) => state.slotHeight,
      ),
    );
    final double safeAreaBottom = MediaQuery.paddingOf(context).bottom;
    final bool showComposerSafeBar = shouldShowComposerSafeAreaBar(
      safeAreaBottom: safeAreaBottom,
      bottomSlotHeight: bottomSlotHeight,
      isPanelOpen: isPanelOpen,
      keyboardInsetBottom: resolvedKeyboardInsetBottom(context),
    );
    final bool hasAttachments = ref.watch(
      cloudUploadControllerProvider(readAccountUserId(ref), channelId).select(
        (CloudComposerAttachments attachments) => attachments.items.isNotEmpty,
      ),
    );
    final bool hasPendingSticker = ref.watch(
      pendingComposerStickerProvider.select(
        (Map<String, StickerEntry> staged) => staged.containsKey(channelId),
      ),
    );
    final bool hasGiftOffer =
        perms.isComposerEnabled &&
        ref.watch(
          giftChatSendProvider.select(
            (Map<String, GiftChatSendOffer> offers) =>
                offers.containsKey(channelId),
          ),
        );
    final bool hasWideActionStack =
        !mobileComposer &&
        (replyTo != null ||
            editingMessage != null ||
            hasAttachments ||
            hasPendingSticker ||
            hasGiftOffer ||
            _ctx.slashSession.focusedSlot != null);
    final bool slashParamBarVisible = _ctx.slashSession.focusedSlot != null;
    Widget buildComposerInput({double mobileMaxHeight = double.infinity}) =>
        ChannelTextareaInput(
          composer: _ctx,
          perms: perms,
          channelId: channelId,
          isPanelOpen: isPanelOpen,
          mobileMaxHeight: mobileMaxHeight,
          mobileHeader:
              mobileComposer &&
                  (slashParamBarVisible ||
                      replyTo != null ||
                      editingMessage != null ||
                      hasAttachments ||
                      hasPendingSticker ||
                      hasGiftOffer)
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (hasGiftOffer) GiftChatSendBar(channelId: channelId),
                    if (slashParamBarVisible)
                      SlashCommandParamBar(
                        session: _ctx.slashSession,
                        onClear: _ctx.insert.clearSlashSession,
                      ),
                    if (replyTo != null)
                      ReplyInputBar(
                        replyTo: replyTo,
                        guildId: guildId,
                        shouldReplyMention: replyMentioning,
                        onToggleMention: (bool mentioning) => chatNotifier
                            .setReplyMentioning(mentioning: mentioning),
                        onCancel: chatNotifier.cancelReply,
                      ),
                    if (editingMessage != null)
                      EditingInputBar(onCancel: chatNotifier.cancelEdit),
                    if (hasAttachments)
                      ChannelAttachmentArea(
                        channelId: channelId,
                        animateSize: false,
                      ),
                    if (hasPendingSticker)
                      ComposerPendingStickerBar(channelId: channelId),
                  ],
                )
              : null,
        );

    if (mobileComposer) {
      final double mobileSafeBarHeight = showComposerSafeBar
          ? math.max(0, safeAreaBottom - MobileComposerLayout.bottomGap)
          : 0;
      return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  MobileComposerLayout.sideInset,
                  MobileComposerLayout.topInset,
                  MobileComposerLayout.sideInset,
                  MobileComposerLayout.bottomGap,
                ),
                child: buildComposerInput(
                  mobileMaxHeight:
                      constraints.maxHeight -
                      MobileComposerLayout.topInset -
                      MobileComposerLayout.bottomGap -
                      mobileSafeBarHeight,
                ),
              ),
              if (mobileSafeBarHeight > 0)
                SizedBox(height: mobileSafeBarHeight),
            ],
          );
        },
      );
    }

    final Widget composerInput = buildComposerInput();

    final Widget? composerSafeBar = showComposerSafeBar
        ? Container(
            height: safeAreaBottom,
            decoration: BoxDecoration(
              color: context.colors.backgroundSecondaryLighter,
            ),
          )
        : null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ColoredBox(
          color: context.colors.backgroundSecondaryLighter,
          child: Padding(
            padding: const EdgeInsets.all(WideComposerLayout.boxInset),
            child: ListenableBuilder(
              listenable: _ctx.voiceRecording,
              builder: (BuildContext context, Widget? _) {
                return WideComposerFloatingBox(
                  focused: _ctx.composerFocused && !isFluxerMobileOs,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      if (hasWideActionStack)
                        WideComposerActionStack(
                          composer: _ctx,
                          channelId: channelId,
                          guildId: guildId,
                          replyTo: replyTo,
                          editingMessage: editingMessage,
                          replyMentioning: replyMentioning,
                          chatNotifier: chatNotifier,
                        ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: _ctx.voiceRecording.isActive
                              ? 0
                              : WideComposerLayout.densePaddingYFor(
                                  touchPrimary: isTouchPrimaryInput(ref),
                                ),
                        ),
                        child: composerInput,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        ?composerSafeBar,
      ],
    );
  }
}
