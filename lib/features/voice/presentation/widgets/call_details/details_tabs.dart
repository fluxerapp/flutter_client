import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

enum CallDetailsTab { connection, privacy }

class CallDetailsTabs extends StatelessWidget {
  const CallDetailsTabs({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  static const double _kHeight = 48;
  static const double _kGap = 16;
  static const double _kUnderline = 2;

  final CallDetailsTab selected;
  final ValueChanged<CallDetailsTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final Color active = Theme.of(context).brightness == Brightness.light
        ? colors.brandPrimary
        : colors.brandPrimaryLight;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.voiceDetailsTabs,
      child: Row(
        spacing: _kGap,
        children: <Widget>[
          for (final CallDetailsTab tab in CallDetailsTab.values)
            FluxerTappable(
              selected: tab == selected,
              inMutuallyExclusiveGroup: true,
              semanticLabel: _label(l10n, tab),
              excludeChildSemantics: true,
              onTap: () => onSelected(tab),
              builder: (BuildContext context, Set<WidgetState> states) =>
                  Container(
                    height: _kHeight,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border(
                        top: const BorderSide(
                          color: Colors.transparent,
                          width: _kUnderline,
                        ),
                        bottom: BorderSide(
                          color: tab == selected ? active : Colors.transparent,
                          width: _kUnderline,
                        ),
                      ),
                    ),
                    child: Text(
                      _label(l10n, tab),
                      style: context.textStyles.label.copyWith(
                        fontSize: 14,
                        height: 20 / 14,
                        fontWeight: FontWeight.w600,
                        color: tab == selected
                            ? active
                            : states.contains(WidgetState.hovered)
                            ? colors.textPrimary
                            : colors.textPrimaryMuted,
                      ),
                    ),
                  ),
            ),
        ],
      ),
    );
  }

  String _label(FluxerLocalizations l10n, CallDetailsTab tab) => switch (tab) {
    CallDetailsTab.connection => l10n.voiceDetailsConnection,
    CallDetailsTab.privacy => l10n.voiceDetailsPrivacy,
  };
}
