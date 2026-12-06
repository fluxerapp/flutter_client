import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';

Finder findTooltipMessage(String message) => find.byWidgetPredicate(
  (Widget widget) =>
      (widget is Tooltip && widget.message == message) ||
      (widget is RawTooltip && widget.semanticsTooltip == message) ||
      (widget is FluxerTooltip && widget.message == message),
);
