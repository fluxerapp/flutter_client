import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/wallpaper/wallpaper_text_theme.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/utils/route_sync_guard.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/shell/hosted_ui/iphone_duo_hosted_ui.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_expandable_sheet.dart';
import 'package:fluxer_app/features/ui/voice/flip_camera_button.dart';
import 'package:fluxer_app/features/ui/voice/local_camera_orientation_sync.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_join_empty_state.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_phone_surface.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/focused_stream_info.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';
import 'package:go_router/go_router.dart';

class DmVoiceCallFullscreenPage extends ConsumerStatefulWidget {
  const DmVoiceCallFullscreenPage({required this.channelId, super.key});

  final String channelId;

  @override
  ConsumerState<DmVoiceCallFullscreenPage> createState() =>
      _DmVoiceCallFullscreenPageState();
}

class _DmVoiceCallFullscreenPageState
    extends ConsumerState<DmVoiceCallFullscreenPage> {
  static const Duration _kOverlayFade = Duration(milliseconds: 240);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !chatRouteShouldSync(context)) {
        return;
      }
      unawaited(
        ref
            .read(chatViewModelProvider.notifier)
            .switchChannel(widget.channelId, loadMessages: false),
      );
    });
  }

  @override
  void didUpdateWidget(covariant DmVoiceCallFullscreenPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.channelId != widget.channelId) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !chatRouteShouldSync(context)) {
          return;
        }
        unawaited(
          ref
              .read(chatViewModelProvider.notifier)
              .switchChannel(widget.channelId, loadMessages: false),
        );
      });
    }
  }

  String _watchAppBarTitle(FluxerLocalizations l10n) {
    final String resolved = ref.watch(
      dmViewModelProvider.select((s) {
        final DmConversation? dm = findDmById(
          s.conversations,
          widget.channelId,
        );
        return dm == null ? '' : dmConversationDisplayName(l10n, dm);
      }),
    );
    return resolved.isNotEmpty ? resolved : l10n.dmVoiceFullscreenTitle;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String title = _watchAppBarTitle(l10n);
    final bool usePhoneVoiceOverlay = isHandheldVoiceOverlay(context);
    final bool inThisChannel = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) =>
            s.isInVoice &&
            s.channelId == widget.channelId &&
            (s.guildId == null || s.guildId!.isEmpty),
      ),
    );
    final bool showsOverlay =
        !usePhoneVoiceOverlay ||
        !inThisChannel ||
        ref.watch(
          voiceCallOverlayProvider.select(
            (VoiceCallOverlayState state) => state.showsOverlay,
          ),
        );
    final Widget scaffold = ChatSurfaceTheme(
      builder: (BuildContext context) {
        return Scaffold(
          backgroundColor: context.colors.chatBackground,
          extendBodyBehindAppBar: usePhoneVoiceOverlay,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: IgnorePointer(
              ignoring: usePhoneVoiceOverlay && !showsOverlay,
              child: AnimatedOpacity(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : _kOverlayFade,
                opacity: showsOverlay ? 1 : 0,
                child: AppBar(
                  backgroundColor: usePhoneVoiceOverlay
                      ? Colors.transparent
                      : context.colors.chatInputBackground,
                  foregroundColor: context.colors.textPrimary,
                  elevation: 0,
                  leading: showsInAppShellBackButton(context)
                      ? BackButton(onPressed: () => context.pop())
                      : null,
                  automaticallyImplyLeading: false,
                  title: Text(
                    title,
                    style: context.textStyles.channelName,
                    overflow: TextOverflow.ellipsis,
                  ),
                  actions: <Widget>[
                    if (inThisChannel && !usePhoneVoiceOverlay)
                      ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: VoiceFocusedStreamInfo.kMaxWidth,
                        ),
                        child: VoiceFocusedStreamInfo(
                          color: context.colors.textPrimary,
                        ),
                      ),
                    const Padding(
                      padding: EdgeInsetsDirectional.only(end: 8),
                      child: FlipCameraButton(),
                    ),
                  ],
                ),
              ),
            ),
          ),
          body: inThisChannel
              ? LocalCameraOrientationSync(
                  child: usePhoneVoiceOverlay
                      ? VoiceCallMobilePageLayout(
                          channelId: widget.channelId,
                          child: RepaintBoundary(
                            child: VoiceParticipantGrid(
                              key: const ValueKey<String>(
                                'voice-participant-grid',
                              ),
                              channelId: widget.channelId,
                            ),
                          ),
                        )
                      : VoiceDesktopStage(
                          child: RepaintBoundary(
                            child: VoiceParticipantGrid(
                              key: const ValueKey<String>(
                                'voice-participant-grid',
                              ),
                              channelId: widget.channelId,
                            ),
                          ),
                        ),
                )
              : VoiceCallJoinEmptyState(
                  channelId: widget.channelId,
                  participantPreviewCount: ref.watch(
                    privateChannelVoiceParticipantCountProvider(
                      widget.channelId,
                    ),
                  ),
                ),
        );
      },
    );
    return VoiceCallJoinOverlay(active: usePhoneVoiceOverlay, child: scaffold);
  }
}
