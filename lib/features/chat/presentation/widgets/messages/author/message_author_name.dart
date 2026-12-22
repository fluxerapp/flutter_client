import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/author/message_author_line.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class MessageAuthorName extends StatefulWidget {
  const MessageAuthorName({
    required this.name,
    this.color,
    this.underlineOnHover = true,
    super.key,
  });

  final String name;
  final Color? color;
  final bool underlineOnHover;

  @override
  State<MessageAuthorName> createState() => _MessageAuthorNameState();
}

class _MessageAuthorNameState extends State<MessageAuthorName> {
  bool _hovered = false;

  void _setHovered(bool value) {
    if (_hovered != value) {
      setState(() => _hovered = value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color color = widget.color ?? context.colors.textPrimary;
    final bool underline =
        widget.underlineOnHover && _hovered && usesDesktopPointerUi(context);
    return MouseRegion(
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: Text(
        widget.name,
        style: context.textStyles.username.copyWith(
          color: color,
          fontSize: kMessageAuthorFontSize,
          fontWeight: FontWeight.w500,
          height: kMessageAuthorLineHeight / kMessageAuthorFontSize,
          decoration: underline ? TextDecoration.underline : null,
          decorationColor: color,
        ),
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        textWidthBasis: TextWidthBasis.longestLine,
      ),
    );
  }
}
