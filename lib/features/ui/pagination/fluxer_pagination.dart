import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/pagination/fluxer_pagination_circle_button.dart';
import 'package:fluxer_app/features/ui/pagination/fluxer_pagination_page_input.dart';
import 'package:fluxer_app/features/ui/pagination/fluxer_pagination_range.dart';
import 'package:fluxer_app/features/ui/pagination/fluxer_pagination_slot.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FluxerPagination extends StatefulWidget {
  const FluxerPagination({
    required this.currentPage,
    required this.totalPages,
    required this.onPageSelected,
    this.visibleSlots,
    this.enabled = true,
    super.key,
  });

  static const double _kGap = 4;
  static const double _kWideBreakpoint = 640;

  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageSelected;
  final int? visibleSlots;
  final bool enabled;

  @override
  State<FluxerPagination> createState() => _FluxerPaginationState();
}

class _FluxerPaginationState extends State<FluxerPagination> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _inputFocus = FocusNode();
  bool? _activeEllipsisLeading;

  @override
  void initState() {
    super.initState();
    _inputFocus.addListener(_onInputFocusChange);
  }

  @override
  void didUpdateWidget(FluxerPagination oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentPage != widget.currentPage ||
        oldWidget.totalPages != widget.totalPages) {
      _activeEllipsisLeading = null;
      _controller.clear();
    }
  }

  @override
  void dispose() {
    _inputFocus
      ..removeListener(_onInputFocusChange)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onInputFocusChange() {
    if (!_inputFocus.hasFocus && _activeEllipsisLeading != null) {
      setState(() {
        _activeEllipsisLeading = null;
        _controller.clear();
      });
    }
  }

  void _select(int page) {
    if (page != widget.currentPage) {
      widget.onPageSelected(page);
    }
  }

  void _openInput(bool leading) {
    setState(() {
      _activeEllipsisLeading = leading;
      _controller.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _inputFocus.requestFocus();
      }
    });
  }

  void _submit(String value) {
    final int? page = int.tryParse(value.trim());
    setState(() {
      _activeEllipsisLeading = null;
      _controller.clear();
    });
    if (page != null && page >= 1 && page <= widget.totalPages) {
      _select(page);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.totalPages <= 1) {
      return const SizedBox.shrink();
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final List<FluxerPaginationSlot> slots = buildFluxerPaginationRange(
          currentPage: widget.currentPage,
          totalPages: widget.totalPages,
          maxVisible:
              widget.visibleSlots ??
              fluxerPaginationVisibleSlots(MediaQuery.sizeOf(context).width),
        );
        final double fontSize = width >= FluxerPagination._kWideBreakpoint
            ? 14
            : 12;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              for (int index = 0; index < slots.length; index++) ...<Widget>[
                if (index > 0) const SizedBox(width: FluxerPagination._kGap),
                _slot(context, slots[index], fontSize),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _slot(BuildContext context, FluxerPaginationSlot slot, double size) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    switch (slot) {
      case FluxerPaginationPage(:final int page):
        final bool active = page == widget.currentPage;
        return FluxerPaginationCircleButton(
          key: ValueKey<String>('pagination-page-$page'),
          semanticLabel: l10n.uiPaginationGoToPage(page),
          selected: active,
          enabled: widget.enabled,
          background: active
              ? context.colors.brandPrimary
              : context.colors.backgroundTertiary,
          hoverBackground: active
              ? context.colors.brandPrimary
              : context.colors.backgroundModifierHover,
          onTap: () => _select(page),
          child: Text(
            '$page',
            style: context.textStyles.bodySmall.copyWith(
              fontSize: size,
              fontWeight: FontWeight.w500,
              color: active
                  ? context.colors.brandPrimaryFill
                  : context.colors.textPrimary,
            ),
          ),
        );
      case FluxerPaginationEllipsis(:final bool leading):
        if (_activeEllipsisLeading == leading) {
          return FluxerPaginationPageInput(
            key: ValueKey<String>('pagination-input-$leading'),
            controller: _controller,
            focusNode: _inputFocus,
            enabled: widget.enabled,
            hintText: leading ? '1' : '${widget.totalPages}',
            fontSize: size,
            onSubmitted: _submit,
          );
        }
        return FluxerPaginationCircleButton(
          key: ValueKey<String>('pagination-ellipsis-$leading'),
          semanticLabel: l10n.uiPaginationJumpToPage,
          enabled: widget.enabled,
          background: context.colors.backgroundTertiary,
          hoverBackground: context.colors.backgroundModifierHover,
          onTap: () => _openInput(leading),
          child: Text(
            '…',
            style: context.textStyles.bodySmall.copyWith(
              fontSize: 14,
              color: context.colors.textPrimaryMuted,
            ),
          ),
        );
    }
  }
}
