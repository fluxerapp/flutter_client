import 'package:fluxer_app/features/search/presentation/widgets/results/footer/page_limit_notice.dart';
import 'package:fluxer_app/features/ui/pagination/fluxer_pagination.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchPaginationFooter extends StatelessWidget {
  const ChannelSearchPaginationFooter({
    required this.currentPage,
    required this.totalPages,
    required this.isPageCapped,
    required this.enabled,
    required this.onPageSelected,
    super.key,
  });

  final int currentPage;
  final int totalPages;
  final bool isPageCapped;
  final bool enabled;
  final ValueChanged<int> onPageSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        FluxerPagination(
          currentPage: currentPage,
          totalPages: totalPages,
          enabled: enabled,
          onPageSelected: onPageSelected,
        ),
        if (isPageCapped && currentPage >= totalPages)
          ChannelSearchPageLimitNotice(pageLimit: totalPages),
      ],
    );
  }
}
