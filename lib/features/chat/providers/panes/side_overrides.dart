import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/chat/domain/pane_role.dart';
import 'package:fluxer_app/features/chat/providers/channel/pins_open_request_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/core/message_pagination_coordinator.dart';
import 'package:fluxer_app/features/chat/providers/core/read_viewport_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/providers/panes/role_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_gallery_controller.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/bottom_input_slot_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/publish_nudge_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/indicator_shake_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/rate_limited_alert_provider.dart';
import 'package:fluxer_app/features/emoji/providers/emoji_info_provider.dart';
import 'package:fluxer_app/features/favorites/providers/picker_request_provider.dart';
import 'package:fluxer_app/features/input/providers/chat_keybind_effects_provider.dart';
import 'package:fluxer_app/features/input/providers/composer_focus_coordinator_provider.dart';
import 'package:fluxer_app/features/input/providers/focused_message_provider.dart';
import 'package:fluxer_app/features/input/providers/message_keyboard_navigation_provider.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';

List<Override> sideChatOverrides() => <Override>[
  chatPaneRoleProvider.overrideWithValue(ChatPaneRole.side),
  activeChannelIdProvider.overrideWith(
    (Ref ref) =>
        ref.watch(chatPanesProvider.select((state) => state.sideChannelId)),
  ),
  activeGuildIdProvider.overrideWith(
    (Ref ref) =>
        ref.watch(chatPanesProvider.select((state) => state.sideGuildId)),
  ),
  ...kSideScopedProviders,
];

final List<Override> kSideScopedProviders = <Override>[
  contextualGuildIdProvider,
  emojiInfoResolvedProvider,
  chatViewModelProvider,
  chatReadViewportProvider,
  messagePaginationCoordinatorProvider,
  publishNudgeMessageIdProvider,
  expressionPanelProvider,
  expressionPanelTabProvider,
  expressionPanelContentFadeProvider,
  expressionPanelHeightProvider,
  composerPanelDismissRequestProvider,
  composerPanelClosingProvider,
  pendingEmojiInsertProvider,
  pendingComposerBackspaceProvider,
  pendingGifSelectionProvider,
  pendingStickerSelectionProvider,
  pendingFavoriteMemeSelectionProvider,
  pendingFavoriteItemSelectionProvider,
  attachmentPanelProvider,
  attachmentGalleryControllerProvider,
  bottomInputSlotProvider,
  channelPinsOpenRequestProvider,
  channelHeaderSearchProvider,
  favoritesPickerRequestProvider,
  slowmodeRateLimitedAlertProvider,
  slowmodeIndicatorShakeProvider,
  focusedMessageProvider,
  chatKeybindEffectsProvider,
  messageKeyboardNavigationProvider,
  composerFocusCoordinatorProvider,
];
