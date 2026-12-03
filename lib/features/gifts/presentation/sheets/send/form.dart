import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/gifts/domain/claim_target.dart';
import 'package:fluxer_app/features/gifts/domain/link_expiry.dart';
import 'package:fluxer_app/features/gifts/presentation/widgets/picker_field.dart';
import 'package:fluxer_app/features/gifts/presentation/widgets/quantity_stepper.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/features/ui/checkbox/fluxer_checkbox.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class GiftSendFormOption {
  const GiftSendFormOption({required this.value, required this.label});

  final String value;
  final String label;
}

class GiftSendForm extends StatelessWidget {
  const GiftSendForm({
    required this.enabled,
    required this.bulk,
    required this.isEditing,
    required this.giftOptions,
    required this.selectedGiftKey,
    required this.onGiftChanged,
    required this.count,
    required this.maxCount,
    required this.onCountChanged,
    required this.target,
    required this.onTargetChanged,
    required this.recipientName,
    required this.onPickRecipient,
    required this.guildOptions,
    required this.guildId,
    required this.onGuildChanged,
    required this.nonPremiumOnly,
    required this.onNonPremiumOnlyChanged,
    required this.expiry,
    required this.onExpiryChanged,
    super.key,
  });

  static const double _kInlineSelectWidth = 152;
  static const double _kClaimFieldMinWidth = 160;

  final bool enabled;
  final bool bulk;
  final bool isEditing;
  final List<GiftSendFormOption> giftOptions;
  final String? selectedGiftKey;
  final ValueChanged<String> onGiftChanged;
  final int count;
  final int maxCount;
  final ValueChanged<int> onCountChanged;
  final GiftClaimTarget target;
  final ValueChanged<GiftClaimTarget> onTargetChanged;
  final String? recipientName;
  final VoidCallback onPickRecipient;
  final List<GiftSendFormOption> guildOptions;
  final String? guildId;
  final ValueChanged<String> onGuildChanged;
  final bool nonPremiumOnly;
  final ValueChanged<bool> onNonPremiumOnlyChanged;
  final GiftLinkExpiry expiry;
  final ValueChanged<GiftLinkExpiry> onExpiryChanged;

  String _expiryLabel(FluxerLocalizations l10n, GiftLinkExpiry expiry) {
    return switch (expiry) {
      GiftLinkExpiry.keep => l10n.giftSendKeepCurrent,
      GiftLinkExpiry.never => l10n.giftSendNever,
      GiftLinkExpiry.oneHour => l10n.giftSendOneHour,
      GiftLinkExpiry.oneDay => l10n.giftSendOneDay,
      GiftLinkExpiry.sevenDays => l10n.giftSendSevenDays,
      GiftLinkExpiry.thirtyDays => l10n.giftSendThirtyDays,
    };
  }

  String _targetLabel(FluxerLocalizations l10n, GiftClaimTarget target) {
    return switch (target) {
      GiftClaimTarget.person => l10n.giftSendSpecificPerson,
      GiftClaimTarget.community => l10n.giftSendCommunityMembers,
      GiftClaimTarget.anyone => l10n.giftForAnyone,
    };
  }

  Widget _inlineField(BuildContext context, String label, Widget field) {
    return Row(
      spacing: context.layout.s3,
      children: <Widget>[
        Expanded(
          child: Text(
            label,
            style: context.textStyles.bodySmall.copyWith(
              fontSize: 14,
              height: 20 / 14,
              color: context.colors.textPrimary,
            ),
          ),
        ),
        SizedBox(width: _kInlineSelectWidth, child: field),
      ],
    );
  }

  Widget? _claimPicker(FluxerLocalizations l10n) {
    return switch (target) {
      GiftClaimTarget.person => GiftPickerField(
        label: l10n.giftSendPersonField,
        placeholder: l10n.giftSendChoosePerson,
        value: recipientName,
        enabled: enabled,
        onTap: onPickRecipient,
      ),
      GiftClaimTarget.community => FluxerSelect<String>(
        hint: l10n.giftSendChooseCommunity,
        semanticLabel: l10n.giftSendCommunityField,
        sheetTitle: l10n.giftSendCommunityField,
        value: guildId,
        stretch: true,
        enabled: enabled,
        items: <FluxerSelectItem<String>>[
          for (final GiftSendFormOption option in guildOptions)
            FluxerSelectItem<String>(value: option.value, label: option.label),
        ],
        onChanged: onGuildChanged,
      ),
      GiftClaimTarget.anyone => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final List<GiftClaimTarget> targets = <GiftClaimTarget>[
      if (!bulk) GiftClaimTarget.person,
      GiftClaimTarget.community,
      GiftClaimTarget.anyone,
    ];
    final List<GiftLinkExpiry> expiries = <GiftLinkExpiry>[
      if (isEditing) GiftLinkExpiry.keep,
      ...GiftLinkExpiry.choices,
    ];
    final Widget targetSelect = FluxerSelect<GiftClaimTarget>(
      semanticLabel: l10n.giftSendWhoCanClaim,
      sheetTitle: l10n.giftSendWhoCanClaim,
      value: target,
      stretch: true,
      enabled: enabled,
      enableSearch: false,
      items: <FluxerSelectItem<GiftClaimTarget>>[
        for (final GiftClaimTarget option in targets)
          FluxerSelectItem<GiftClaimTarget>(
            value: option,
            label: _targetLabel(l10n, option),
          ),
      ],
      onChanged: onTargetChanged,
    );
    final Widget? picker = _claimPicker(l10n);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: layout.s4,
      children: <Widget>[
        if (bulk && maxCount > 1)
          _inlineField(
            context,
            l10n.giftSendHowMany,
            GiftQuantityStepper(
              value: count,
              max: maxCount,
              enabled: enabled,
              expand: true,
              onChanged: onCountChanged,
            ),
          ),
        if (giftOptions.length > 1)
          FluxerSelect<String>(
            semanticLabel: l10n.giftSendGiftField,
            sheetTitle: l10n.giftSendGiftField,
            value: selectedGiftKey,
            stretch: true,
            enabled: enabled,
            enableSearch: false,
            items: <FluxerSelectItem<String>>[
              for (final GiftSendFormOption option in giftOptions)
                FluxerSelectItem<String>(
                  value: option.value,
                  label: option.label,
                ),
            ],
            onChanged: onGiftChanged,
          ),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool sideBySide =
                picker != null &&
                constraints.maxWidth >= _kClaimFieldMinWidth * 2 + layout.s2;
            if (picker == null) {
              return targetSelect;
            }
            if (!sideBySide) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: layout.s2,
                children: <Widget>[targetSelect, picker],
              );
            }
            return Row(
              spacing: layout.s2,
              children: <Widget>[
                Expanded(child: targetSelect),
                Expanded(child: picker),
              ],
            );
          },
        ),
        if (target == GiftClaimTarget.anyone)
          Text(
            l10n.giftSendAnyoneNote,
            style: context.textStyles.bodySmall.copyWith(
              fontSize: 13,
              height: 18 / 13,
              color: context.colors.textPrimaryMuted,
            ),
          ),
        FluxerCheckbox(
          value: nonPremiumOnly,
          enabled: enabled,
          label: l10n.giftOnlyWithoutPremium(kPremiumProductName),
          onChanged: (bool? value) => onNonPremiumOnlyChanged(value ?? false),
        ),
        _inlineField(
          context,
          l10n.giftSendLinkExpires,
          FluxerSelect<GiftLinkExpiry>(
            semanticLabel: l10n.giftSendLinkExpires,
            sheetTitle: l10n.giftSendLinkExpires,
            value: expiry,
            stretch: true,
            enabled: enabled,
            enableSearch: false,
            items: <FluxerSelectItem<GiftLinkExpiry>>[
              for (final GiftLinkExpiry option in expiries)
                FluxerSelectItem<GiftLinkExpiry>(
                  value: option,
                  label: _expiryLabel(l10n, option),
                ),
            ],
            onChanged: onExpiryChanged,
          ),
        ),
      ],
    );
  }
}
