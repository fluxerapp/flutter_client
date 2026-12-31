import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/copy_code_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/privacy_code.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/verification_code_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VerifyEncryptionContent extends ConsumerWidget {
  const VerifyEncryptionContent({
    required this.userId,
    required this.connectionId,
    required this.displayName,
    required this.hasFailed,
    super.key,
  });

  final String userId;
  final String connectionId;
  final String displayName;
  final ValueListenable<bool> hasFailed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? code = ref
        .watch(
          verificationCodeProvider(userId: userId, connectionId: connectionId),
        )
        .value;
    final bool isVerified = ref.watch(
      callPrivacyProvider.select(
        (CallPrivacy? privacy) =>
            privacy?.person(userId, connectionId: connectionId)?.isVerified ??
            false,
      ),
    );
    final bool onlyThisCall = ref.watch(
      callPrivacyProvider.select(
        (CallPrivacy? privacy) => privacy?.onlyThisCall ?? false,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          l10n.voiceVerifyCompare(displayName),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.bodyMedium.copyWith(
            fontSize: 14,
            height: 20 / 14,
            color: context.colors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        _CodePanel(code: code),
        const SizedBox(height: 8),
        ValueListenableBuilder<bool>(
          valueListenable: hasFailed,
          builder: (BuildContext context, bool hasFailed, _) {
            final bool showsFailure = hasFailed && !isVerified && code != null;
            return _Note(
              text: code == null
                  ? l10n.voicePrivacySettingUp
                  : showsFailure
                  ? l10n.voiceVerifyFailed
                  : isVerified && onlyThisCall
                  ? l10n.voiceVerifyOnlyThisCall
                  : l10n.voiceVerifyRotationNote,
              isError: showsFailure,
            );
          },
        ),
      ],
    );
  }
}

class _CodePanel extends StatelessWidget {
  const _CodePanel({required this.code});

  static const int _kGroups = 9;
  static const double _kMinHeight = 96;
  static const double _kPadding = 12;
  static const double _kCopyInset = 4;

  final String? code;

  @override
  Widget build(BuildContext context) {
    final String? code = this.code;
    return Container(
      constraints: const BoxConstraints(minHeight: _kMinHeight),
      decoration: BoxDecoration(
        color: fluxerFormSurfaceBackground(context),
        borderRadius: FluxerBottomSheet.isInSheet(context)
            ? context.layout.radiusXxl
            : context.layout.radiusLg,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: _kPadding,
              horizontal: _kCopyInset * 2 + CopyCodeButton.kSize,
            ),
            child: CallPrivacyCode(code: code, groupCount: _kGroups),
          ),
          if (code != null)
            PositionedDirectional(
              top: _kCopyInset,
              end: _kCopyInset,
              child: CopyCodeButton(
                code: code,
                alignment: AlignmentDirectional.topEnd,
              ),
            ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.text, required this.isError});

  static const double _kMinHeight = 32;

  final String text;
  final bool isError;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: _kMinHeight),
    child: Semantics(
      liveRegion: true,
      child: Text(
        text,
        style: context.textStyles.smallText.copyWith(
          fontSize: 12,
          height: 16 / 12,
          fontWeight: FontWeight.w400,
          color: isError
              ? context.colors.statusDanger
              : context.colors.textSecondary,
        ),
      ),
    ),
  );
}
