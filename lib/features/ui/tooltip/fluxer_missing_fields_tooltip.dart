import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/conjunction_list.dart';

class FluxerMissingFieldsTooltip extends StatelessWidget {
  const FluxerMissingFieldsTooltip({
    required this.fields,
    required this.child,
    super.key,
  });

  final List<String> fields;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations strings = FluxerLocalizations.of(context);
    final bool missing = fields.isNotEmpty;
    final String message = missing
        ? strings.missingFieldsTooltip(formatConjunctionList(strings, fields))
        : '';
    return FluxerTooltip(
      message: message,
      enabled: missing,
      showOnTouchTap: true,
      excludeFromSemantics: true,
      child: MergeSemantics(
        child: Semantics(
          hint: missing ? message : null,
          child: IgnorePointer(ignoring: missing, child: child),
        ),
      ),
    );
  }
}
