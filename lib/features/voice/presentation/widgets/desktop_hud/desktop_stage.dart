import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_control_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_corner_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/desktop_stage_insets.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/hud_visibility.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_overlay_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceDesktopStage extends ConsumerWidget {
  static const Color kSurface = Color(0xFF000000);
  static const Color kSurfaceHover = Color(0xFF111111);
  static const double kCornerGap = 8;
  static const double kCornerMinInset = 16;
  static const double kCornerMaxInset = 32;
  static const double kCornerInsetFraction = 0.02;
  static const double kEdgeGradientExtension = 40;
  static const LinearGradient kHeaderGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[
      Color(0xD6000000),
      Color(0x94000000),
      Color(0x3D000000),
      Color(0x00000000),
    ],
    stops: <double>[0, 0.38, 0.7, 1],
  );
  static const LinearGradient kFooterGradient = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: <Color>[
      Color(0xD6000000),
      Color(0x94000000),
      Color(0x3D000000),
      Color(0x00000000),
    ],
    stops: <double>[0, 0.38, 0.7, 1],
  );
  static const double _kFooterTopPadding = 8;
  static const double _kFooterBottomPadding = 12;
  static const double _kFooterHorizontalPadding = 24;
  static const double _kFooterHeight =
      _kFooterTopPadding +
      VoiceDesktopControlBar.kHeight +
      _kFooterBottomPadding;

  const VoiceDesktopStage({
    required this.child,
    this.header,
    this.banner,
    this.bannerOnTop = false,
    this.cornerControls = const <Widget>[],
    super.key,
  });

  final Widget child;
  final Widget? header;
  final Widget? banner;
  final bool bannerOnTop;
  final List<Widget> cornerControls;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final VoiceCallOverlay overlay = ref.read(
      voiceCallOverlayProvider.notifier,
    );
    final Widget? banner = this.banner;
    final bool pinnedTop = banner != null && bannerOnTop;
    final double headerHeight = header == null || pinnedTop
        ? 0
        : context.layout.headerHeight;
    return MouseRegion(
      onEnter: (PointerEnterEvent event) =>
          overlay.notePointerActivity(kind: event.kind),
      onHover: (PointerHoverEvent event) =>
          overlay.notePointerActivity(kind: event.kind),
      onExit: (PointerExitEvent event) =>
          overlay.notePointerExit(kind: event.kind),
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (PointerDownEvent event) =>
            overlay.notePointerActivity(kind: event.kind),
        child: ColoredBox(
          color: kSurface,
          child: _withBanner(
            banner: banner,
            pinnedTop: pinnedTop,
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final ({double end, double bottom}) corner = _cornerInsets(
                  stageWidth: constraints.maxWidth,
                );
                return Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    VoiceDesktopStageInsets(
                      header: headerHeight,
                      footer: _kFooterHeight,
                      child: child,
                    ),
                    if (header != null && !pinnedTop)
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: VoiceHudVisibility(child: header!),
                      ),
                    const Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: VoiceHudVisibility(child: _VoiceDesktopFooter()),
                    ),
                    if (cornerControls.isNotEmpty)
                      PositionedDirectional(
                        end: corner.end,
                        bottom: corner.bottom,
                        child: VoiceHudVisibility(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: kCornerGap,
                            children: cornerControls,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _withBanner({
    required Widget? banner,
    required bool pinnedTop,
    required Widget child,
  }) {
    if (banner == null) {
      return child;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: pinnedTop
          ? <Widget>[?header, banner, Expanded(child: child)]
          : <Widget>[Expanded(child: child), banner],
    );
  }

  ({double end, double bottom}) _cornerInsets({required double stageWidth}) {
    final double end = (stageWidth * kCornerInsetFraction).clamp(
      kCornerMinInset,
      kCornerMaxInset,
    );
    final double cornerWidth =
        (cornerControls.length * VoiceDesktopCornerButton.kSize) +
        ((cornerControls.length - 1) * kCornerGap);
    final double freeBesideBar =
        (stageWidth - VoiceDesktopControlBar.kMaxWidth) / 2;
    final bool overlapsBar = freeBesideBar < cornerWidth + end + kCornerGap;
    return (
      end: end,
      bottom: overlapsBar
          ? _kFooterHeight
          : _kFooterBottomPadding +
                (VoiceDesktopControlBar.kHeight -
                        VoiceDesktopCornerButton.kSize) /
                    2,
    );
  }
}

class _VoiceDesktopFooter extends StatelessWidget {
  const _VoiceDesktopFooter();

  @override
  Widget build(BuildContext context) {
    return const Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          top: -VoiceDesktopStage.kEdgeGradientExtension,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: VoiceDesktopStage.kFooterGradient,
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            VoiceDesktopStage._kFooterHorizontalPadding,
            VoiceDesktopStage._kFooterTopPadding,
            VoiceDesktopStage._kFooterHorizontalPadding,
            VoiceDesktopStage._kFooterBottomPadding,
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: VoiceDesktopControlBar(),
            ),
          ),
        ),
      ],
    );
  }
}
