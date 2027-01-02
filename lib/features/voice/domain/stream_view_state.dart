import 'package:fluxer_app/features/voice/domain/ended_stream.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_panel.dart';

class StreamViewState {
  const StreamViewState({
    this.isOpen = false,
    this.panel = StreamViewPanel.none,
    this.callBarOpen = false,
    this.ended,
  });

  final bool isOpen;
  final StreamViewPanel panel;
  final bool callBarOpen;
  final EndedStream? ended;

  StreamViewState copyWith({
    bool? isOpen,
    StreamViewPanel? panel,
    bool? callBarOpen,
    EndedStream? ended,
    bool clearEnded = false,
  }) {
    return StreamViewState(
      isOpen: isOpen ?? this.isOpen,
      panel: panel ?? this.panel,
      callBarOpen: callBarOpen ?? this.callBarOpen,
      ended: clearEnded ? null : (ended ?? this.ended),
    );
  }
}
