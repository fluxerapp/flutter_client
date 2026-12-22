import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/auth/domain/sign_up_profile.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/form_gap.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/heading.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/hint_text.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/quiet_actions.dart';
import 'package:fluxer_app/features/auth/providers/instance_runtime_config_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/auth/providers/username_availability_provider.dart';
import 'package:fluxer_app/features/auth/utils/username_format.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_text_button.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_missing_fields_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/bidi_isolate.dart';

class IdentifierProfileStep extends ConsumerStatefulWidget {
  const IdentifierProfileStep({required this.email, super.key});

  final String email;

  @override
  ConsumerState<IdentifierProfileStep> createState() =>
      _IdentifierProfileStepState();
}

class _IdentifierProfileStepState extends ConsumerState<IdentifierProfileStep> {
  static const String _kSampleTag = '#1234';

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _usernameFocus = FocusNode();
  bool _usernameEdited = false;

  @override
  void initState() {
    super.initState();
    final LoginViewState vm = ref.read(loginViewModelProvider);
    _nameController.text = vm.signUpProfile.displayName;
    _usernameController.text = vm.signUpProfile.username;
    _usernameEdited = vm.signUpProfile.username.isNotEmpty;
    if (vm.fieldErrors.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _focusRejectedField(vm.fieldErrors),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _nameFocus.dispose();
    _usernameFocus.dispose();
    super.dispose();
  }

  SignUpProfile get _profile => SignUpProfile(
    displayName: _nameController.text.trim(),
    username: _usernameController.text.trim(),
  );

  void _focusRejectedField(Map<String, String> errors) {
    if (!mounted) {
      return;
    }
    final String? nameError = errors['global_name'];
    (nameError == null ? _usernameFocus : _nameFocus).requestFocus();
    announceForScreenReader(
      context,
      nameError ?? errors['username'] ?? errors.values.first,
    );
  }

  void _handleNameChanged(String value) {
    final LoginViewModel notifier = ref.read(loginViewModelProvider.notifier)
      ..clearFieldError('global_name');
    if (!_usernameEdited) {
      notifier.fetchUsernameSuggestions(value);
    }
    setState(() {});
  }

  void _handleUsernameChanged(String _) {
    ref.read(loginViewModelProvider.notifier)
      ..clearFieldError('username')
      ..fetchUsernameSuggestions('');
    setState(() => _usernameEdited = true);
  }

  void _applySuggestion(List<String> suggestions) {
    final String? suggestion = suggestions.firstOrNull;
    if (suggestion == null || _usernameEdited) {
      return;
    }
    setState(() => _usernameController.text = suggestion);
  }

  String? _formatError(FluxerLocalizations strings, String username) {
    if (username.length > kUsernameMaxLength) {
      return strings.applicationsUsernameTooLong;
    }
    if (username.isNotEmpty && !isValidUsername(username)) {
      return strings.applicationsUsernameInvalid;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations strings = FluxerLocalizations.of(context);
    final Map<String, String> fieldErrors = ref.watch(
      loginViewModelProvider.select(
        (LoginViewState state) => state.fieldErrors,
      ),
    );
    final LoginViewModel notifier = ref.read(loginViewModelProvider.notifier);
    final bool uniqueUsernames = ref.watch(
      authInstanceRuntimeConfigProvider.select(
        (config) => config.uniqueUsernames,
      ),
    );
    final SignUpProfile profile = _profile;
    final String username = profile.username;
    final String? formatError = _formatError(strings, username);
    final bool? available = ref
        .watch(usernameAvailabilityProvider(username))
        .value;
    final String? usernameError =
        fieldErrors['username'] ??
        formatError ??
        (available == false ? strings.registerUsernameTaken : null);
    final bool ready =
        profile.displayName.isNotEmpty &&
        username.isNotEmpty &&
        usernameError == null &&
        !fieldErrors.containsKey('global_name');
    final String usernameHelp =
        usernameError ??
        (!uniqueUsernames
            ? strings.signUpUsernameTagHint(
                isolateBidi(
                  '${username.isEmpty ? strings.signUpUsernameSample : username}'
                  '$_kSampleTag',
                ),
              )
            : available ?? false
            ? strings.registerUsernameAvailable
            : strings.signUpUsernameUniqueHint);

    ref.listen(
      loginViewModelProvider.select(
        (LoginViewState state) => state.usernameSuggestions,
      ),
      (_, List<String> suggestions) => _applySuggestion(suggestions),
    );

    void submit() {
      if (ready) {
        notifier.confirmSignUpProfile(profile);
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IdentifierHeading(
          title: strings.signUpProfileHeading,
          description: strings.signUpProfileDescription,
        ),
        FluxerInput(
          controller: _nameController,
          focusNode: _nameFocus,
          label: strings.displayNameLabel,
          autofocus: true,
          autocorrect: false,
          textCapitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.nickname],
          textInputAction: TextInputAction.next,
          onChanged: _handleNameChanged,
          onSubmitted: (_) => _usernameFocus.requestFocus(),
          errorText: fieldErrors['global_name'],
        ),
        const IdentifierFormGap(),
        FluxerInput(
          controller: _usernameController,
          focusNode: _usernameFocus,
          label: strings.usernameLabel,
          autocorrect: false,
          enableSuggestions: false,
          autofillHints: const [AutofillHints.newUsername],
          textInputAction: TextInputAction.done,
          onChanged: _handleUsernameChanged,
          onSubmitted: (_) => submit(),
        ),
        SizedBox(height: context.layout.s1),
        Semantics(
          liveRegion: usernameError != null || available != null,
          child: Text(
            usernameHelp,
            style: context.textStyles.timestamp.copyWith(
              height: 1.5,
              color: usernameError == null
                  ? context.colors.textTertiary
                  : fluxerCssColorMix(
                      context.colors.statusDanger,
                      context.colors.textPrimary,
                      0.78,
                    ),
            ),
          ),
        ),
        const IdentifierFormGap(),
        IdentifierHintText(strings.signUpCodeNote(isolateBidi(widget.email))),
        const IdentifierFormGap(),
        FluxerMissingFieldsTooltip(
          fields: [
            if (profile.displayName.isEmpty) strings.displayNameLabel,
            if (username.isEmpty) strings.usernameLabel,
          ],
          child: FluxerButton.primary(
            onPressed: ready ? submit : null,
            label: strings.continueAction,
          ),
        ),
        IdentifierQuietActions(
          children: [
            FluxerTextButton(
              label: strings.signInUseDifferentEmail,
              onPressed: () => notifier.backToIdentifierEmail(profile: profile),
            ),
          ],
        ),
      ],
    );
  }
}
