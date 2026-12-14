import 'package:fluxer_app/features/search/domain/token.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/token_chip.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchFocusableToken extends StatelessWidget {
  const ChannelSearchFocusableToken({
    required this.token,
    required this.guildId,
    required this.focusNode,
    required this.onKeyEvent,
    required this.onRemove,
    super.key,
  });

  final SearchToken token;
  final String? guildId;
  final FocusNode focusNode;
  final KeyEventResult Function(KeyEvent event) onKeyEvent;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: focusNode,
      onKeyEvent: (FocusNode _, KeyEvent event) => onKeyEvent(event),
      child: ListenableBuilder(
        listenable: focusNode,
        builder: (BuildContext context, Widget? child) => FluxerFocusRing(
          focused: focusNode.hasFocus,
          borderRadius: BorderRadius.circular(6),
          child: child!,
        ),
        child: ChannelSearchTokenChip(
          key: ValueKey<String>('search-token-${token.signature}'),
          token: token,
          guildId: guildId,
          onRemove: onRemove,
        ),
      ),
    );
  }
}
