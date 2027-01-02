import 'package:flutter/semantics.dart' show OrdinalSortKey;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/foldable/local_fold.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/voice/call_bar_slot.dart';
import 'package:fluxer_app/features/ui/voice/call_system_ui_sync.dart';
import 'package:fluxer_app/features/ui/voice/channel_control_expandable_sheet.dart';
import 'package:fluxer_app/features/ui/voice/controls_scrim.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/providers/call_overlay_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/call_grid_stage_insets.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/mode.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceCallMobilePageLayout extends StatelessWidget {
  const VoiceCallMobilePageLayout({
    required this.channelId,
    required this.child,
    this.topBanner,
    this.persistentControls = false,
    this.hostsStream = true,
    super.key,
  });

  final String? channelId;
  final Widget child;
  final Widget? topBanner;
  final bool persistentControls;
  final bool hostsStream;

  @override
  Widget build(BuildContext context) => LocalFold(
    child: _CallMobilePage(
      channelId: channelId,
      topBanner: topBanner,
      persistentControls: persistentControls,
      hostsStream: hostsStream,
      child: child,
    ),
  );
}

class _CallMobilePage extends ConsumerWidget {
  const _CallMobilePage({
    required this.channelId,
    required this.child,
    required this.topBanner,
    required this.persistentControls,
    required this.hostsStream,
  });

  final String? channelId;
  final Widget child;
  final Widget? topBanner;
  final bool persistentControls;
  final bool hostsStream;

  static const double _kScrimTop = 88;
  static const double _kScrimBottom = 140;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (
      bool isInVoice,
      bool isConnected,
      String? connectionId,
      String? sessionChannelId,
      String? sessionGuildId,
    ) = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => (
          s.isInVoice,
          s.isConnected,
          s.activeConnectionId,
          s.channelId,
          s.guildId,
        ),
      ),
    );
    if (!isInVoice) {
      return VoiceCallSystemUiSync(child: child);
    }
    final StreamViewMode streamMode = hostsStream
        ? watchStreamViewMode(context, ref)
        : StreamViewMode.call;
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    final Set<String> watchedScreenShares = ref.watch(
      voiceScreenShareWatchTileProvider,
    );
    final bool screenShareExpanded =
        streamMode == StreamViewMode.call &&
        resolveVoiceScreenShareExpanded(
          watchedTileIds: watchedScreenShares,
          landscape: isSidewaysPhone(context),
          prefs: ref.watch(voiceScreenShareFullscreenProvider),
        );
    final bool reserveHandheldControls = voiceCallReserveHandheldControls(
      context,
      screenShareExpanded: screenShareExpanded,
    );
    final EdgeInsets gridStageInsets = voiceCallGridStageInsets(
      context,
      screenShareExpanded: screenShareExpanded,
      reserveHandheldControls: reserveHandheldControls,
    );
    return VoiceScreenShareOverlaySync(
      child: VoiceCallSystemUiSync(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Stack(
              fit: StackFit.expand,
              children: <Widget>[
                MediaQuery(
                  data: mediaQuery.copyWith(padding: gridStageInsets),
                  child: Semantics(
                    container: true,
                    sortKey: const OrdinalSortKey(1),
                    child: child,
                  ),
                ),
                if (!persistentControls && streamMode == StreamViewMode.call)
                  const Positioned.fill(
                    child: VoiceControlsScrim(
                      topHeight: _kScrimTop,
                      bottomHeight: _kScrimBottom,
                    ),
                  ),
                if (topBanner != null)
                  Positioned(
                    top: context.layout.headerHeight + context.layout.s4,
                    left: 0,
                    right: 0,
                    child: topBanner!,
                  ),
                VoiceCallBarSlot(
                  size: constraints.biggest,
                  streamMode: streamMode,
                  persistent: persistentControls,
                  builder: (Size area, {required bool atStart}) =>
                      VoiceChannelControlExpandableSheet(
                        atStart: atStart,
                        channelId: channelId ?? sessionChannelId,
                        isConnected: isConnected,
                        connectionId: connectionId,
                        parentHeight: area.height,
                        parentWidth: area.width,
                        positioned: false,
                      ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class VoiceScreenShareOverlaySync extends ConsumerStatefulWidget {
  const VoiceScreenShareOverlaySync({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<VoiceScreenShareOverlaySync> createState() =>
      _VoiceScreenShareOverlaySyncState();
}

class _VoiceScreenShareOverlaySyncState
    extends ConsumerState<VoiceScreenShareOverlaySync> {
  bool _wasExpanded = false;

  @override
  Widget build(BuildContext context) {
    final bool expanded = resolveVoiceScreenShareExpanded(
      watchedTileIds: ref.watch(voiceScreenShareWatchTileProvider),
      landscape: isSidewaysPhone(context),
      prefs: ref.watch(voiceScreenShareFullscreenProvider),
    );
    if (expanded != _wasExpanded) {
      final bool entered = expanded;
      _wasExpanded = expanded;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        final VoiceCallOverlay overlay = ref.read(
          voiceCallOverlayProvider.notifier,
        );
        if (entered) {
          overlay.hide();
        } else {
          overlay.reveal();
        }
      });
    }
    return widget.child;
  }
}
