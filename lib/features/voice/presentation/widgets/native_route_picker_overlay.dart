import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice/fluxer_voice.dart' show VoiceRoutePickerHostApi;

class VoiceNativeRoutePickerOverlay extends ConsumerStatefulWidget {
  const VoiceNativeRoutePickerOverlay({
    required this.label,
    required this.value,
    required this.child,
    super.key,
  });

  final String label;
  final String value;
  final Widget child;

  @override
  ConsumerState<VoiceNativeRoutePickerOverlay> createState() =>
      _VoiceNativeRoutePickerOverlayState();
}

class _VoiceNativeRoutePickerOverlayState
    extends ConsumerState<VoiceNativeRoutePickerOverlay> {
  VoiceRoutePickerHostApi? _api;

  void _onCreated(int id) {
    _api = VoiceRoutePickerHostApi(messageChannelSuffix: '$id');
    _sendValue();
  }

  void _sendValue() {
    _api?.setValue(widget.value).ignore();
  }

  @override
  void didUpdateWidget(VoiceNativeRoutePickerOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _sendValue();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool inCall = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.isInVoice),
    );
    return Stack(
      children: <Widget>[
        ExcludeSemantics(child: widget.child),
        Positioned.fill(
          child: UiKitView(
            key: ValueKey<String>('$inCall-${widget.label}'),
            viewType: 'fluxer_app/voice_route_picker',
            creationParams: <String, Object>{
              'inCall': inCall,
              'label': widget.label,
              'value': widget.value,
            },
            creationParamsCodec: const StandardMessageCodec(),
            onPlatformViewCreated: _onCreated,
          ),
        ),
      ],
    );
  }
}
