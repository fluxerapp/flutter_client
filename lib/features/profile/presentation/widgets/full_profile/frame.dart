import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/user_profile_banner.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/material_ui.dart';

class UserProfileModalFrame extends StatelessWidget {
  const UserProfileModalFrame({
    required this.accentColor,
    required this.bannerUrl,
    required this.avatar,
    required this.actions,
    required this.info,
    required this.body,
    this.tabs,
    this.onBannerSecondaryTap,
    super.key,
  });

  final Color accentColor;
  final String? bannerUrl;
  final Widget avatar;
  final Widget actions;
  final Widget info;
  final Widget? tabs;
  final Widget body;
  final ValueChanged<Offset>? onBannerSecondaryTap;

  static const double kMaxWidth = 640;
  static const double kAspectRatio = 10 / 13;
  static const double _kRadius = 8;
  static const double _kBorderWidth = 4;
  static const double _kBannerAspect = 20 / 7;
  static const double _kScale = 1.0666667;
  static const double kAvatarSize = 120;
  static const double kAvatarRing = 6;
  static const double _kAvatarStart = 16;
  static const double _kActionRowHeight = 38 * _kScale;
  static const double _kInset = 16 * _kScale;
  static const double _kGap = 12 * _kScale;

  static Size sizeFor(Size viewport) {
    final double width = math.max(
      320,
      math.min(
        kMaxWidth,
        math.min(viewport.width - 48, viewport.height * 0.76923 - 36.92),
      ),
    );
    return Size(width, width / kAspectRatio);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Widget? tabs = this.tabs;
    const double avatarOuter = kAvatarSize / 2 + kAvatarRing;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundPrimary,
        border: Border.all(color: accentColor, width: _kBorderWidth),
        borderRadius: BorderRadius.circular(_kRadius),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_kRadius - _kBorderWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    AspectRatio(
                      aspectRatio: _kBannerAspect,
                      child: FluxerGestureDetector(
                        behavior: HitTestBehavior.opaque,
                        cursor: MouseCursor.defer,
                        onSecondaryTapUp: onBannerSecondaryTap == null
                            ? null
                            : (TapUpDetails details) =>
                                  onBannerSecondaryTap!(details.globalPosition),
                        child: UserProfileBanner(
                          bannerUrl: bannerUrl,
                          bannerColor: accentColor,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        _kInset,
                        _kInset,
                        _kInset,
                        0,
                      ),
                      child: SizedBox(
                        height: _kActionRowHeight,
                        child: Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: actions,
                        ),
                      ),
                    ),
                  ],
                ),
                PositionedDirectional(
                  start: _kAvatarStart,
                  bottom: _kActionRowHeight + _kInset - avatarOuter,
                  child: avatar,
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(_kInset),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 12),
                      child: info,
                    ),
                    const SizedBox(height: _kGap),
                    if (tabs != null) ...<Widget>[
                      tabs,
                      SizedBox(height: context.layout.s2),
                    ] else ...<Widget>[
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: colors.backgroundModifierAccent,
                      ),
                      SizedBox(height: context.layout.s2),
                    ],
                    Expanded(child: body),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
