import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/age/age_blocks_provider.dart';
import 'package:fluxer_app/features/auth/domain/sign_in_stage.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/age_blocked_notice.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/code_step.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/email_step.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/name_step.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/password_step.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/pending_approval_step.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/identifier/profile_step.dart';
import 'package:fluxer_app/features/auth/providers/age_block_provider.dart';
import 'package:fluxer_app/features/auth/providers/login_view_model.dart';
import 'package:fluxer_app/material_ui.dart';

class IdentifierSignInFlow extends ConsumerWidget {
  const IdentifierSignInFlow({this.heading, super.key});

  final String? heading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final SignInStage stage = ref.watch(
      loginViewModelProvider.select((LoginViewState state) => state.stage),
    );
    final bool showsAgeNotice =
        ref.watch(authInstanceAgeBlockProvider) != AgeBlockStatus.none &&
        !ref.watch(
          loginViewModelProvider.select(
            (LoginViewState state) => state.ageNoticeDismissed,
          ),
        );
    return switch (stage) {
      EmailStage() when showsAgeNotice => const AgeBlockedNotice(
        accountRemoved: false,
      ),
      EmailStage() => IdentifierEmailStep(heading: heading),
      PasswordStage(:final email) => IdentifierPasswordStep(email: email),
      NameStage() => const IdentifierNameStep(),
      ProfileStage(:final code) => IdentifierProfileStep(email: code.email),
      CodeStage() => IdentifierCodeStep(stage: stage),
      PendingApprovalStage() => const IdentifierPendingApprovalStep(),
    };
  }
}
