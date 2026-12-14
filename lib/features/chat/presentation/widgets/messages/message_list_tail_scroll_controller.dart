import 'package:fluxer_app/features/chat/presentation/'
    'widgets/messages/message_list_scroll_position.dart';
import 'package:fluxer_app/material_ui.dart';

class MessageListTailScrollController extends ScrollController {
  MessageListTailScrollController({required this.holdTrailingEdge});

  final bool Function() holdTrailingEdge;
  double armedInitialOffset = 0;

  ScrollPosition? get listPosition {
    if (!hasClients) {
      return null;
    }
    final List<ScrollPosition> attached = positions.toList(growable: false);
    if (attached.isEmpty) {
      return null;
    }
    if (attached.length == 1) {
      return attached.first;
    }
    return attached.last;
  }

  @override
  ScrollPosition createScrollPosition(
    ScrollPhysics physics,
    ScrollContext context,
    ScrollPosition? oldPosition,
  ) {
    final double initialPixels = armedInitialOffset;
    armedInitialOffset = 0;
    return MessageListScrollPosition(
      physics: physics,
      context: context,
      initialPixels: initialPixels,
      keepScrollOffset: keepScrollOffset,
      oldPosition: oldPosition,
      debugLabel: debugLabel,
      holdTrailingEdge: holdTrailingEdge,
    );
  }
}
