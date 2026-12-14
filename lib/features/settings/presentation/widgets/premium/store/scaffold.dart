import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_palette.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/banner.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/premium/store/page_scope.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_palette_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreScaffold extends ConsumerStatefulWidget {
  const PremiumStoreScaffold({
    required this.hero,
    required this.body,
    required this.banner,
    this.panel,
    this.bottomBar,
    this.scrollController,
    super.key,
  });

  final Widget hero;
  final Widget? panel;
  final List<Widget> body;
  final PremiumStoreBanner Function(bool shown) banner;
  final Widget? bottomBar;
  final ScrollController? scrollController;

  @override
  ConsumerState<PremiumStoreScaffold> createState() =>
      _PremiumStoreScaffoldState();
}

class _PremiumStoreScaffoldState extends ConsumerState<PremiumStoreScaffold> {
  final GlobalKey _heroKey = GlobalKey();
  ScrollController? _ownedController;
  bool _bannerShown = false;

  ScrollController get _controller =>
      widget.scrollController ?? (_ownedController ??= ScrollController());

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateBanner);
  }

  @override
  void didUpdateWidget(PremiumStoreScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollController != widget.scrollController) {
      (oldWidget.scrollController ?? _ownedController)?.removeListener(
        _updateBanner,
      );
      _controller.addListener(_updateBanner);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_updateBanner);
    _ownedController?.dispose();
    super.dispose();
  }

  void _updateBanner() {
    final RenderObject? hero = _heroKey.currentContext?.findRenderObject();
    if (hero is! RenderBox ||
        !hero.hasSize ||
        !_controller.hasClients ||
        isMobileLayout(context)) {
      return;
    }
    final bool shown =
        _controller.offset >= hero.size.height - PremiumStoreBanner.kMinHeight;
    if (shown != _bannerShown) {
      setState(() => _bannerShown = shown);
    }
  }

  @override
  Widget build(BuildContext context) {
    final PremiumPagePalette palette = ref.watch(premiumPagePaletteProvider);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final Size size = Size(
          constraints.maxWidth,
          constraints.hasBoundedHeight
              ? constraints.maxHeight
              : MediaQuery.sizeOf(context).height,
        );
        return PremiumStorePageScope(
          size: size,
          palette: palette,
          child: ColoredBox(
            color: context.colors.backgroundPrimary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _stage(!isMobileLayout(context))),
                ?widget.bottomBar,
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _stage(bool banner) {
    return Stack(
      children: [
        Positioned.fill(
          child: SingleChildScrollView(
            controller: _controller,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  key: _heroKey,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [widget.hero, ?widget.panel],
                ),
                ...widget.body,
              ],
            ),
          ),
        ),
        if (banner)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: widget.banner(_bannerShown),
          ),
      ],
    );
  }
}
