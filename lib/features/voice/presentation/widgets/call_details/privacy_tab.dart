import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/copy_code_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/people.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/privacy_code.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/stream_codes.dart';
import 'package:fluxer_app/features/voice/providers/call_privacy_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class CallPrivacyTab extends ConsumerWidget {
  const CallPrivacyTab({super.key});

  static const double _kGap = 16;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final CallPrivacy? privacy = ref.watch(callPrivacyProvider);
    if (privacy == null) {
      return const SizedBox.shrink();
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _kGap,
      children: <Widget>[
        _StateLine(isEncrypted: privacy.isEncrypted),
        if (privacy.isAlone)
          const _AloneHint()
        else
          _CallCode(code: privacy.code),
        if (privacy.streams.isNotEmpty || privacy.people.isNotEmpty)
          _Lists(privacy: privacy),
      ],
    );
  }
}

class _Lists extends StatelessWidget {
  const _Lists({required this.privacy});

  static const double _kGap = 16;

  final CallPrivacy privacy;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.only(top: _kGap),
    decoration: BoxDecoration(
      border: Border(
        top: BorderSide(color: context.colors.backgroundModifierAccent),
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _kGap,
      children: <Widget>[
        if (privacy.streams.isNotEmpty) CallStreamCodes(privacy: privacy),
        if (privacy.people.isNotEmpty) CallPeople(people: privacy.people),
      ],
    ),
  );
}

class _StateLine extends StatelessWidget {
  const _StateLine({required this.isEncrypted});

  static const double _kIconSize = 16;
  static const double _kGap = 8;

  final bool isEncrypted;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    return Semantics(
      liveRegion: true,
      child: Row(
        spacing: _kGap,
        children: <Widget>[
          PhosphorIcon(
            isEncrypted ? PhosphorIconsFill.lock : PhosphorIconsRegular.lock,
            size: _kIconSize,
            color: isEncrypted ? colors.statusOnline : colors.textTertiary,
          ),
          Expanded(
            child: Text(
              isEncrypted
                  ? l10n.voicePrivacyEncrypted
                  : l10n.voicePrivacySettingUp,
              style: context.textStyles.bodyMedium.copyWith(
                fontSize: 14,
                height: 20 / 14,
                fontWeight: FontWeight.w600,
                color: colors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AloneHint extends StatelessWidget {
  const _AloneHint();

  @override
  Widget build(BuildContext context) => Text(
    FluxerLocalizations.of(context).voicePrivacyAloneHint,
    style: _hintStyle(context),
  );
}

TextStyle _hintStyle(BuildContext context) =>
    context.textStyles.smallText.copyWith(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w400,
      color: context.colors.textSecondary,
    );

class _CallCode extends StatelessWidget {
  const _CallCode({required this.code});

  static const double _kGap = 4;
  static const double _kRowHeight = 48;

  final String? code;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle small = _hintStyle(context);
    final String? code = this.code;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _kGap,
      children: <Widget>[
        Text(l10n.voicePrivacyCode, style: small),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: _kRowHeight),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Flexible(child: CallPrivacyCode(code: code)),
              if (code != null) CopyCodeButton(code: code),
            ],
          ),
        ),
        Text(
          code == null
              ? l10n.voicePrivacyCodeWaiting
              : l10n.voicePrivacyCodeHint,
          style: small,
        ),
      ],
    );
  }
}
