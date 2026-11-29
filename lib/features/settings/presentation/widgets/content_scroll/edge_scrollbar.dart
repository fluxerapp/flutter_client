import 'package:fluxer_app/features/settings/presentation/widgets/content_scroll/edge_scroll_behavior.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/content_scroll/edge_scroll_claims.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/content_scroll/margin_scroll_region.dart';
import 'package:fluxer_app/features/ui/scroller/fluxer_smooth_scrollbar.dart';
import 'package:fluxer_app/material_ui.dart';

class SettingsEdgeScrollbar extends StatefulWidget {
  const SettingsEdgeScrollbar({
    required this.contentWidth,
    required this.child,
    super.key,
  });

  final double contentWidth;
  final Widget child;

  @override
  State<SettingsEdgeScrollbar> createState() => _SettingsEdgeScrollbarState();
}

class _SettingsEdgeScrollbarState extends State<SettingsEdgeScrollbar> {
  static const double _kMinEdgeWidthFactor = 0.75;

  final ScrollController _idleController = ScrollController();
  final SettingsEdgeScrollClaims _claims = SettingsEdgeScrollClaims();

  @override
  void initState() {
    super.initState();
    _claims.addListener(_handleClaimsChanged);
  }

  @override
  void dispose() {
    _claims
      ..removeListener(_handleClaimsChanged)
      ..dispose();
    _idleController.dispose();
    super.dispose();
  }

  void _handleClaimsChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final ScrollController? active = _claims.active;
    return FluxerSmoothScrollbar(
      controller: active ?? _idleController,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Positioned.fill(
            child: SettingsMarginScrollRegion(controller: active),
          ),
          ScrollConfiguration(
            behavior: SettingsEdgeScrollBehavior(
              parent: ScrollConfiguration.of(context),
              claims: _claims,
              minEdgeWidth: widget.contentWidth * _kMinEdgeWidthFactor,
            ),
            child: widget.child,
          ),
        ],
      ),
    );
  }
}
