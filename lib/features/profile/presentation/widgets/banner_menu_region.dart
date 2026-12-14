import 'package:flutter/semantics.dart';
import 'package:fluxer_app/features/profile/presentation/widgets/user_profile_banner.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class UserProfileBannerMenuRegion extends StatelessWidget {
  const UserProfileBannerMenuRegion({
    required this.bannerUrl,
    required this.bannerColor,
    required this.onSecondaryTap,
    super.key,
  });

  final String? bannerUrl;
  final Color bannerColor;
  final ValueChanged<Offset>? onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    final ValueChanged<Offset>? onSecondaryTap = this.onSecondaryTap;
    final Widget banner = UserProfileBanner(
      bannerUrl: bannerUrl,
      bannerColor: bannerColor,
    );
    if (onSecondaryTap == null || bannerUrl == null) {
      return FluxerGestureDetector(
        behavior: HitTestBehavior.opaque,
        cursor: MouseCursor.defer,
        excludeFromSemantics: true,
        onSecondaryTapUp: onSecondaryTap == null
            ? null
            : (TapUpDetails details) => onSecondaryTap(details.globalPosition),
        child: ExcludeSemantics(child: banner),
      );
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    void openAtCenter() => onSecondaryTap(contextMenuPositionAtCenter(context));
    return Semantics(
      container: true,
      image: true,
      label: l10n.navA11yProfileBanner,
      customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
        CustomSemanticsAction(label: l10n.a11yMoreOptions): openAtCenter,
      },
      excludeSemantics: true,
      child: FluxerGestureDetector(
        behavior: HitTestBehavior.opaque,
        cursor: MouseCursor.defer,
        excludeFromSemantics: true,
        onSecondaryTapUp: (TapUpDetails details) =>
            onSecondaryTap(details.globalPosition),
        child: banner,
      ),
    );
  }
}
