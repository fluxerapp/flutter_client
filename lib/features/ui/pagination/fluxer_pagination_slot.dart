import 'package:fluxer_app/material_ui.dart';

@immutable
sealed class FluxerPaginationSlot {
  const FluxerPaginationSlot();
}

final class FluxerPaginationPage extends FluxerPaginationSlot {
  const FluxerPaginationPage(this.page);

  final int page;

  @override
  bool operator ==(Object other) =>
      other is FluxerPaginationPage && other.page == page;

  @override
  int get hashCode => page.hashCode;
}

final class FluxerPaginationEllipsis extends FluxerPaginationSlot {
  const FluxerPaginationEllipsis({required this.leading});

  final bool leading;

  @override
  bool operator ==(Object other) =>
      other is FluxerPaginationEllipsis && other.leading == leading;

  @override
  int get hashCode => leading.hashCode;
}
