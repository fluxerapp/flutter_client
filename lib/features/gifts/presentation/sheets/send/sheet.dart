import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_providers.dart';
import 'package:fluxer_app/features/chat/utils/messages/client_nonce.dart';
import 'package:fluxer_app/features/dm/providers/dm_providers.dart';
import 'package:fluxer_app/features/gifts/domain/claim_target.dart';
import 'package:fluxer_app/features/gifts/domain/limits.dart';
import 'package:fluxer_app/features/gifts/domain/link_expiry.dart';
import 'package:fluxer_app/features/gifts/domain/recipient.dart';
import 'package:fluxer_app/features/gifts/domain/send_channel.dart';
import 'package:fluxer_app/features/gifts/domain/send_delivery.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/purchase/sheet.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/recipient_picker/sheet.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/send/bulk_result.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/send/form.dart';
import 'package:fluxer_app/features/gifts/presentation/sheets/send/sent.dart';
import 'package:fluxer_app/features/gifts/presentation/widgets/sheet_frame.dart';
import 'package:fluxer_app/features/gifts/providers/gift_inventory_provider.dart';
import 'package:fluxer_app/features/gifts/providers/viewer_provider.dart';
import 'package:fluxer_app/features/gifts/services/link_service.dart';
import 'package:fluxer_app/features/gifts/services/link_sharing.dart';
import 'package:fluxer_app/features/gifts/utils/claim_rules.dart';
import 'package:fluxer_app/features/gifts/utils/gift_code_utils.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/features/gifts/utils/send_channel.dart';
import 'package:fluxer_app/features/settings/utils/commerce/user_settings_billing_nav.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_dart/export.dart';
import 'package:uuid/uuid.dart';

Future<void> showGiftSendSheet(
  BuildContext context, {
  String? channelId,
  String? giftCode,
  bool showBuyMore = false,
  bool purchased = false,
  bool bulk = false,
}) {
  return FluxerBottomSheet.show<void>(
    context,
    useRootNavigator: true,
    bottomGap: false,
    desktop: const FluxerDesktopPresentation(
      surface: FluxerDesktopSurface.modal,
      width: 440,
    ),
    builder: (BuildContext sheetContext, VoidCallback close) => GiftSendSheet(
      channelId: channelId,
      giftCode: giftCode,
      showBuyMore: showBuyMore,
      purchased: purchased,
      bulk: bulk,
    ),
  );
}

class GiftSendSheet extends ConsumerStatefulWidget {
  const GiftSendSheet({
    this.channelId,
    this.giftCode,
    this.showBuyMore = false,
    this.purchased = false,
    this.bulk = false,
    super.key,
  });

  final String? channelId;
  final String? giftCode;
  final bool showBuyMore;
  final bool purchased;
  final bool bulk;

  @override
  ConsumerState<GiftSendSheet> createState() => _GiftSendSheetState();
}

class _GiftSent {
  const _GiftSent({
    required this.url,
    required this.delivery,
    required this.delivered,
  });

  final String url;
  final GiftSendDelivery delivery;
  final bool delivered;
}

class _GiftSendSheetState extends ConsumerState<GiftSendSheet> {
  GiftSendChannel? _channel;
  List<GiftCodeMetadataResponse>? _gifts;
  String? _pinnedCode;
  String? _editCode;
  String? _selectedKey;
  GiftClaimTarget? _claimTarget;
  GiftRecipient? _recipient;
  String? _guildId;
  bool? _nonPremiumOnly;
  GiftLinkExpiry? _expiry;
  GiftSendDelivery? _submitting;
  _GiftSent? _sent;
  int? _count;
  CreateGiftLinksResponse? _bulkResult;
  String? _idempotencyKey;

  @override
  void initState() {
    super.initState();
    _pinnedCode = widget.giftCode;
    _channel = readGiftSendChannel(ref, widget.channelId);
    final String? dmRecipientId = _channel?.recipientId;
    if (dmRecipientId != null) {
      _recipient = GiftRecipient(
        id: dmRecipientId,
        name: _channel?.recipientName ?? dmRecipientId,
      );
    }
    unawaited(_loadGifts());
  }

  Future<void> _loadGifts() async {
    List<GiftCodeMetadataResponse> loaded;
    try {
      loaded = await fetchUserGifts(ref.read(fluxerClientProvider));
    } on Object catch (error) {
      talker.warning('[Gifts] Loading gifts failed: $error');
      loaded = const <GiftCodeMetadataResponse>[];
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _gifts = loaded;
      _editCode ??= loaded
          .where(
            (gift) =>
                gift.code == widget.giftCode &&
                gift.state == GiftShareStateSchema.shared,
          )
          .firstOrNull
          ?.code;
    });
  }

  Map<String, List<GiftCodeMetadataResponse>> get _readyGroups {
    return <String, List<GiftCodeMetadataResponse>>{
      for (final List<GiftCodeMetadataResponse> group in groupReadyGifts(
        _gifts ?? const <GiftCodeMetadataResponse>[],
      ))
        giftDurationKey(group.first): group,
    };
  }

  GiftCodeMetadataResponse? get _editingGift {
    final String? code = _editCode;
    if (code == null) {
      return null;
    }
    return _gifts?.where((gift) => gift.code == code).firstOrNull;
  }

  GiftCodeMetadataResponse? get _pinnedGift {
    final String? code = _pinnedCode;
    if (code == null) {
      return null;
    }
    return _gifts
        ?.where((gift) => gift.code == code && giftIsReadyToSend(gift))
        .firstOrNull;
  }

  String? _activeKey(Map<String, List<GiftCodeMetadataResponse>> groups) {
    final GiftCodeMetadataResponse? pinned = _pinnedGift;
    if (pinned != null) {
      return giftDurationKey(pinned);
    }
    final String? selected = _selectedKey;
    if (selected != null && groups.containsKey(selected)) {
      return selected;
    }
    return groups.keys.firstOrNull;
  }

  GiftCodeMetadataResponse? _giftToSend(
    Map<String, List<GiftCodeMetadataResponse>> groups,
  ) {
    final String? key = _activeKey(groups);
    return _editingGift ??
        _pinnedGift ??
        (key == null ? null : groups[key]?.firstOrNull);
  }

  GiftClaimTarget get _target {
    final GiftClaimTarget? chosen = _claimTarget;
    if (chosen != null) {
      return chosen;
    }
    final GiftCodeMetadataResponse? editing = _editingGift;
    if (editing != null) {
      if (editing.rules.recipient != null) {
        return GiftClaimTarget.person;
      }
      if (editing.rules.guild != null) {
        return GiftClaimTarget.community;
      }
      return GiftClaimTarget.anyone;
    }
    return widget.bulk ? GiftClaimTarget.anyone : GiftClaimTarget.person;
  }

  bool get _isEditing => _editingGift != null;

  bool get _canBuy => ref.watch(premiumGiftBillingNavVisibleProvider);

  bool get _premiumRule =>
      _nonPremiumOnly ?? _editingGift?.rules.nonPremiumOnly ?? false;

  GiftLinkExpiry get _expiryChoice =>
      _expiry ?? (_isEditing ? GiftLinkExpiry.keep : GiftLinkExpiry.never);

  GiftRecipient? get _effectiveRecipient {
    final GiftRecipient? chosen = _recipient;
    if (chosen != null) {
      return chosen;
    }
    final UserPartialResponse? recipient = _editingGift?.rules.recipient;
    if (recipient == null) {
      return null;
    }
    return GiftRecipient(
      id: recipient.id,
      name: giftCreatorDisplayName(recipient),
    );
  }

  String? get _effectiveGuildId =>
      _guildId ?? _editingGift?.rules.guild?.id ?? _channel?.guildId;

  bool _rulesComplete() {
    final GiftClaimTarget target = _target;
    return (target != GiftClaimTarget.person || _effectiveRecipient != null) &&
        (target != GiftClaimTarget.community || _effectiveGuildId != null);
  }

  void _close() => Navigator.of(context, rootNavigator: true).pop();

  void _invalidateInventory() => ref.invalidate(giftInventoryProvider);

  String _shareUrl(String shareCode) => giftShareUrl(
    giftBaseUrl: ref.read(instanceGiftBaseUrlProvider),
    code: shareCode,
  );

  Future<void> _postMessage(String channelId, String content) async {
    await ref
        .read(messageRepositoryProvider)
        .sendMessage(
          channelId: channelId,
          content: content,
          clientNonce: clientNonceGenerator.next(),
        );
  }

  Future<void> _submit(GiftSendDelivery delivery) async {
    final Map<String, List<GiftCodeMetadataResponse>> groups = _readyGroups;
    final GiftCodeMetadataResponse? gift = _giftToSend(groups);
    if (gift == null || !_rulesComplete() || _submitting != null) {
      return;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final GiftClaimTarget target = _target;
    final String? recipientId = target == GiftClaimTarget.person
        ? _effectiveRecipient?.id
        : null;
    final String? guildId = target == GiftClaimTarget.community
        ? _effectiveGuildId
        : null;
    final bool isEditing = _isEditing;
    final GiftLinkExpiry expiry = _expiryChoice;
    setState(() {
      _submitting = delivery;
      _selectedKey = giftDurationKey(gift);
    });
    bool replacedLink = false;
    final GiftCodeMetadataResponse? updated = await runGiftUpdate(
      context,
      ref,
      (FluxerClient client) async {
        GiftCodeMetadataResponse result = await updateGiftClaimRules(
          client,
          gift.code,
          recipientUserId: recipientId,
          guildId: guildId,
          nonPremiumOnly: _premiumRule,
        );
        if (!isEditing ||
            expiry != GiftLinkExpiry.keep ||
            result.shareCode == null) {
          replacedLink = result.shareCode != null;
          result = await createGiftLink(client, gift.code, expiry.expiresIn);
        }
        return result;
      },
    );
    if (!mounted) {
      return;
    }
    if (updated == null) {
      setState(() => _submitting = null);
      unawaited(_loadGifts());
      return;
    }
    setState(() {
      _gifts = <GiftCodeMetadataResponse>[
        for (final GiftCodeMetadataResponse item
            in _gifts ?? const <GiftCodeMetadataResponse>[])
          if (item.code == updated.code) updated else item,
      ];
    });
    _invalidateInventory();
    final String? shareCode = updated.shareCode;
    if (shareCode == null) {
      setState(() => _submitting = null);
      return;
    }
    final String url = _shareUrl(shareCode);
    final String content = recipientId != null ? '<@$recipientId> $url' : url;
    bool delivered = true;
    try {
      switch (delivery) {
        case GiftSendDelivery.post:
          final String? channelId = widget.channelId;
          if (channelId != null) {
            await _postMessage(channelId, content);
          }
        case GiftSendDelivery.dm:
          if (recipientId != null) {
            final String dmId = await ref
                .read(dmRepositoryProvider)
                .ensureDmChannel(recipientId);
            await _postMessage(dmId, url);
          }
        case GiftSendDelivery.copy:
          await Clipboard.setData(ClipboardData(text: url));
        case GiftSendDelivery.save:
          break;
      }
    } on Object catch (error) {
      talker.warning('[Gifts] Delivering gift link failed: $error');
      delivered = false;
      if (mounted) {
        await showErrorDialog(
          context,
          title: l10n.giftSendPostFailedTitle,
          body: l10n.giftSendPostFailedMessage,
        );
      }
    }
    if (!mounted) {
      return;
    }
    if (delivery == GiftSendDelivery.save) {
      ref
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: replacedLink
                  ? l10n.giftNewLinkMade
                  : l10n.giftSendUpdated,
              variant: FluxerToastVariant.success,
            ),
          );
      _close();
      return;
    }
    setState(() {
      _submitting = null;
      _sent = _GiftSent(url: url, delivery: delivery, delivered: delivered);
    });
  }

  Future<void> _submitBulk() async {
    final Map<String, List<GiftCodeMetadataResponse>> groups = _readyGroups;
    final GiftCodeMetadataResponse? gift = _giftToSend(groups);
    final int count = _bulkCount(groups);
    if (gift == null || !_rulesComplete() || _submitting != null || count < 1) {
      return;
    }
    final GiftClaimTarget target = _target;
    final String idempotencyKey = _idempotencyKey ??= const Uuid().v4();
    setState(() => _submitting = GiftSendDelivery.copy);
    final CreateGiftLinksResponse? result = await runGiftUpdate(
      context,
      ref,
      (FluxerClient client) => createGiftLinks(
        client,
        durationType: gift.durationType,
        durationQuantity: gift.durationQuantity,
        count: count,
        guildId: target == GiftClaimTarget.community ? _effectiveGuildId : null,
        nonPremiumOnly: _premiumRule,
        expiresIn: _expiryChoice.expiresIn,
        idempotencyKey: idempotencyKey,
      ),
    );
    if (!mounted) {
      return;
    }
    setState(() {
      _submitting = null;
      if (result != null) {
        _idempotencyKey = null;
        _bulkResult = result;
      }
    });
    if (result != null) {
      _invalidateInventory();
    } else {
      unawaited(_loadGifts());
    }
  }

  int _maxCount(Map<String, List<GiftCodeMetadataResponse>> groups) {
    final String? key = _activeKey(groups);
    final int ready = key == null ? 0 : groups[key]?.length ?? 0;
    return math.min(kGiftMaxQuantity, ready);
  }

  int _bulkCount(Map<String, List<GiftCodeMetadataResponse>> groups) {
    final int max = _maxCount(groups);
    return math.min(_count ?? max, max);
  }

  Future<void> _pickRecipient() async {
    final GiftRecipient? picked = await showGiftRecipientPicker(
      context,
      guildId: _channel?.guildId,
      channelId: _channel?.isPrivate ?? false ? _channel?.id : null,
      excludedUserId: accountUserIdOrNull(ref),
    );
    if (picked != null && mounted) {
      setState(() => _recipient = picked);
    }
  }

  void _sendAnother() {
    setState(() {
      _pinnedCode = null;
      _recipient = null;
      _sent = null;
    });
  }

  void _buyMore() {
    final BuildContext rootContext = Navigator.of(
      context,
      rootNavigator: true,
    ).context;
    _close();
    unawaited(
      showGiftPurchaseSheet(
        rootContext,
        chatChannelId: widget.channelId,
        reuseLastChoice: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String title = _isEditing ? l10n.giftEditTitle : l10n.giftSendTitle;
    final List<GiftCodeMetadataResponse>? gifts = _gifts;
    if (gifts == null) {
      return GiftSheetFrame(
        title: title,
        body: const Padding(
          padding: EdgeInsets.symmetric(vertical: 32),
          child: Center(child: FluxerLoadingSpinner()),
        ),
      );
    }
    final CreateGiftLinksResponse? bulkResult = _bulkResult;
    if (bulkResult != null) {
      return _buildBulkResult(l10n, bulkResult);
    }
    final Map<String, List<GiftCodeMetadataResponse>> groups = _readyGroups;
    final _GiftSent? sent = _sent;
    if (sent != null) {
      return _buildSent(l10n, sent, groups);
    }
    final GiftCodeMetadataResponse? gift = _giftToSend(groups);
    if (gift == null) {
      return GiftSheetFrame(
        title: title,
        body: Text(
          l10n.giftSendNoGiftsReady,
          style: context.textStyles.bodySmall.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        actions: <Widget>[
          FluxerButton.secondary(
            fitContent: true,
            label: l10n.giftSendCancel,
            onPressed: _close,
          ),
          if (_canBuy)
            FluxerButton.primary(
              fitContent: true,
              label: l10n.giftSendBuyGift,
              onPressed: _buyMore,
            ),
        ],
      );
    }
    return _buildForm(l10n, title, gift, groups);
  }

  Widget _buildForm(
    FluxerLocalizations l10n,
    String title,
    GiftCodeMetadataResponse gift,
    Map<String, List<GiftCodeMetadataResponse>> groups,
  ) {
    final bool isEditing = _isEditing;
    final GiftSendChannel? channel = _channel;
    final bool inChannel = channel != null && channel.canPost;
    final bool showGiftPicker =
        !isEditing && _pinnedGift == null && groups.length > 1;
    final String dialogTitle = showGiftPicker || isEditing
        ? title
        : l10n.giftSendDurationTitle(giftMetadataDurationText(l10n, gift));
    final GiftClaimTarget target = _target;
    final bool busy = _submitting != null;
    final bool canSubmit = !busy && _rulesComplete();
    final Map<String, String> guildNames = ref.watch(joinedGuildNamesProvider);
    final List<GiftSendFormOption> guildOptions = <GiftSendFormOption>[
      for (final MapEntry<String, String> entry in guildNames.entries)
        GiftSendFormOption(value: entry.key, label: entry.value),
    ]..sort((a, b) => a.label.toLowerCase().compareTo(b.label.toLowerCase()));
    final int bulkCount = _bulkCount(groups);
    final Widget form = GiftSendForm(
      enabled: !busy,
      bulk: widget.bulk,
      isEditing: isEditing,
      giftOptions: showGiftPicker
          ? <GiftSendFormOption>[
              for (final MapEntry<String, List<GiftCodeMetadataResponse>> entry
                  in groups.entries)
                GiftSendFormOption(
                  value: entry.key,
                  label: l10n.giftSendReadyOption(
                    giftMetadataDurationText(l10n, entry.value.first),
                    entry.value.length,
                  ),
                ),
            ]
          : const <GiftSendFormOption>[],
      selectedGiftKey: _activeKey(groups),
      onGiftChanged: (String key) => setState(() => _selectedKey = key),
      count: bulkCount,
      maxCount: _maxCount(groups),
      onCountChanged: (int value) => setState(() => _count = value),
      target: target,
      onTargetChanged: (GiftClaimTarget value) =>
          setState(() => _claimTarget = value),
      recipientName: _effectiveRecipient?.name,
      onPickRecipient: () => unawaited(_pickRecipient()),
      guildOptions: guildOptions,
      guildId: _effectiveGuildId,
      onGuildChanged: (String value) => setState(() => _guildId = value),
      nonPremiumOnly: _premiumRule,
      onNonPremiumOnlyChanged: (bool value) =>
          setState(() => _nonPremiumOnly = value),
      expiry: _expiryChoice,
      onExpiryChanged: (GiftLinkExpiry value) =>
          setState(() => _expiry = value),
    );
    if (widget.bulk) {
      return GiftSheetFrame(
        title: dialogTitle,
        body: form,
        actions: <Widget>[
          FluxerButton.primary(
            fitContent: true,
            label: l10n.giftSendMakeLinks(bulkCount),
            isLoading: busy,
            onPressed: canSubmit && bulkCount > 0
                ? () => unawaited(_submitBulk())
                : null,
          ),
        ],
      );
    }
    VoidCallback? action(GiftSendDelivery delivery) =>
        canSubmit ? () => unawaited(_submit(delivery)) : null;
    final bool copyIsPrimary =
        !isEditing && !inChannel && target != GiftClaimTarget.person;
    final Widget copyButton = copyIsPrimary
        ? FluxerButton.primary(
            fitContent: true,
            label: l10n.giftInventoryCopyLink,
            isLoading: _submitting == GiftSendDelivery.copy,
            onPressed: action(GiftSendDelivery.copy),
          )
        : FluxerButton.secondary(
            fitContent: true,
            label: l10n.giftInventoryCopyLink,
            isLoading: _submitting == GiftSendDelivery.copy,
            onPressed: action(GiftSendDelivery.copy),
          );
    return GiftSheetFrame(
      title: dialogTitle,
      body: form,
      actions: <Widget>[
        if (widget.showBuyMore && _canBuy)
          FluxerButton.secondary(
            fitContent: true,
            label: l10n.giftSendBuyMore,
            onPressed: _buyMore,
          ),
        copyButton,
        if (isEditing && inChannel)
          FluxerButton.secondary(
            fitContent: true,
            label: l10n.giftSendSave,
            isLoading: _submitting == GiftSendDelivery.save,
            onPressed: action(GiftSendDelivery.save),
          )
        else if (isEditing)
          FluxerButton.primary(
            fitContent: true,
            label: l10n.giftSendSave,
            isLoading: _submitting == GiftSendDelivery.save,
            onPressed: action(GiftSendDelivery.save),
          ),
        if (inChannel)
          FluxerButton.primary(
            fitContent: true,
            label: channel.isPrivate
                ? l10n.giftSendSend
                : l10n.giftSendPostInChannel(channel.name),
            isLoading: _submitting == GiftSendDelivery.post,
            onPressed: action(GiftSendDelivery.post),
          )
        else if (target == GiftClaimTarget.person && !isEditing)
          FluxerButton.primary(
            fitContent: true,
            label: l10n.giftSendAsDm,
            isLoading: _submitting == GiftSendDelivery.dm,
            onPressed: action(GiftSendDelivery.dm),
          ),
      ],
    );
  }

  Widget _buildSent(
    FluxerLocalizations l10n,
    _GiftSent sent,
    Map<String, List<GiftCodeMetadataResponse>> groups,
  ) {
    final String? key = _activeKey(groups);
    final int remaining = key == null ? 0 : groups[key]?.length ?? 0;
    final bool canSendAnother = !_isEditing && remaining > 0;
    final bool canBuyMore =
        _canBuy && !_isEditing && (widget.showBuyMore || widget.purchased);
    final String title = !sent.delivered
        ? l10n.giftSendLinkReadyTitle
        : sent.delivery == GiftSendDelivery.copy
        ? l10n.giftSendLinkCopiedTitle
        : l10n.giftSendSentTitle;
    return GiftSheetFrame(
      title: title,
      body: GiftSentView(url: sent.url, delivered: sent.delivered),
      actions: canSendAnother || canBuyMore
          ? <Widget>[
              if (canBuyMore)
                FluxerButton.secondary(
                  fitContent: true,
                  label: l10n.giftSendBuyMore,
                  onPressed: _buyMore,
                ),
              if (canSendAnother)
                FluxerButton.primary(
                  fitContent: true,
                  label: l10n.giftSendAnother,
                  onPressed: _sendAnother,
                ),
            ]
          : <Widget>[
              FluxerButton.primary(
                fitContent: true,
                label: l10n.giftSendDone,
                onPressed: _close,
              ),
            ],
    );
  }

  Widget _buildBulkResult(
    FluxerLocalizations l10n,
    CreateGiftLinksResponse result,
  ) {
    final List<GiftCodeMetadataResponse> linked = result.gifts
        .where((gift) => gift.shareCode != null)
        .toList();
    final int made = result.gifts.length;
    return GiftSheetFrame(
      title: made > 0
          ? l10n.giftSendLinksReadyTitle(made)
          : l10n.giftSendLinkReadyTitle,
      body: GiftBulkResultView(
        urls: <String>[
          for (final GiftCodeMetadataResponse gift in linked)
            _shareUrl(gift.shareCode!),
        ],
        requested: result.requested,
      ),
      actions: made > 0
          ? <Widget>[
              FluxerButton.secondary(
                fitContent: true,
                label: l10n.giftSendDownload,
                onPressed: () =>
                    unawaited(saveGiftLinks(context, ref, result.gifts)),
              ),
              FluxerButton.primary(
                fitContent: true,
                label: l10n.giftInventoryCopyLinks,
                onPressed: () =>
                    unawaited(copyGiftLinks(context, ref, result.gifts)),
              ),
            ]
          : <Widget>[
              FluxerButton.primary(
                fitContent: true,
                label: l10n.giftSendDone,
                onPressed: _close,
              ),
            ],
    );
  }
}
