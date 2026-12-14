import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchCountAnnouncer {
  HeaderSearchCountAnnouncer({required this.canAnnounce});

  static const Duration _kDelay = Duration(milliseconds: 150);

  final bool Function() canAnnounce;
  Timer? _timer;
  int? _announced;

  void schedule(BuildContext context, int count) {
    _timer?.cancel();
    if (count == 0 || !SemanticsBinding.instance.semanticsEnabled) {
      _announced = null;
      return;
    }
    if (count == _announced) {
      return;
    }
    _timer = Timer(_kDelay, () {
      if (!context.mounted || !canAnnounce()) {
        return;
      }
      _announced = count;
      announceForScreenReader(
        context,
        FluxerLocalizations.of(
          context,
        ).channelHeaderSearchSuggestionsAvailable(count),
      );
    });
  }

  void dispose() => _timer?.cancel();
}
