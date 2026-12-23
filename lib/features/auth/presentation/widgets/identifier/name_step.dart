import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/error_notice.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/field_focus.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/form_gap.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/heading.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/legal_notice.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/quiet_actions.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_text_button.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_missing_fields_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class IdentifierNameStep extends ConsumerStatefulWidget {
  const IdentifierNameStep({super.key});

  @override
  ConsumerState<IdentifierNameStep> createState() => _IdentifierNameStepState();
}

class _IdentifierNameStepState extends ConsumerState<IdentifierNameStep>
    with IdentifierFieldFocus {
  @override
  String? readFieldError(LoginViewState state) =>
      state.fieldErrors['global_name'];

  void _submit() => unawaited(
    ref
        .read(loginViewModelProvider.notifier)
        .submitInstantAccount(fieldController.text),
  );

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations strings = FluxerLocalizations.of(context);
    final LoginViewState vm = ref.watch(loginViewModelProvider);
    final LoginViewModel notifier = ref.read(loginViewModelProvider.notifier);
    final bool idle = !vm.signInInFlight;

    listenForFieldError();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IdentifierHeading(
          title: strings.signUpNameHeading,
          description: strings.signUpNameDescription,
        ),
        FluxerInput(
          controller: fieldController,
          focusNode: fieldFocus,
          label: strings.displayNameLabel,
          autofocus: true,
          autocorrect: false,
          textCapitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.nickname],
          textInputAction: TextInputAction.go,
          onChanged: (_) => notifier.clearFieldError('global_name'),
          onSubmitted: (_) => _submit(),
          errorText: vm.fieldErrors['global_name'],
        ),
        const IdentifierFormGap(),
        const IdentifierLegalNotice(),
        const IdentifierFormGap(),
        const SignInErrorNotice(
          padding: EdgeInsets.only(bottom: IdentifierFormGap.kHeight),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: fieldController,
          builder: (BuildContext context, TextEditingValue value, _) {
            final bool named = value.text.trim().isNotEmpty;
            return FluxerMissingFieldsTooltip(
              fields: [if (!named) strings.displayNameLabel],
              child: FluxerButton.primary(
                onPressed: idle && named ? _submit : null,
                label: strings.registerSubmit,
                isLoading: vm.isLoggingIn,
              ),
            );
          },
        ),
        IdentifierQuietActions(
          children: [
            FluxerTextButton(
              label: strings.signInUseEmailInstead,
              onPressed: idle ? notifier.backToIdentifierEmail : null,
            ),
          ],
        ),
      ],
    );
  }
}
