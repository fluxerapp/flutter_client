import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

class GiftLinkBox extends StatefulWidget {
  const GiftLinkBox({required this.url, super.key});

  final String url;

  @override
  State<GiftLinkBox> createState() => _GiftLinkBoxState();
}

class _GiftLinkBoxState extends State<GiftLinkBox> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.url,
  );

  @override
  void didUpdateWidget(GiftLinkBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url) {
      _controller.text = widget.url;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerInput(
      readOnly: true,
      controller: _controller,
      trailing: Padding(
        padding: EdgeInsets.all(context.layout.s1),
        child: FluxerButton.secondary(
          size: FluxerButtonSize.compact,
          fitContent: true,
          label: l10n.giftSendCopy,
          onPressed: () => copyToClipboard(context: context, value: widget.url),
        ),
      ),
    );
  }
}
