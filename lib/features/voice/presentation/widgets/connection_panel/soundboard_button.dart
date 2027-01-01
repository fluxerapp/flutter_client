import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/soundboard/utils/open_soundboard.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/action_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ConnectionSoundboardButton extends ConsumerWidget {
  const ConnectionSoundboardButton({required this.isOpen, super.key});

  final bool isOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ConnectionPanelActionButton(
        icon: const PhosphorIcon(PhosphorIconsFill.confetti),
        label: FluxerLocalizations.of(context).soundboardTitle,
        isOpen: isOpen,
        onPressed: (BuildContext anchor) =>
            unawaited(openSoundboard(anchor, ref)),
      );
}
