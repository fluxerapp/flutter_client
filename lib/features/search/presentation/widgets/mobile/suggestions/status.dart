import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchSuggestionStatus extends StatelessWidget {
  const ChannelSearchSuggestionStatus({this.message, super.key});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final String? text = message;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.layout.s4),
      child: Center(
        child: text == null
            ? const FluxerLoadingSpinner(size: FluxerLoadingSpinnerSize.small)
            : Text(
                text,
                style: context.textStyles.bodySmall.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
      ),
    );
  }
}
