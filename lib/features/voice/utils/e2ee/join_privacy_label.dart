import 'package:fluxer_app/features/voice/domain/join_privacy.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String? joinPrivacyLabel(FluxerLocalizations l10n, JoinPrivacy privacy) =>
    switch (privacy) {
      JoinPrivacy.none || JoinPrivacy.broken => null,
      JoinPrivacy.encrypted => l10n.voicePrivacyEncrypted,
      JoinPrivacy.direct => l10n.voiceJoinSheetDirect,
    };
