import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';

class QuickSwitcherFriendsEmptyState extends StatelessWidget {
  const QuickSwitcherFriendsEmptyState({
    required this.title,
    required this.hint,
    super.key,
  });

  final String title;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(context.layout.s8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textStyles.label.copyWith(
                color: context.colors.textTertiary,
                height: 20 / 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              hint,
              textAlign: TextAlign.center,
              style: context.textStyles.timestamp.copyWith(height: 16 / 12),
            ),
          ],
        ),
      ),
    );
  }
}
