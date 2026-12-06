import 'dart:async';
import 'dart:ui' show FlutterView;

import 'package:flutter/semantics.dart';
import 'package:fluxer_app/material_ui.dart';

void announceForScreenReader(BuildContext context, String message) {
  if (message.isEmpty ||
      !context.mounted ||
      !SemanticsBinding.instance.semanticsEnabled) {
    return;
  }
  final FlutterView? view = View.maybeOf(context);
  final TextDirection? direction = Directionality.maybeOf(context);
  if (view == null || direction == null) {
    return;
  }
  unawaited(SemanticsService.sendAnnouncement(view, message, direction));
}
