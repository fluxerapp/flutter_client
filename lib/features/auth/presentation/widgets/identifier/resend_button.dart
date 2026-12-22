import 'dart:async';
import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:fluxer_app/features/ui/button/fluxer_text_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class IdentifierResendButton extends StatefulWidget {
  const IdentifierResendButton({
    required this.availableAt,
    required this.onPressed,
    super.key,
  });

  final DateTime availableAt;
  final VoidCallback? onPressed;

  @override
  State<IdentifierResendButton> createState() => _IdentifierResendButtonState();
}

class _IdentifierResendButtonState extends State<IdentifierResendButton> {
  Timer? _ticker;
  int _seconds = 0;

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didUpdateWidget(IdentifierResendButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.availableAt != widget.availableAt) {
      _start();
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  int _remaining() {
    final int milliseconds = widget.availableAt
        .difference(clock.now())
        .inMilliseconds;
    return math.max(0, (milliseconds / Duration.millisecondsPerSecond).ceil());
  }

  void _start() {
    _ticker?.cancel();
    _ticker = null;
    _seconds = _remaining();
    if (_seconds > 0) {
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    }
  }

  void _tick() {
    final int seconds = _remaining();
    if (seconds == 0) {
      _ticker?.cancel();
      _ticker = null;
    }
    if (seconds != _seconds) {
      setState(() => _seconds = seconds);
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations strings = FluxerLocalizations.of(context);
    return FluxerTextButton(
      label: _seconds > 0
          ? strings.signInCodeResendIn(_seconds)
          : strings.sudoEmailCodeResend,
      onPressed: _seconds > 0 ? null : widget.onPressed,
    );
  }
}
