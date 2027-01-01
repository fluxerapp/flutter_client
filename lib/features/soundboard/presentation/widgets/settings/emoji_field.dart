import 'dart:async';

import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/glyph.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/emoji_picker/fluxer_emoji_picker_popout.dart';
import 'package:fluxer_app/features/ui/emoji_picker/fluxer_emoji_picker_sheet.dart';
import 'package:fluxer_app/features/ui/emoji_picker/fluxer_selected_emoji.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

typedef SoundEmoji = ({String? id, String? name});

class SoundEmojiField extends StatefulWidget {
  const SoundEmojiField({
    required this.guildId,
    required this.emoji,
    required this.onChanged,
    super.key,
  });

  final String guildId;
  final SoundEmoji? emoji;
  final ValueChanged<SoundEmoji?> onChanged;

  @override
  State<SoundEmojiField> createState() => _SoundEmojiFieldState();
}

class _SoundEmojiFieldState extends State<SoundEmojiField> {
  static const List<ExpressionPickerTab> _kTabs = <ExpressionPickerTab>[
    ExpressionPickerTab.emojis,
  ];
  static const double _kDesktopSize = 40;
  static const double _kTouchSize = 48;
  static const double _kIconSize = 20;
  static const double _kEmojiSize = 22;
  static const double _kRadius = 8;
  static const double _kGap = 8;

  final GlobalKey<FluxerEmojiPickerPopoutState> _popout =
      GlobalKey<FluxerEmojiPickerPopoutState>();

  void _select(FluxerSelectedEmoji emoji) => widget.onChanged(
    emoji.isCustom
        ? (id: emoji.emojiId, name: emoji.name)
        : (id: null, name: emoji.surrogates),
  );

  void _open({required bool desktop}) {
    if (desktop) {
      _popout.currentState?.toggle();
      return;
    }
    FocusScope.of(context).unfocus();
    unawaited(
      FluxerEmojiPickerSheet.show(
        context,
        visibleTabs: _kTabs,
        roleIconGuildId: widget.guildId,
        onEmojiSelected: _select,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool desktop = usesDesktopPointerUi(context);
    final Widget button = _buildButton(l10n, desktop: desktop);
    return Wrap(
      spacing: _kGap,
      runSpacing: _kGap,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        if (desktop)
          FluxerEmojiPickerPopout(
            key: _popout,
            visibleTabs: _kTabs,
            placement: FluxerEmojiPickerPlacement.rightStart,
            onEmojiSelected: _select,
            child: button,
          )
        else
          button,
        if (widget.emoji != null)
          FluxerButton.secondary(
            label: l10n.soundboardRemoveEmoji,
            size: FluxerButtonSize.small,
            fitContent: true,
            onPressed: () => widget.onChanged(null),
          ),
      ],
    );
  }

  Widget _buildButton(FluxerLocalizations l10n, {required bool desktop}) {
    final double size = desktop ? _kDesktopSize : _kTouchSize;
    final SoundEmoji? emoji = widget.emoji;
    return FluxerTappable(
      onTap: () => _open(desktop: desktop),
      semanticLabel: l10n.soundboardPickEmoji,
      semanticValue: emoji?.name,
      excludeChildSemantics: true,
      focusRingRadius: BorderRadius.circular(_kRadius),
      builder: (BuildContext context, Set<WidgetState> states) {
        final FluxerColorTheme colors = context.colors;
        return Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.backgroundTertiary,
            borderRadius: BorderRadius.circular(_kRadius),
            border: Border.all(color: colors.backgroundModifierAccent),
          ),
          child: emoji == null
              ? PhosphorIcon(
                  PhosphorIconsRegular.smiley,
                  size: _kIconSize,
                  color: colors.textPrimaryMuted,
                )
              : SoundGlyph(
                  emojiId: emoji.id,
                  emojiName: emoji.name,
                  size: _kEmojiSize,
                ),
        );
      },
    );
  }
}
