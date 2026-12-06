import 'dart:async';

import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_controller.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceMessageRecorder extends StatefulWidget {
  const VoiceMessageRecorder({
    required this.channelId,
    required this.disabled,
    required this.controller,
    this.holdToRecord = true,
    this.buttonSize = FluxerButtonSize.compact,
    this.restingChild,
    super.key,
  });

  final String channelId;
  final bool disabled;
  final VoiceMessageRecordingController controller;
  final bool holdToRecord;
  final FluxerButtonSize buttonSize;
  final Widget? restingChild;

  @override
  State<VoiceMessageRecorder> createState() => _VoiceMessageRecorderState();
}

class _VoiceMessageRecorderState extends State<VoiceMessageRecorder> {
  @override
  void didUpdateWidget(covariant VoiceMessageRecorder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.disabled &&
        (widget.controller.isArming || widget.controller.isRecording) &&
        !widget.controller.isSending) {
      unawaited(widget.controller.discardIfDisabled());
    }
  }

  void _handlePointerDown(PointerDownEvent event) {
    if (widget.disabled ||
        widget.controller.isSending ||
        widget.controller.isActive) {
      return;
    }
    if (widget.holdToRecord) {
      unawaited(
        widget.controller.startHold(
          context: context,
          channelId: widget.channelId,
          event: event,
        ),
      );
      return;
    }
    unawaited(
      widget.controller.startLocked(
        context: context,
        channelId: widget.channelId,
      ),
    );
  }

  void _startLockedFromSemantics() {
    if (widget.disabled ||
        widget.controller.isSending ||
        widget.controller.isActive) {
      return;
    }
    unawaited(
      widget.controller.startLocked(
        context: context,
        channelId: widget.channelId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (BuildContext context, Widget? _) {
        final bool recording = widget.controller.isActive;
        final bool canStart =
            !widget.disabled && !recording && !widget.controller.isSending;
        return Semantics(
          container: true,
          label: l10n.composerA11yRecordVoiceMessage,
          value: recording ? l10n.a11yRecording : null,
          hint: canStart ? l10n.composerA11yRecordVoiceMessageHint : null,
          button: true,
          enabled: canStart,
          onTap: canStart ? _startLockedFromSemantics : null,
          child: Listener(
            behavior: HitTestBehavior.opaque,
            onPointerDown: widget.disabled ? null : _handlePointerDown,
            child: IgnorePointer(
              child: ExcludeSemantics(
                child: recording
                    ? FluxerButton.circle(
                        icon: PhosphorIconsFill.microphone,
                        semanticLabel: l10n.voiceMessageTitle,
                        size: widget.buttonSize,
                        iconSize: 20,
                        onPressed: widget.disabled ? null : () {},
                      )
                    : widget.restingChild ??
                          FluxerButton.circleAlt(
                            icon: PhosphorIconsFill.microphone,
                            semanticLabel: l10n.voiceMessageTitle,
                            size: widget.buttonSize,
                            onPressed: widget.disabled ? null : () {},
                          ),
              ),
            ),
          ),
        );
      },
    );
  }
}
