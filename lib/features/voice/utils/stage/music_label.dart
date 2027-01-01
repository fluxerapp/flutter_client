import 'package:fluxer_app/features/voice/domain/stage_music_block.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_music.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String stageMusicLabel(FluxerLocalizations l10n, StageWaitingMusic music) =>
    switch (music.blocked) {
      StageMusicBlock.live => l10n.stageMusicLive,
      StageMusicBlock.deafened => l10n.stageMusicDeafened,
      StageMusicBlock.mic => l10n.stageMusicMicOn,
      StageMusicBlock.streamer => l10n.stageMusicStreamer,
      null => music.on ? l10n.stageMusicTurnOff : l10n.stageMusicTurnOn,
    };
