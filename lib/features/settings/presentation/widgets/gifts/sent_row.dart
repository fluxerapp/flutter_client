import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/send/sheet.dart';
import 'package:fluxer_app/features/gifts/providers/viewer_provider.dart';
import 'package:fluxer_app/features/gifts/services/link_service.dart';
import 'package:fluxer_app/features/gifts/utils/claim_rules.dart';
import 'package:fluxer_app/features/gifts/utils/gift_code_utils.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/gifts/list_row.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/gifts/more_button.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';
import 'package:fluxer_dart/export.dart';

enum _SentLinkAction { renew, stop }

class GiftSentRow extends ConsumerStatefulWidget {
  const GiftSentRow({
    required this.gift,
    required this.onChanged,
    this.focused = false,
    super.key,
  });

  final GiftCodeMetadataResponse gift;
  final VoidCallback onChanged;
  final bool focused;

  @override
  ConsumerState<GiftSentRow> createState() => _GiftSentRowState();
}

class _GiftSentRowState extends ConsumerState<GiftSentRow> {
  bool _busy = false;

  String? get _url {
    final String? shareCode = widget.gift.shareCode;
    if (shareCode == null) {
      return null;
    }
    return giftShareUrl(
      giftBaseUrl: ref.read(instanceGiftBaseUrlProvider),
      code: shareCode,
    );
  }

  Future<void> _copy() async {
    final String? url = _url;
    if (url == null) {
      return;
    }
    await copyToClipboard(
      context: context,
      value: url,
      message: FluxerLocalizations.of(context).giftInventoryLinkCopied,
    );
  }

  Future<void> _edit() async {
    await showGiftSendSheet(context, giftCode: widget.gift.code);
    widget.onChanged();
  }

  Future<void> _runLinkAction(_SentLinkAction action) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    setState(() => _busy = true);
    final GiftCodeMetadataResponse? result = await runGiftUpdate(
      context,
      ref,
      (FluxerClient client) => switch (action) {
        _SentLinkAction.renew => createGiftLink(client, widget.gift.code, null),
        _SentLinkAction.stop => stopGiftLink(client, widget.gift.code),
      },
    );
    if (!mounted) {
      return;
    }
    setState(() => _busy = false);
    if (result != null) {
      ref
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: action == _SentLinkAction.renew
                  ? l10n.giftNewLinkMade
                  : l10n.giftInventoryLinkStopped,
              variant: FluxerToastVariant.success,
            ),
          );
    }
    widget.onChanged();
  }

  String _menuTitle(
    FluxerLocalizations l10n,
    String length,
    Map<String, String> guildNames,
  ) {
    final GiftClaimRulesResponse rules = widget.gift.rules;
    if (giftRecipientGone(rules)) {
      return length;
    }
    final UserPartialResponse? recipient = rules.recipient;
    if (recipient != null) {
      return l10n.giftInventorySentMenuTitleForUser(
        length,
        giftCreatorDisplayName(recipient),
      );
    }
    final String? communityName = giftCommunityName(rules, guildNames);
    if (communityName != null) {
      return l10n.giftInventorySentMenuTitleForCommunity(length, communityName);
    }
    return l10n.giftInventorySentMenuTitleForAnyone(length);
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final GiftCodeMetadataResponse gift = widget.gift;
    final Map<String, String> guildNames = ref.watch(joinedGuildNamesProvider);
    final String? expiry = giftLinkExpiryText(l10n, gift.linkExpiresAt);
    final List<String> meta = giftRecipientGone(gift.rules)
        ? <String>[l10n.giftInventoryCantBeClaimed]
        : <String>[
            ...giftRuleLines(
              l10n,
              gift.rules,
              includeAnyone: true,
              guildNames: guildNames,
            ),
            ?expiry,
          ];
    final String length = giftMetadataLengthText(l10n, gift);
    final bool compactCopy = isMobileLayout(context);
    return GiftListRow(
      title: length,
      meta: meta,
      focused: widget.focused,
      actions: <Widget>[
        if (gift.shareCode != null)
          FluxerButton.secondary(
            size: giftRowButtonSize(context),
            fitContent: !compactCopy,
            isSquare: compactCopy,
            icon: compactCopy ? PhosphorIconsBold.copy : null,
            label: compactCopy ? null : l10n.giftInventoryCopyLink,
            semanticLabel: compactCopy ? l10n.giftInventoryCopyLink : null,
            onPressed: _busy ? null : () => unawaited(_copy()),
          ),
        GiftMoreButton(
          title: _menuTitle(l10n, length, guildNames),
          busy: _busy,
          builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
            FluxerMenuItem(
              label: l10n.giftInventoryEdit,
              onPressed: () {
                close();
                unawaited(_edit());
              },
            ),
            FluxerMenuItem(
              label: l10n.giftInventoryNewLink,
              onPressed: () {
                close();
                unawaited(_runLinkAction(_SentLinkAction.renew));
              },
            ),
            FluxerMenuItem(
              label: l10n.giftInventoryStopLink,
              isDanger: true,
              onPressed: () {
                close();
                unawaited(_runLinkAction(_SentLinkAction.stop));
              },
            ),
          ],
        ),
      ],
    );
  }
}
