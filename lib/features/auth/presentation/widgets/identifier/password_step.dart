import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/error_notice.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/field_focus.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/form_gap.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/heading.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/quiet_actions.dart';
import 'package:fluxer_app/features/auth/providers/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_text_button.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/bidi_isolate.dart';

class IdentifierPasswordStep extends ConsumerStatefulWidget {
  const IdentifierPasswordStep({required this.email, super.key});

  final String email;

  @override
  ConsumerState<IdentifierPasswordStep> createState() =>
      _IdentifierPasswordStepState();
}

class _IdentifierPasswordStepState extends ConsumerState<IdentifierPasswordStep>
    with IdentifierFieldFocus {
  late final TextEditingController _emailController = TextEditingController(
    text: widget.email,
  );

  @override
  void initState() {
    super.initState();
    fieldController
      ..text = ref.read(loginViewModelProvider).password
      ..addListener(_syncPassword);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _syncPassword() {
    if (fieldController.text != ref.read(loginViewModelProvider).password) {
      ref
          .read(loginViewModelProvider.notifier)
          .updatePassword(fieldController.text);
    }
  }

  void _submit() {
    if (!ref.read(loginViewModelProvider).canLogin) {
      return;
    }
    unawaited(ref.read(loginViewModelProvider.notifier).login());
    TextInput.finishAutofillContext();
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations strings = FluxerLocalizations.of(context);
    final LoginViewState vm = ref.watch(loginViewModelProvider);
    final LoginViewModel notifier = ref.read(loginViewModelProvider.notifier);
    final bool emailsEnabled = ref.watch(
      authInstanceRuntimeConfigProvider.select(
        (config) => config.emailsEnabled,
      ),
    );

    listenForFieldError();

    return AutofillGroup(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          IdentifierHeading(
            title: strings.signInPasswordHeading,
            description: isolateBidi(widget.email),
          ),
          Offstage(
            child: ExcludeFocus(
              child: TextField(
                controller: _emailController,
                readOnly: true,
                autofillHints: const [
                  AutofillHints.username,
                  AutofillHints.email,
                ],
              ),
            ),
          ),
          FluxerInput(
            controller: fieldController,
            label: strings.password,
            focusNode: fieldFocus,
            autofocus: true,
            autofillHints: const [AutofillHints.password],
            obscureText: !vm.isPasswordVisible,
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            errorText: readFieldError(vm),
            suffixIcon: PhosphorIcon(
              vm.isPasswordVisible
                  ? PhosphorIconsFill.eyeSlash
                  : PhosphorIconsFill.eye,
              color: context.colors.textPrimaryMuted,
              size: 20,
            ),
            suffixSemanticLabel: vm.isPasswordVisible
                ? strings.authHidePassword
                : strings.authShowPassword,
            onSuffixTap: notifier.togglePassword,
          ),
          const IdentifierFormGap(),
          SignInErrorNotice(
            outagesOnly: true,
            padding: EdgeInsets.only(bottom: context.layout.s4),
          ),
          FluxerButton.primary(
            onPressed: vm.canLogin ? _submit : null,
            label: strings.logIn,
            isLoading: vm.isLoggingIn,
          ),
          IdentifierQuietActions(
            children: [
              if (emailsEnabled)
                FluxerTextButton(
                  label: strings.forgotPassword,
                  onPressed: vm.signInInFlight
                      ? null
                      : notifier.showForgotPasswordScreen,
                ),
              FluxerTextButton(
                label: strings.signInUseDifferentEmail,
                onPressed: vm.signInInFlight
                    ? null
                    : notifier.backToIdentifierEmail,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
