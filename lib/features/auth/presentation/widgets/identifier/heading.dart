import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/material_ui.dart';

class IdentifierHeading extends StatefulWidget {
  const IdentifierHeading({
    required this.title,
    this.description,
    this.announce = true,
    super.key,
  });

  final String title;
  final String? description;
  final bool announce;

  @override
  State<IdentifierHeading> createState() => _IdentifierHeadingState();
}

class _IdentifierHeadingState extends State<IdentifierHeading> {
  static const double _kLetterSpacing = 0.5;

  @override
  void initState() {
    super.initState();
    if (widget.announce) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _announce());
    }
  }

  void _announce() {
    if (!mounted) {
      return;
    }
    final String? description = widget.description;
    announceForScreenReader(
      context,
      description == null ? widget.title : '${widget.title}\n$description',
    );
  }

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    final String? description = widget.description;
    return Padding(
      padding: EdgeInsets.only(bottom: layout.s5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              widget.title,
              textAlign: TextAlign.center,
              style: context.textStyles.heading.copyWith(
                letterSpacing: _kLetterSpacing,
              ),
            ),
          ),
          if (description != null) ...[
            SizedBox(height: layout.s2),
            Text(
              description,
              textAlign: TextAlign.center,
              style: context.textStyles.bodySmall.copyWith(
                color: context.colors.textSecondary,
                height: 20 / 14,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
