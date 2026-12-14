import 'package:fluxer_app/features/search/presentation/widgets/header/popup_placement.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchPopupFollower extends StatelessWidget {
  const HeaderSearchPopupFollower({
    required this.link,
    required this.placement,
    required this.opacity,
    required this.tapGroupId,
    required this.onTapOutside,
    required this.child,
    super.key,
  });

  final LayerLink link;
  final HeaderSearchPopupPlacement placement;
  final Animation<double> opacity;
  final Object tapGroupId;
  final VoidCallback onTapOutside;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CompositedTransformFollower(
      link: link,
      targetAnchor: placement.targetAnchor,
      followerAnchor: placement.followerAnchor,
      offset: placement.offset,
      child: FadeTransition(
        opacity: opacity,
        child: Align(
          alignment: placement.alignment,
          child: TapRegion(
            groupId: tapGroupId,
            consumeOutsideTaps: true,
            onTapOutside: (_) => onTapOutside(),
            child: TextFieldTapRegion(child: child),
          ),
        ),
      ),
    );
  }
}
