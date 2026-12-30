import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/call_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/privacy_code.dart';
import 'package:fluxer_app/features/voice/utils/participant/call_member_display.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class CallStreamCodes extends StatelessWidget {
  const CallStreamCodes({required this.privacy, super.key});

  static const double _kGap = 8;

  final CallPrivacy privacy;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final TextStyle small = context.textStyles.smallText.copyWith(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w400,
      color: colors.textSecondary,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _kGap,
      children: <Widget>[
        Semantics(
          header: true,
          child: Text(
            l10n.voicePrivacyStreams,
            style: small.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        for (final StreamPrivacy stream in privacy.streams)
          _StreamCode(
            key: ValueKey<String>(stream.connectionId),
            stream: stream,
          ),
        if (privacy.sharesPreviews)
          Text(l10n.voicePrivacyPreviewsNote, style: small),
      ],
    );
  }
}

class _StreamCode extends ConsumerWidget {
  const _StreamCode({required this.stream, super.key});

  static const double _kGap = 4;

  final StreamPrivacy stream;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final String name =
        watchCallMemberDisplay(ref, stream.userId)?.displayName ??
        l10n.voicePrivacyCallMember;
    final TextStyle style = context.textStyles.smallText.copyWith(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w400,
    );
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: _kGap,
        children: <Widget>[
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.textPrimary,
            ),
          ),
          if (stream.state == StreamPrivacyState.code)
            CallPrivacyCode(code: stream.code, compact: true)
          else
            Text(switch (stream.state) {
              StreamPrivacyState.noViewers => l10n.voicePrivacyStreamNoViewers,
              StreamPrivacyState.notWatched =>
                l10n.voicePrivacyStreamNotWatched,
              StreamPrivacyState.securing ||
              StreamPrivacyState.code => l10n.voicePrivacyStreamSecuring,
            }, style: style.copyWith(color: colors.textTertiary)),
        ],
      ),
    );
  }
}
