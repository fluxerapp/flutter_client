import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/gifts/presentation/widgets/sheet_footer.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/material_ui.dart';

class GiftSheetFrame extends StatelessWidget {
  const GiftSheetFrame({
    required this.title,
    required this.body,
    this.actions = const <Widget>[],
    super.key,
  });

  final String title;
  final Widget body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        FluxerBottomSheetHeader(title: title),
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(context.layout.s4),
            child: body,
          ),
        ),
        if (actions.isNotEmpty) GiftSheetFooter(actions: actions),
      ],
    );
  }
}
