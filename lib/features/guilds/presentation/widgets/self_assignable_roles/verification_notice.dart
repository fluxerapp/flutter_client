import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/utils/composer/guild_composer_barrier_l10n.dart';
import 'package:fluxer_app/features/guilds/services/guild_verification.dart';
import 'package:fluxer_app/features/settings/presentation/sheets/claim_account_sheet.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_modal.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/ui/warning_alert/fluxer_warning_alert.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class SelfAssignableRolesVerificationNotice extends ConsumerStatefulWidget {
  const SelfAssignableRolesVerificationNotice({
    required this.access,
    super.key,
  });

  final GuildComposerAccess access;

  @override
  ConsumerState<SelfAssignableRolesVerificationNotice> createState() =>
      _SelfAssignableRolesVerificationNoticeState();
}

class _SelfAssignableRolesVerificationNoticeState
    extends ConsumerState<SelfAssignableRolesVerificationNotice> {
  Timer? _ticker;
  DateTime? _endsAt;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(SelfAssignableRolesVerificationNotice oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.access.timeRemaining != widget.access.timeRemaining) {
      _sync();
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _sync() {
    _ticker?.cancel();
    _ticker = null;
    final Duration? remaining = widget.access.timeRemaining;
    if (remaining == null || remaining <= Duration.zero) {
      _endsAt = null;
      return;
    }
    _endsAt = DateTime.now().add(remaining);
    _ticker = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (!mounted) {
        return;
      }
      if (_remaining() <= Duration.zero) {
        timer.cancel();
      }
      setState(() {});
    });
  }

  Duration _remaining() {
    final DateTime? endsAt = _endsAt;
    if (endsAt == null) {
      return Duration.zero;
    }
    final Duration left = endsAt.difference(DateTime.now());
    return left.isNegative ? Duration.zero : left;
  }

  String _message(FluxerLocalizations l10n, GuildComposerBlockReason? reason) {
    return switch (reason) {
      GuildComposerBlockReason.accountTooNew =>
        l10n.selfAssignableRolesAccountTooNew,
      GuildComposerBlockReason.notMemberLongEnough =>
        l10n.selfAssignableRolesNotMemberLongEnough,
      GuildComposerBlockReason.timedOut => l10n.selfAssignableRolesTimedOut,
      _ => l10n.selfAssignableRolesFinishAccount,
    };
  }

  Widget? _accountAction(
    FluxerLocalizations l10n,
    GuildComposerBlockReason? reason,
  ) {
    return switch (reason) {
      GuildComposerBlockReason.unclaimedAccount => FluxerButton.primary(
        label: l10n.claimAccount,
        size: FluxerButtonSize.compact,
        fitContent: true,
        onPressed: () => ClaimAccountSheet.show(context, ref),
      ),
      GuildComposerBlockReason.unverifiedEmail => FluxerButton.primary(
        label: l10n.channelComposerBarrierVerifyEmail,
        size: FluxerButtonSize.compact,
        fitContent: true,
        onPressed: () =>
            UserSettingsModal.show(context, openSecuritySection: true),
      ),
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    if (widget.access.canAccess) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final GuildComposerBlockReason? reason = widget.access.reason;
    final Duration remaining = _remaining();
    final Widget? action =
        _accountAction(l10n, reason) ??
        (remaining > Duration.zero
            ? ExcludeSemantics(
                child: Text(
                  formatComposerBarrierCountdown(remaining),
                  style: context.textStyles.codeText.copyWith(
                    fontSize: 14,
                    height: 20 / 14,
                    fontWeight: FontWeight.w600,
                    color: context.colors.textPrimary,
                    fontFeatures: const <FontFeature>[
                      FontFeature.tabularFigures(),
                    ],
                  ),
                ),
              )
            : null);
    return FluxerWarningAlert(
      title: l10n.selfAssignableRolesCantPickYetTitle,
      message: _message(l10n, reason),
      actions: <Widget>[?action],
    );
  }
}
