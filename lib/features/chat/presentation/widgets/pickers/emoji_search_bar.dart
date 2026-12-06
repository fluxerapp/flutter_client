import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/picker_search_input.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_layer.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/emoji/emoji_utils.dart'
    show kSkinToneSurrogates, skinToneSemanticLabel;
import 'package:fluxer_app/shared/widgets/unicode_emoji_widget.dart';

export 'package:fluxer_app/shared/utils/emoji/emoji_utils.dart'
    show kSkinToneSurrogates;

const _kClapEmoji = '\u{1F44F}';

class EmojiSearchBar extends StatelessWidget {
  const EmojiSearchBar({
    required this.controller,
    required this.skinTone,
    required this.onSkinToneChanged,
    this.hoveredEmojiName,
    this.horizontalPadding = 12.0,
    this.topPadding = 8,
    this.focusNode,
    this.onActivated,
    this.autofocus = false,
    this.showSkinTone = true,
    super.key,
  });

  final TextEditingController controller;
  final bool autofocus;
  final bool showSkinTone;
  final String? hoveredEmojiName;
  final String skinTone;
  final ValueChanged<String> onSkinToneChanged;
  final VoidCallback? onActivated;
  final FocusNode? focusNode;

  final double horizontalPadding;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    final hintText = hoveredEmojiName != null
        ? ':$hoveredEmojiName:'
        : FluxerLocalizations.of(context).emojiSearchPlaceholder;

    return Padding(
      padding: EdgeInsetsDirectional.only(
        end: showSkinTone ? horizontalPadding : 0,
      ),
      child: Row(
        children: [
          Expanded(
            child: PickerSearchInput(
              controller: controller,
              hintText: hintText,
              horizontalPadding: horizontalPadding,
              rightPadding: showSkinTone ? 0 : horizontalPadding,
              topPadding: topPadding,
              bottomPadding: 4,
              focusNode: focusNode,
              onActivated: onActivated,
              autofocus: autofocus,
            ),
          ),
          if (showSkinTone) ...[
            const SizedBox(width: 8),
            _SkinToneButton(
              skinTone: skinTone,
              onSkinToneChanged: onSkinToneChanged,
            ),
          ],
        ],
      ),
    );
  }
}

class _SkinToneButton extends StatefulWidget {
  const _SkinToneButton({
    required this.skinTone,
    required this.onSkinToneChanged,
  });

  final String skinTone;
  final ValueChanged<String> onSkinToneChanged;

  @override
  State<_SkinToneButton> createState() => _SkinToneButtonState();
}

class _SkinToneButtonState extends State<_SkinToneButton> {
  final _overlayController = OverlayPortalController();
  final _layerLink = LayerLink();

  void _toggle() {
    if (_overlayController.isShowing) {
      _hide();
    } else {
      setState(_overlayController.show);
    }
  }

  void _hide() {
    if (!mounted || !_overlayController.isShowing) {
      return;
    }
    setState(_overlayController.hide);
  }

  void _select(String tone) {
    widget.onSkinToneChanged(tone);
    _hide();
  }

  String get _previewEmoji => _kClapEmoji + widget.skinTone;

  Widget _buildOverlay(BuildContext context) {
    final colors = context.colors;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final tones = [
      widget.skinTone,
      ...['', ...kSkinToneSurrogates].where((t) => t != widget.skinTone),
    ];

    return FluxerLayer(
      onClose: _hide,
      semanticLabel: l10n.pickerA11ySkinTone,
      child: Stack(
        children: [
          Positioned.fill(
            child: FluxerGestureDetector(
              onTap: _hide,
              excludeFromSemantics: true,
              behavior: HitTestBehavior.opaque,
              child: const ColoredBox(color: Colors.transparent),
            ),
          ),
          CompositedTransformFollower(
            link: _layerLink,
            targetAnchor: Alignment.bottomCenter,
            followerAnchor: Alignment.topCenter,
            offset: const Offset(0, 4),
            child: Material(
              color: colors.backgroundSecondary,
              borderRadius: BorderRadius.circular(4),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: tones.map((tone) {
                    final emoji = _kClapEmoji + tone;
                    return Semantics(
                      button: true,
                      selected: tone == widget.skinTone,
                      inMutuallyExclusiveGroup: true,
                      label: skinToneSemanticLabel(l10n, tone),
                      onTap: () => _select(tone),
                      excludeSemantics: true,
                      child: FluxerGestureDetector(
                        onTap: () => _select(tone),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: UnicodeEmojiWidget(emoji: emoji, size: 24),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return CompositedTransformTarget(
      link: _layerLink,
      child: OverlayPortal(
        controller: _overlayController,
        overlayChildBuilder: _buildOverlay,
        child: Semantics(
          button: true,
          label: l10n.pickerA11ySkinTone,
          value: skinToneSemanticLabel(l10n, widget.skinTone),
          expanded: _overlayController.isShowing,
          onTap: _toggle,
          excludeSemantics: true,
          child: FluxerGestureDetector(
            onTap: _toggle,
            child: SizedBox(
              width: 28,
              height: 28,
              child: Center(
                child: UnicodeEmojiWidget(emoji: _previewEmoji, size: 26),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
