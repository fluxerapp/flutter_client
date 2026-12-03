import 'package:flutter/services.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class GiftQuantityStepper extends StatefulWidget {
  const GiftQuantityStepper({
    required this.value,
    required this.max,
    required this.onChanged,
    this.enabled = true,
    this.expand = false,
    super.key,
  });

  final int value;
  final int max;
  final ValueChanged<int> onChanged;
  final bool enabled;
  final bool expand;

  @override
  State<GiftQuantityStepper> createState() => _GiftQuantityStepperState();
}

class _GiftQuantityStepperState extends State<GiftQuantityStepper> {
  static const double _kMinHeight = 44;
  static const double _kFieldWidth = 40;
  static const double _kFieldHeight = 32;
  static const double _kInset = 5;
  static const double _kGap = 2;

  late final TextEditingController _controller = TextEditingController(
    text: '${widget.value}',
  );
  late final FocusNode _focusNode = FocusNode(onKeyEvent: _onKey);

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void didUpdateWidget(GiftQuantityStepper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_focusNode.hasFocus && _controller.text != '${widget.value}') {
      _controller.text = '${widget.value}';
    }
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChanged)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (!_focusNode.hasFocus) {
      _controller.text = '${widget.value}';
    }
    setState(() {});
  }

  void _change(int next) {
    final int clamped = next.clamp(1, widget.max);
    _controller.text = '$clamped';
    if (clamped != widget.value) {
      widget.onChanged(clamped);
    }
  }

  void _onTyped(String text) {
    final int? parsed = int.tryParse(text);
    if (parsed == null) {
      return;
    }
    final int clamped = parsed.clamp(1, widget.max);
    if (clamped != parsed) {
      _controller.value = TextEditingValue(
        text: '$clamped',
        selection: TextSelection.collapsed(offset: '$clamped'.length),
      );
    }
    if (clamped != widget.value) {
      widget.onChanged(clamped);
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
      _change(widget.value + 1);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
      _change(widget.value - 1);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final FluxerButtonSize buttonSize = usesDesktopPointerUi(context)
        ? FluxerButtonSize.compact
        : FluxerButtonSize.small;
    final Widget field = SizedBox(
      width: _kFieldWidth,
      height: _kFieldHeight,
      child: Center(
        child: TextField(
          controller: _controller,
          focusNode: _focusNode,
          enabled: widget.enabled,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          inputFormatters: <TextInputFormatter>[
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter('${widget.max}'.length),
          ],
          onChanged: _onTyped,
          style: context.textStyles.bodyMedium.copyWith(
            fontSize: 16,
            height: 24 / 16,
            fontWeight: FontWeight.w700,
            color: colors.textPrimary,
            fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
          ),
          decoration: const InputDecoration(
            isCollapsed: true,
            filled: false,
            contentPadding: EdgeInsets.zero,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
          ),
        ),
      ),
    );
    return Semantics(
      container: true,
      label: l10n.giftQuantityLabel,
      child: AnimatedContainer(
        duration: context.motion.fast,
        constraints: const BoxConstraints(minHeight: _kMinHeight),
        padding: const EdgeInsets.symmetric(horizontal: _kInset),
        decoration: BoxDecoration(
          color: fluxerFormSurfaceBackground(context),
          borderRadius: layout.radiusLg,
          border: Border.all(
            color: _focusNode.hasFocus
                ? colors.backgroundModifierAccentFocus
                : colors.backgroundModifierAccent,
          ),
        ),
        child: Row(
          mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: widget.expand
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.start,
          spacing: _kGap,
          children: <Widget>[
            FluxerButton.ghost(
              size: buttonSize,
              isSquare: true,
              icon: PhosphorIconsBold.minus,
              semanticLabel: l10n.giftQuantityDecrease,
              onPressed: widget.enabled && widget.value > 1
                  ? () => _change(widget.value - 1)
                  : null,
            ),
            field,
            FluxerButton.ghost(
              size: buttonSize,
              isSquare: true,
              icon: PhosphorIconsBold.plus,
              semanticLabel: l10n.giftQuantityIncrease,
              onPressed: widget.enabled && widget.value < widget.max
                  ? () => _change(widget.value + 1)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
