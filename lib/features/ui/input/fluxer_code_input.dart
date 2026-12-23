import 'package:flutter/services.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/preview/fluxer_widget_preview.dart';
import 'package:fluxer_app/material_ui.dart';

class FluxerCodeInput extends StatefulWidget {
  const FluxerCodeInput({
    required this.controller,
    this.length = kDefaultLength,
    this.focusNode,
    this.label,
    this.hint,
    this.errorText,
    this.autofocus = false,
    this.onCompleted,
    this.onSubmitted,
    super.key,
  });

  static const int kDefaultLength = 6;

  final TextEditingController controller;
  final int length;
  final FocusNode? focusNode;
  final String? label;
  final String? hint;
  final String? errorText;
  final bool autofocus;
  final ValueChanged<String>? onCompleted;
  final ValueChanged<String>? onSubmitted;

  @override
  State<FluxerCodeInput> createState() => _FluxerCodeInputState();
}

class _FluxerCodeInputState extends State<FluxerCodeInput> {
  static final RegExp _kNonDigits = RegExp('[^0-9]');

  late String _code;

  @override
  void initState() {
    super.initState();
    _code = widget.controller.text;
    widget.controller.addListener(_handleChange);
  }

  @override
  void didUpdateWidget(FluxerCodeInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_handleChange);
      _code = widget.controller.text;
      widget.controller.addListener(_handleChange);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleChange);
    super.dispose();
  }

  void _handleChange() {
    final String text = widget.controller.text;
    final String digits = text.replaceAll(_kNonDigits, '');
    final String code = digits.length > widget.length
        ? digits.substring(0, widget.length)
        : digits;
    if (code != text) {
      widget.controller.value = TextEditingValue(
        text: code,
        selection: TextSelection.collapsed(offset: code.length),
      );
      return;
    }
    if (code == _code) {
      return;
    }
    _code = code;
    if (code.length == widget.length) {
      widget.onCompleted?.call(code);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FluxerInput(
      controller: widget.controller,
      focusNode: widget.focusNode,
      label: widget.label,
      hint: widget.hint,
      errorText: widget.errorText,
      autofocus: widget.autofocus,
      autocorrect: false,
      enableSuggestions: false,
      autofillHints: const [AutofillHints.oneTimeCode],
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(widget.length),
      ],
      onSubmitted: widget.onSubmitted,
    );
  }
}

@FluxerWidgetPreview(name: 'Default', group: 'FluxerCodeInput')
Widget fluxerCodeInputPreview() => const _FluxerCodeInputPreview();

class _FluxerCodeInputPreview extends StatefulWidget {
  const _FluxerCodeInputPreview();

  @override
  State<_FluxerCodeInputPreview> createState() =>
      _FluxerCodeInputPreviewState();
}

class _FluxerCodeInputPreviewState extends State<_FluxerCodeInputPreview> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FluxerCodeInput(
    controller: _controller,
    label: 'Verification code',
    hint: '6-digit code',
  );
}
