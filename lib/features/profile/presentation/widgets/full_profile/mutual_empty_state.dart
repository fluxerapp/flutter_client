import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class UserProfileMutualEmptyState extends StatelessWidget {
  const UserProfileMutualEmptyState({required this.message, super.key});

  final String message;

  static const double _kIconSize = 48;
  static const double _kPadding = 32;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.all(_kPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Opacity(
            opacity: 0.5,
            child: PhosphorIcon(
              PhosphorIconsFill.usersThree,
              size: _kIconSize,
              color: colors.textTertiary,
            ),
          ),
          SizedBox(height: context.layout.s2),
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.textStyles.bodySmall.copyWith(
              fontSize: 14,
              color: colors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
