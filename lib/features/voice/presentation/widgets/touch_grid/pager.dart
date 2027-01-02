import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/accessibility/providers/screen_reader_active_provider.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/touch_grid/touch_page_dots.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceTouchPager extends StatefulWidget {
  const VoiceTouchPager({
    required this.pageCount,
    required this.pageBuilder,
    super.key,
  });

  final int pageCount;
  final IndexedWidgetBuilder pageBuilder;

  static const double kDotsHeight = 24;

  @override
  State<VoiceTouchPager> createState() => _VoiceTouchPagerState();
}

class _VoiceTouchPagerState extends State<VoiceTouchPager> {
  static const Duration _kPageTurn = Duration(milliseconds: 250);

  final PageController _controller = PageController();
  final ValueNotifier<int> _page = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onPageChanged);
  }

  @override
  void didUpdateWidget(VoiceTouchPager oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pageCount != oldWidget.pageCount) {
      _clampPage();
    }
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_onPageChanged)
      ..dispose();
    _page.dispose();
    super.dispose();
  }

  void _onPageChanged() {
    final int? page = _controller.page?.round();
    if (page != null) {
      _page.value = page;
    }
  }

  void _showPage(int page) {
    if (!_controller.hasClients) {
      return;
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.jumpToPage(page);
      return;
    }
    _controller.animateToPage(
      page,
      duration: _kPageTurn,
      curve: Curves.easeOut,
    );
  }

  void _clampPage() {
    if (widget.pageCount <= 0 || _page.value < widget.pageCount) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final int last = widget.pageCount - 1;
      if (!mounted || last < 0 || _page.value <= last) {
        return;
      }
      _page.value = last;
      if (_controller.hasClients) {
        _controller.jumpToPage(last);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(
          child: Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? _) =>
                PageView.builder(
                  controller: _controller,
                  allowImplicitScrolling: ref.watch(screenReaderActiveProvider),
                  itemCount: widget.pageCount,
                  itemBuilder: widget.pageBuilder,
                ),
          ),
        ),
        ValueListenableBuilder<int>(
          valueListenable: _page,
          builder: (BuildContext _, int page, Widget? _) => VoiceTouchPageDots(
            pageCount: widget.pageCount,
            currentPage: page,
            onPageRequested: _showPage,
          ),
        ),
      ],
    );
  }
}
