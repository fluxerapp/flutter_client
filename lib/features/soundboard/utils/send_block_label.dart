import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String? soundSendBlockLabel(FluxerLocalizations l10n, SoundSendBlock? block) =>
    switch (block) {
      null => null,
      SoundSendBlock.permission => l10n.soundboardNoPermission,
      SoundSendBlock.voice => l10n.soundboardVoiceBlocked,
    };
