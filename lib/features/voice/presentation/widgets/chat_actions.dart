import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/providers/unread_provider.dart';
import 'package:fluxer_app/features/chat/domain/channel_details_jump_request.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/channel_details_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/header_icon_button.dart';
import 'package:fluxer_app/features/chat/providers/channel/pins_open_request_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/utils/channel_details_jump.dart';
import 'package:fluxer_app/features/chat/utils/channel_header_utils.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/search/presentation/pages/mobile_page.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

class VoiceChatActions extends ConsumerWidget {
  const VoiceChatActions({
    required this.channelId,
    required this.onClose,
    super.key,
  });

  final String channelId;
  final VoidCallback onClose;

  Future<void> _jumpFrom(
    BuildContext context,
    WidgetRef ref,
    Future<ChannelDetailsJumpRequest?> Function() pick,
  ) async {
    final ProviderContainer container = ref.container;
    FocusManager.instance.primaryFocus?.unfocus();
    container.read(expressionPanelProvider.notifier).close();
    container.read(attachmentPanelProvider.notifier).close();
    final ChannelDetailsJumpRequest? request = await pick();
    if (request == null) {
      return;
    }
    if (context.mounted) {
      if (request.message.channelId == channelId) {
        await container
            .read(chatViewModelProvider.notifier)
            .goToRepliedMessage(
              channelId: channelId,
              messageId: request.message.id,
            );
        return;
      }
      onClose();
    }
    await executeChannelDetailsJumpRequest(
      container: container,
      request: request,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Channel? channel =
        ref.watch(channelByIdProvider(channelId)).value ??
        ref.watch(
          channelListViewModelProvider.select(
            (ChannelListState state) => findChannelById(state, channelId),
          ),
        );
    final DmConversation? dm = channel == null
        ? ref.watch(
            dmViewModelProvider.select(
              (state) => findDmById(state.conversations, channelId),
            ),
          )
        : null;
    final bool gateUp = watchMatureContentGateUp(ref, channelId);
    final bool showPins =
        !gateUp && shouldShowPinsForContext(channel: channel, dm: dm);
    final bool showSearch =
        !gateUp && shouldShowSearchForContext(channel: channel, dm: dm);

    void openPins() => unawaited(
      _jumpFrom(
        context,
        ref,
        () => showChannelDetailsSheet(
          context,
          channel: channel,
          dm: dm,
          initialTab: ChannelDetailsInitialTab.pins,
        ),
      ),
    );

    void openSearch() => unawaited(
      _jumpFrom(
        context,
        ref,
        () => showChannelSearchPage(
          context,
          channelId: channelId,
          guildId: channel?.guildId,
        ),
      ),
    );

    ref.listen<int>(channelPinsOpenRequestProvider, (int? _, int _) {
      if (showPins &&
          (isMobileLayout(context) || !usesDesktopPointerUi(context))) {
        openPins();
      }
    });
    if (!showPins && !showSearch) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool hasUnreadPins =
        ref.watch(channelUnreadProvider(channelId)).value?.hasUnreadPins ??
        false;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (showPins)
          ChannelHeaderIconButton(
            icon: PhosphorIconsFill.pushPin,
            label: hasUnreadPins
                ? l10n.channelHeaderPinnedMessagesUnread
                : l10n.channelHeaderPinnedMessages,
            showIndicator: hasUnreadPins,
            onPressed: openPins,
          ),
        if (showSearch)
          ChannelHeaderIconButton(
            icon: PhosphorIconsBold.magnifyingGlass,
            label: l10n.channelDetailsSearchHint,
            onPressed: openSearch,
          ),
      ],
    );
  }
}
