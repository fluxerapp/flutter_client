import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/providers/app/splash_exit_allowed_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/domain/channel_access_icon_flags.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/constants.dart';

const String _kAssetDir = 'assets/images/icons/channels';

String _asset(String name) => '$_kAssetDir/$name.svg';

enum ChannelIconAccessOverlay { none, nsfw, lock, noConnect }

ChannelIconAccessOverlay resolveChannelIconAccessOverlay({
  required Channel channel,
  int? effectivePermissionBits,
  int? canConnectPermissionBits,
}) {
  if (channel.isCategory) {
    return ChannelIconAccessOverlay.none;
  }
  final bool isVoiceLike = channel.type.isVoiceLike;
  final int? connectBits = canConnectPermissionBits ?? effectivePermissionBits;
  if (isVoiceLike &&
      connectBits != null &&
      !hasPermission(connectBits, PermissionBits.connect)) {
    return ChannelIconAccessOverlay.noConnect;
  }
  if (channel.nsfw) {
    return ChannelIconAccessOverlay.nsfw;
  }
  if (isChannelEveryonePrivateForIcon(
    type: channel.type,
    guildId: channel.guildId,
    permissionOverwritesJson: channel.permissionOverwritesJson,
  )) {
    return ChannelIconAccessOverlay.lock;
  }
  return ChannelIconAccessOverlay.none;
}

String? _baseAssetName(ChannelType type) {
  return switch (type) {
    ChannelType.guildText => 'text',
    ChannelType.guildVoice => 'voice',
    ChannelType.guildStageVoice => 'stage',
    ChannelType.guildAnnouncement => 'announcement',
    ChannelType.guildLink => 'link',
    ChannelType.guildForum => 'forum',
    ChannelType.guildMedia => 'media',
    ChannelType.announcementThread || ChannelType.publicThread => 'thread',
    ChannelType.privateThread => 'thread_private',
    _ => null,
  };
}

String? _svgAssetForChannelVisual({
  required ChannelType type,
  required ChannelIconAccessOverlay overlay,
  bool e2eeEncrypted = false,
}) {
  final String? base = _baseAssetName(type);
  if (base == null) {
    return null;
  }
  if (base.startsWith('thread')) {
    return _asset(base);
  }
  if (type == ChannelType.guildVoice && e2eeEncrypted) {
    return _asset('voice_e2ee');
  }
  return switch (overlay) {
    ChannelIconAccessOverlay.nsfw => _asset('${base}_nsfw'),
    ChannelIconAccessOverlay.lock ||
    ChannelIconAccessOverlay.noConnect => _asset('${base}_locked'),
    ChannelIconAccessOverlay.none => _asset(base),
  };
}

class ChannelIcon extends StatelessWidget {
  final ChannelType type;
  final Channel? channel;
  final int? effectivePermissionBits;
  final int? canConnectPermissionBits;
  final double size;
  final Color? color;
  final bool e2eeEncrypted;

  const ChannelIcon({
    required this.type,
    this.channel,
    this.effectivePermissionBits,
    this.canConnectPermissionBits,
    this.size = 20,
    this.color,
    this.e2eeEncrypted = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final Color resolvedColor = color ?? context.colors.textTertiary;
    final ChannelType displayType = channel?.type ?? type;
    final ChannelIconAccessOverlay overlay = channel == null
        ? ChannelIconAccessOverlay.none
        : resolveChannelIconAccessOverlay(
            channel: channel!,
            effectivePermissionBits: effectivePermissionBits,
            canConnectPermissionBits: canConnectPermissionBits,
          );
    final String? asset = _svgAssetForChannelVisual(
      type: displayType,
      overlay: overlay,
      e2eeEncrypted: e2eeEncrypted,
    );
    if (asset != null) {
      return SvgPicture.asset(
        asset,
        width: size,
        height: size,
        theme: SvgTheme(currentColor: resolvedColor),
      );
    }
    return PhosphorIcon(
      iconDataFor(displayType),
      size: size,
      color: resolvedColor,
    );
  }

  static PhosphorIconData iconDataFor(ChannelType type) {
    switch (type) {
      case ChannelType.guildText:
        return PhosphorIconsBold.hash;
      case ChannelType.guildAnnouncement:
        return PhosphorIconsBold.megaphone;
      case ChannelType.guildVoice:
        return PhosphorIconsFill.speakerHigh;
      case ChannelType.guildStageVoice:
        return PhosphorIconsFill.microphoneStage;
      case ChannelType.guildCategory:
        return PhosphorIconsBold.caretDown;
      case ChannelType.guildLink:
        return PhosphorIconsBold.link;
      case ChannelType.unknown:
        return PhosphorIconsBold.question;
      case ChannelType.announcementThread:
      case ChannelType.publicThread:
      case ChannelType.privateThread:
        return PhosphorIconsFill.chats;
      case ChannelType.guildForum:
        return PhosphorIconsFill.chatsCircle;
      case ChannelType.guildMedia:
        return PhosphorIconsFill.images;
      case ChannelType.dm:
      case ChannelType.groupDm:
        return PhosphorIconsFill.at;
      case ChannelType.dmPersonalNotes:
        return PhosphorIconsFill.notePencil;
    }
  }
}

final List<String> _kSidebarChannelAssets = <String>[
  for (final String base in <String>[
    'text',
    'voice',
    'stage',
    'announcement',
    'link',
    'forum',
    'media',
  ])
    for (final String suffix in <String>['', '_locked', '_nsfw'])
      _asset('$base$suffix'),
  _asset('voice_e2ee'),
  _asset('thread'),
  _asset('thread_private'),
];

class ChannelIconPrewarm extends ConsumerWidget {
  const ChannelIconPrewarm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(splashRevealCompleteProvider)) {
      return const SizedBox.shrink();
    }
    final Color highlight = context.colors.textPrimary;
    final Color idle = context.colors.textTertiaryMuted;
    final List<Color> colors = <Color>[
      highlight,
      idle,
      highlight.withValues(alpha: highlight.a * 0.5),
      idle.withValues(alpha: idle.a * 0.5),
    ];
    return Offstage(
      child: Wrap(
        children: <Widget>[
          for (final Color color in colors)
            for (final String asset in _kSidebarChannelAssets)
              SvgPicture.asset(
                asset,
                width: 1,
                height: 1,
                theme: SvgTheme(currentColor: color),
              ),
        ],
      ),
    );
  }
}
