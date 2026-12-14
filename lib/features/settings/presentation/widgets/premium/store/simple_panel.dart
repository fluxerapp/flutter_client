import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/panel_frame.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreSimplePanel extends StatelessWidget {
  const PremiumStoreSimplePanel({
    required this.lead,
    this.actions = const [],
    this.busy = false,
    this.foot = const [],
    super.key,
  });

  final String lead;
  final List<Widget> actions;
  final bool busy;
  final List<Widget> foot;

  @override
  Widget build(BuildContext context) {
    final double page = PremiumStorePageScope.sizeOf(context).width;
    final bool compact = page <= 352;
    final Widget leadText = Text(
      lead,
      textAlign: TextAlign.center,
      style: context.textStyles.display.copyWith(
        fontSize: page <= 256 ? 15 : 17,
        color: context.colors.textPrimary,
      ),
    );
    return PremiumStorePanelFrame(
      child: Padding(
        padding: EdgeInsets.all(compact ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (busy)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FluxerLoadingSpinner(
                    size: FluxerLoadingSpinnerSize.small,
                    color: PremiumStorePageScope.iconColorOf(context),
                  ),
                  const SizedBox(width: 12),
                  Flexible(child: leadText),
                ],
              )
            else
              leadText,
            if (actions.isNotEmpty) ...[
              const SizedBox(height: 20),
              if (page >= 576 && actions.length > 1)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int i = 0; i < actions.length; i++) ...[
                      if (i > 0) const SizedBox(width: 12),
                      Expanded(child: actions[i]),
                    ],
                  ],
                )
              else
                for (int i = 0; i < actions.length; i++) ...[
                  if (i > 0) const SizedBox(height: 12),
                  actions[i],
                ],
            ],
            ...foot,
          ],
        ),
      ),
    );
  }
}
