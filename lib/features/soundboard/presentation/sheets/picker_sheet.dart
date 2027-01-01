import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/call_scope.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/picker/picker.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/hold_hint.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/touch_picker.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/open_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

const Color _kCallScrim = Color(0x40000000);

Future<void> showSoundboardSheet(BuildContext context) {
  final String title = FluxerLocalizations.of(context).soundboardTitle;
  if (usesDesktopPointerUi(context)) {
    return FluxerBottomSheet.show<void>(
      context,
      title: title,
      desktop: const FluxerDesktopPresentation(
        modalSize: FluxerModalSize.small,
      ),
      builder: (BuildContext context, VoidCallback close) =>
          SoundboardCallScope(
            close: close,
            child: const SoundboardPicker(embedded: true),
          ),
    );
  }
  return FluxerBottomSheet.showScrollable<void>(
    context,
    title: title,
    subtitle: const SoundHoldHint(),
    barrierColor: _kCallScrim,
    initialChildSize: FluxerBottomSheet.scrollableSheetHalfSize,
    builder:
        (
          BuildContext context,
          ScrollController scrollController,
          VoidCallback close,
        ) => SoundboardCallScope(
          close: close,
          child: SoundboardTouchPicker(scrollController: scrollController),
        ),
  );
}

bool toggleSoundboard(BuildContext context, WidgetRef ref) {
  final VoidCallback? close = ref.read(openSoundboardProvider);
  if (close != null) {
    close();
    return true;
  }
  if (ref.read(soundboardCallProvider) == null) {
    return false;
  }
  unawaited(showSoundboardSheet(context));
  return true;
}
