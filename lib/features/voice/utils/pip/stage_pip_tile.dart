const String _kStagePipTilePrefix = 'stage-pip:';

String voiceStagePipTileId(String channelId) =>
    '$_kStagePipTilePrefix$channelId';

String? voiceStagePipChannelId(String tileId) =>
    tileId.startsWith(_kStagePipTilePrefix)
    ? tileId.substring(_kStagePipTilePrefix.length)
    : null;
