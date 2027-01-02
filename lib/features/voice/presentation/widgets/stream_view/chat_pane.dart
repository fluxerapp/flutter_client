import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_chat_surface.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:foldable/foldable.dart';

class VoiceStreamChatPane extends ConsumerStatefulWidget {
  const VoiceStreamChatPane({
    required this.channelId,
    required this.beside,
    required this.onClose,
    super.key,
  });

  final String channelId;
  final bool beside;
  final VoidCallback onClose;

  @override
  ConsumerState<VoiceStreamChatPane> createState() =>
      _VoiceStreamChatPaneState();
}

class _VoiceStreamChatPaneState extends ConsumerState<VoiceStreamChatPane> {
  late final ProviderContainer _container;

  @override
  void initState() {
    super.initState();
    _container = ProviderScope.containerOf(context, listen: false);
  }

  @override
  void dispose() {
    final ProviderContainer container = _container;
    scheduleMicrotask(() {
      container.read(expressionPanelProvider.notifier).close();
      container.read(attachmentPanelProvider.notifier).close();
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData media = MediaQuery.of(context);
    return ColoredBox(
      color: widget.beside
          ? context.colors.backgroundSecondary
          : context.colors.chatBackground,
      child: MediaQuery(
        data: media.copyWith(
          displayFeatures: const <DisplayFeature>[],
          padding: EdgeInsets.only(
            top: widget.beside ? media.viewPadding.top : 0,
            bottom: math.max(
              0,
              media.viewPadding.bottom - media.viewInsets.bottom,
            ),
          ),
        ),
        child: DuoMediaQuery(
          data: FoldableData.unsupported,
          child: VoiceChannelChatSurface(
            channelId: widget.channelId,
            applyWallpaper: false,
            onClose: widget.onClose,
          ),
        ),
      ),
    );
  }
}
