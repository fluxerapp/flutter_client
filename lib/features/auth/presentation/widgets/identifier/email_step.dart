import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/legal_links.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/data/browser_sign_in_service.dart';
import 'package:fluxer_app/features/auth/presentation/sheets/instance_selector_sheet.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/error_notice.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/field_focus.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/form_gap.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/heading.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/quiet_actions.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/instance_selector.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/sso_button.dart';
import 'package:fluxer_app/features/auth/providers/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_selector_provider.dart';
import 'package:fluxer_app/features/auth/providers/instance_snapshot_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/auth/providers/passkey_autofill_provider.dart';
import 'package:fluxer_app/features/auth/providers/pending_registration_url_code_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_text_button.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class IdentifierEmailStep extends ConsumerStatefulWidget {
  const IdentifierEmailStep({this.heading, super.key});

  final String? heading;

  @override
  ConsumerState<IdentifierEmailStep> createState() =>
      _IdentifierEmailStepState();
}

class _IdentifierEmailStepState extends ConsumerState<IdentifierEmailStep>
    with IdentifierFieldFocus {
  @override
  void initState() {
    super.initState();
    fieldController
      ..text = ref.read(loginViewModelProvider).email
      ..addListener(_syncEmail);
  }

  @override
  String? readFieldError(LoginViewState state) => state.fieldErrors['email'];

  void _syncEmail() {
    if (fieldController.text != ref.read(loginViewModelProvider).email) {
      ref
          .read(loginViewModelProvider.notifier)
          .updateEmail(fieldController.text);
    }
  }

  void _submit() {
    if (ref.read(instanceSelectorCanAuthenticateProvider)) {
      unawaited(ref.read(loginViewModelProvider.notifier).submitIdentifier());
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations strings = FluxerLocalizations.of(context);
    final LoginViewState vm = ref.watch(loginViewModelProvider);
    final LoginViewModel notifier = ref.read(loginViewModelProvider.notifier);
    final layout = context.layout;
    final bool canAuthenticate = ref.watch(
      instanceSelectorCanAuthenticateProvider,
    );
    final bool idle = !vm.signInInFlight && canAuthenticate;
    final bool offersBrowserSignIn = ref.watch(
      authInstanceOffersBrowserSignInProvider,
    );
    final bool isSsoEnabled = ref.watch(isAuthInstanceSsoEnabledProvider);
    final String? expiredAccountName = vm.expiredAccountName;
    final bool offersPasskey = ref.watch(authInstanceSupportsPasskeysProvider);
    final String? registrationUrlCode = ref.watch(
      pendingRegistrationUrlCodeProvider,
    );
    final bool offersInstantAccount = ref.watch(
      authInstanceRuntimeConfigProvider.select(
        (config) => config.offersInstantAccounts(
          registrationUrlCode: registrationUrlCode,
        ),
      ),
    );

    ref.watch(passkeyAutofillProvider);
    listenForFieldError();
    ref.listen(
      loginViewModelProvider.select((LoginViewState state) => state.email),
      (_, String email) {
        if (fieldController.text != email) {
          fieldController.value = TextEditingValue(
            text: email,
            selection: TextSelection.collapsed(offset: email.length),
          );
        }
      },
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IdentifierHeading(
          title: widget.heading ?? strings.signInOrCreateHeading,
          description: expiredAccountName == null
              ? null
              : strings.accountSessionExpiredNotice(expiredAccountName),
          announce: false,
        ),
        FluxerInput(
          controller: fieldController,
          label: strings.email,
          focusNode: fieldFocus,
          autofocus: !isFluxerNativeMobileOs,
          autocorrect: false,
          enableSuggestions: false,
          autofillHints: const [AutofillHints.username, AutofillHints.email],
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.go,
          onSubmitted: (_) => _submit(),
          errorText: vm.fieldErrors['email'],
        ),
        const IdentifierFormGap(),
        SignInErrorNotice(padding: EdgeInsets.only(bottom: layout.s4)),
        FluxerButton.primary(
          onPressed: idle && vm.email.trim().isNotEmpty ? _submit : null,
          label: strings.continueAction,
          isLoading: vm.isLoggingIn,
        ),
        if (offersInstantAccount || offersPasskey)
          IdentifierQuietActions(
            children: [
              if (offersInstantAccount)
                FluxerTextButton(
                  label: strings.signInWithoutEmail,
                  onPressed: idle ? notifier.continueWithoutEmail : null,
                ),
              if (offersPasskey)
                FluxerTextButton(
                  label: strings.logInWithPasskey,
                  onPressed: idle
                      ? () => unawaited(notifier.loginWithPasskey())
                      : null,
                ),
            ],
          ),
        if (offersBrowserSignIn) ...[
          SizedBox(height: layout.s4),
          FluxerButton.secondary(
            onPressed: idle
                ? () => unawaited(notifier.signInWithBrowser())
                : null,
            icon: PhosphorIconsFill.globe,
            label: strings.signInWithBrowser,
          ),
          SizedBox(height: layout.s2),
          Text(
            strings.signInWithBrowserPasskeyHint,
            style: context.textStyles.bodySmall.copyWith(
              color: context.colors.textTertiary,
            ),
          ),
        ],
        if (isSsoEnabled) ...[
          SizedBox(height: offersBrowserSignIn ? layout.s2 : layout.s4),
          SsoButton(enabled: !vm.isLoggingIn, showError: false),
        ],
        SizedBox(height: layout.s5),
        InstanceSelectorLoginEntry(
          enabled: !vm.signInInFlight,
          onOpenSheet: () => unawaited(showInstanceSelectorSheet(context)),
        ),
        InstanceLegalAgreementText(
          message: strings.loginLegalAgreement,
          textAlign: TextAlign.start,
          forSignIn: true,
          padding: EdgeInsets.only(top: layout.s4),
        ),
      ],
    );
  }
}
