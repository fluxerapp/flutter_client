import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/auth/domain/sent_email_code.dart';
import 'package:fluxer_app/features/auth/domain/sign_in_stage.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/error_notice.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/field_focus.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/form_gap.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/heading.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/hint_text.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/legal_notice.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/quiet_actions.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/resend_button.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_text_button.dart';
import 'package:fluxer_app/features/ui/input/fluxer_code_input.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/bidi_isolate.dart';

class IdentifierCodeStep extends ConsumerStatefulWidget {
  const IdentifierCodeStep({required this.stage, super.key});

  final CodeStage stage;

  @override
  ConsumerState<IdentifierCodeStep> createState() => _IdentifierCodeStepState();
}

class _IdentifierCodeStepState extends ConsumerState<IdentifierCodeStep>
    with IdentifierFieldFocus {
  SentEmailCode get _sent => widget.stage.code;

  @override
  void initState() {
    super.initState();
    fieldController.text = widget.stage.enteredCode;
  }

  @override
  void didUpdateWidget(IdentifierCodeStep oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.stage.code, widget.stage.code)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          fieldController.clear();
          fieldFocus.requestFocus();
          announceForScreenReader(
            context,
            FluxerLocalizations.of(context).signInCodeResent,
          );
        }
      });
    }
  }

  void _submit(String code) {
    if (code.length == FluxerCodeInput.kDefaultLength) {
      unawaited(
        ref.read(loginViewModelProvider.notifier).submitEmailCode(code),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations strings = FluxerLocalizations.of(context);
    final LoginViewState vm = ref.watch(loginViewModelProvider);
    final LoginViewModel notifier = ref.read(loginViewModelProvider.notifier);
    final bool idle = !vm.signInInFlight;
    final bool offersPasskey =
        ref.watch(authInstanceSupportsPasskeysProvider) && !_sent.signUp;

    listenForFieldError();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IdentifierHeading(
          title: _sent.signUp
              ? strings.signInCreateAccountHeading
              : strings.ipAuthCheckEmail,
          description: strings.signInCodeSentTo(isolateBidi(_sent.email)),
        ),
        FluxerCodeInput(
          controller: fieldController,
          focusNode: fieldFocus,
          label: strings.verificationCode,
          hint: strings.signInCodeHint,
          errorText: readFieldError(vm),
          autofocus: true,
          onCompleted: _sent.signUp ? null : _submit,
          onSubmitted: _submit,
        ),
        const IdentifierFormGap(),
        if (widget.stage.resent) ...[
          IdentifierHintText(strings.signInCodeResent),
          const IdentifierFormGap(),
        ],
        if (_sent.signUp) ...[
          const IdentifierLegalNotice(),
          const IdentifierFormGap(),
        ],
        SignInErrorNotice(
          outagesOnly: true,
          padding: EdgeInsets.only(bottom: context.layout.s4),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: fieldController,
          builder: (BuildContext context, TextEditingValue value, _) =>
              FluxerButton.primary(
                onPressed:
                    idle && value.text.length == FluxerCodeInput.kDefaultLength
                    ? () => _submit(value.text)
                    : null,
                label: _sent.signUp ? strings.registerSubmit : strings.logIn,
                isLoading: vm.isLoggingIn,
              ),
        ),
        IdentifierQuietActions(
          children: [
            IdentifierResendButton(
              availableAt: _sent.resendAvailableAt,
              onPressed: idle
                  ? () => unawaited(notifier.resendEmailCode())
                  : null,
            ),
            if (offersPasskey)
              FluxerTextButton(
                label: strings.logInWithPasskey,
                onPressed: idle
                    ? () => unawaited(notifier.loginWithPasskey())
                    : null,
              ),
            FluxerTextButton(
              label: strings.signInUseDifferentEmail,
              onPressed: idle ? notifier.backToIdentifierEmail : null,
            ),
          ],
        ),
      ],
    );
  }
}
