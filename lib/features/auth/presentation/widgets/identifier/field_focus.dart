import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/auth/domain/login_error.dart';
import 'package:fluxer_app/features/auth/providers/login_error_l10n.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/keyboard_focus_restore.dart';

mixin IdentifierFieldFocus<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  final TextEditingController fieldController = TextEditingController();
  final FocusNode fieldFocus = FocusNode();
  late final KeyboardFocusRestoreHandle _keyboardRestore =
      KeyboardFocusRestoreHandle(
        focusNode: fieldFocus,
        shouldTrackOnBackground: () => mounted && fieldFocus.hasFocus,
        canRestoreFocus: () => mounted && fieldFocus.canRequestFocus,
      );
  late final AppLifecycleListener _lifecycle;

  String? readFieldError(LoginViewState state) =>
      state.fieldErrors.values.firstOrNull ??
      (state.errorType == LoginError.serviceUnavailable
          ? null
          : resolveLoginError(state, FluxerLocalizations.of(context)));

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onStateChange: _keyboardRestore.handleLifecycleState,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _keyboardRestore.dispose();
    fieldController.dispose();
    fieldFocus.dispose();
    super.dispose();
  }

  void listenForFieldError() {
    ref.listen(loginViewModelProvider.select(readFieldError), (
      _,
      String? error,
    ) {
      if (error == null) {
        return;
      }
      fieldFocus.requestFocus();
      fieldController.selection = TextSelection(
        baseOffset: 0,
        extentOffset: fieldController.text.length,
      );
      announceForScreenReader(context, error);
    });
  }
}
