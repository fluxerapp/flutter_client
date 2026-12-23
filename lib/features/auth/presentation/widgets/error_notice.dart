import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/login_error.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/form_error_text.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/offline_account_switcher_link.dart';
import 'package:fluxer_app/features/auth/providers/login_error_l10n.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/service_status_connection_footer.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class SignInErrorNotice extends ConsumerWidget {
  const SignInErrorNotice({
    this.padding = EdgeInsets.zero,
    this.outagesOnly = false,
    super.key,
  });

  final EdgeInsetsGeometry padding;
  final bool outagesOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final LoginViewState vm = ref.watch(loginViewModelProvider);
    final double gap = context.layout.s2;
    final bool outage = vm.errorType == LoginError.serviceUnavailable;
    final String? errorText = outagesOnly && !outage
        ? null
        : resolveLoginError(vm, FluxerLocalizations.of(context));
    final Duration duration = context.motion.fast;
    final Widget notice = errorText == null
        ? const SizedBox.shrink()
        : Padding(
            padding: padding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthFormErrorText(errorText),
                if (outage) ...[
                  SizedBox(height: gap),
                  OfficialInstanceStatusPageLink(
                    style: context.textStyles.bodySmall,
                  ),
                  SizedBox(height: gap),
                  const OfflineAccountSwitcherLink(),
                ],
              ],
            ),
          );
    if (duration == Duration.zero) {
      return notice;
    }
    return AnimatedSize(
      duration: duration,
      curve: context.motion.curve,
      alignment: Alignment.topCenter,
      child: notice,
    );
  }
}
