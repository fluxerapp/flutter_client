import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/utils/messages/client_nonce.dart';
import 'package:fluxer_app/features/gifts/domain/chat_send_offer.dart';
import 'package:fluxer_app/features/gifts/domain/send_channel.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/send/sheet.dart';
import 'package:fluxer_app/features/gifts/providers/chat_send_provider.dart';
import 'package:fluxer_app/features/gifts/services/link_service.dart';
import 'package:fluxer_app/features/gifts/utils/gift_code_utils.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/features/gifts/utils/send_channel.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/export.dart';

class GiftChatSendBar extends ConsumerStatefulWidget {
  const GiftChatSendBar({required this.channelId, super.key});

  final String channelId;

  @override
  ConsumerState<GiftChatSendBar> createState() => _GiftChatSendBarState();
}

class _GiftChatSendBarState extends ConsumerState<GiftChatSendBar> {
  static const double _kIconSize = 16;
  static const EdgeInsets _kPadding = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 8,
  );

  bool _sending = false;

  Future<void> _send() async {
    setState(() => _sending = true);
    try {
      await _deliver();
    } on Object catch (error) {
      talker.warning('[Gifts] Sending gift from the chat bar failed: $error');
    } finally {
      if (mounted) {
        setState(() => _sending = false);
      }
    }
  }

  Future<void> _deliver() async {
    final String channelId = widget.channelId;
    final List<String> codes = await ref
        .read(giftChatSendProvider.notifier)
        .takeHeldCodes(channelId);
    if (!mounted || codes.isEmpty) {
      return;
    }
    final GiftSendChannel? channel = readGiftSendChannel(ref, channelId);
    if (channel == null || !channel.canPost) {
      return;
    }
    final String? recipientId = channel.isDm ? channel.recipientId : null;
    if (recipientId == null) {
      await showGiftSendSheet(
        context,
        channelId: channelId,
        giftCode: codes.first,
        purchased: true,
      );
      return;
    }
    for (final String code in codes) {
      if (!mounted) {
        return;
      }
      final GiftCodeMetadataResponse? linked = await runGiftUpdate(
        context,
        ref,
        (FluxerClient client) async {
          await updateGiftClaimRules(
            client,
            code,
            recipientUserId: recipientId,
            guildId: null,
            nonPremiumOnly: false,
          );
          return await createGiftLink(client, code, null);
        },
      );
      final String? shareCode = linked?.shareCode;
      if (linked == null) {
        return;
      }
      if (shareCode != null) {
        await ref
            .read(messageRepositoryProvider)
            .sendMessage(
              channelId: channelId,
              content: giftShareUrl(
                giftBaseUrl: ref.read(instanceGiftBaseUrlProvider),
                code: shareCode,
              ),
              clientNonce: clientNonceGenerator.next(),
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final GiftChatSendOffer? offer = ref.watch(
      giftChatSendProvider.select(
        (Map<String, GiftChatSendOffer> offers) => offers[widget.channelId],
      ),
    );
    if (offer == null) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final GiftSendChannel? channel = readGiftSendChannel(ref, widget.channelId);
    final int count = offer.codes.length;
    final String length = giftLengthLabel(
      l10n,
      offer.durationType,
      offer.durationQuantity,
    );
    final String? recipientName = (channel?.isDm ?? false)
        ? channel?.recipientName
        : null;
    final String question = recipientName != null
        ? l10n.giftChatSendToPerson(count, length, recipientName)
        : l10n.giftChatSendHere(count, length);
    final FluxerButtonSize buttonSize = usesDesktopPointerUi(context)
        ? FluxerButtonSize.superCompact
        : FluxerButtonSize.compact;
    return Padding(
      padding: _kPadding,
      child: Row(
        spacing: layout.s3,
        children: <Widget>[
          Expanded(
            child: Row(
              spacing: layout.s2,
              children: <Widget>[
                PhosphorIcon(
                  PhosphorIconsRegular.gift,
                  size: _kIconSize,
                  color: colors.textPrimaryMuted,
                ),
                Expanded(
                  child: Text(
                    question,
                    style: context.textStyles.bodySmall.copyWith(
                      fontSize: 13,
                      height: 18 / 13,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: layout.s2,
            children: <Widget>[
              FluxerButton.secondary(
                size: buttonSize,
                fitContent: true,
                label: l10n.giftChatNotNow,
                onPressed: _sending
                    ? null
                    : () => ref
                          .read(giftChatSendProvider.notifier)
                          .dismiss(widget.channelId),
              ),
              FluxerButton.primary(
                size: buttonSize,
                fitContent: true,
                isLoading: _sending,
                label: l10n.giftChatSend,
                onPressed: _sending ? null : () => unawaited(_send()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
