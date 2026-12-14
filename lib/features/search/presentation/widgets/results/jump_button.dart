import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchJumpButton extends StatelessWidget {
  const ChannelSearchJumpButton({required this.onTap, super.key});

  static const double _kRadius = 4;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Semantics(
      button: true,
      label: l10n.channelDetailsJumpToMessage,
      excludeSemantics: true,
      child: Material(
        color: context.colors.backgroundPrimary,
        borderRadius: BorderRadius.circular(_kRadius),
        child: InkWell(
          onTap: onTap,
          canRequestFocus: false,
          borderRadius: BorderRadius.circular(_kRadius),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Text(
              l10n.notificationsJump,
              style: context.textStyles.timestamp.copyWith(
                fontWeight: FontWeight.w600,
                color: context.colors.textPrimaryMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
