import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/domain/text_scale.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/channel_chat_surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/chat_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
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
  static const double _kHeaderMinPaneHeight = 240;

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
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final bool showHeader =
                  constraints.maxHeight - media.viewInsets.bottom >=
                  _kHeaderMinPaneHeight;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Visibility(
                    visible: showHeader,
                    maintainState: true,
                    child: _ChatHeader(
                      channelId: widget.channelId,
                      onClose: widget.onClose,
                    ),
                  ),
                  Expanded(
                    child: MediaQuery.removePadding(
                      context: context,
                      removeTop: showHeader,
                      child: VoiceChannelChatSurface(
                        channelId: widget.channelId,
                        applyWallpaper: false,
                        onClose: widget.onClose,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ChatHeader extends ConsumerWidget {
  const _ChatHeader({required this.channelId, required this.onClose});

  final String channelId;
  final VoidCallback onClose;

  static const double _kMinHeight = 48;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String name =
        ref.watch(channelByIdProvider(channelId)).value?.name ?? '';
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
      child: FluxerConstrainedUiTextScale(
        child: Container(
          constraints: const BoxConstraints(minHeight: _kMinHeight),
          padding: EdgeInsetsDirectional.only(
            start: context.layout.s4,
            end: context.layout.s1,
          ),
          child: Row(
            spacing: context.layout.s2,
            children: <Widget>[
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    name.isNotEmpty
                        ? name
                        : FluxerLocalizations.of(context).voiceControlChat,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.channelName.copyWith(
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
              ),
              VoiceChatActions(channelId: channelId, onClose: onClose),
            ],
          ),
        ),
      ),
    );
  }
}
