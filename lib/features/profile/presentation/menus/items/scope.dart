import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_key_modifiers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

typedef UserMenuAction = Future<void> Function(BuildContext hostContext);
typedef UserMenuModifierAction =
    Future<void> Function(
      BuildContext hostContext,
      FluxerKeyModifiers modifiers,
    );

class UserMenuScope {
  const UserMenuScope({
    required this.hostContext,
    required this.ref,
    required this.close,
    required this.l10n,
    required this.state,
  });

  final BuildContext hostContext;
  final WidgetRef ref;
  final VoidCallback close;
  final FluxerLocalizations l10n;
  final UserMenuState state;

  VoidCallback run(UserMenuAction action) => () {
    close();
    if (hostContext.mounted) {
      unawaited(action(hostContext));
    }
  };

  FluxerSelectCallback runWithModifiers(UserMenuModifierAction action) =>
      (FluxerKeyModifiers modifiers) {
        close();
        if (hostContext.mounted) {
          unawaited(action(hostContext, modifiers));
        }
      };
}
