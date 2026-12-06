import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/channel_header_search_size.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_field.dart';
import 'package:fluxer_app/features/chat/providers/channel/channel_header_search_provider.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelHeaderSearchToggle extends ConsumerStatefulWidget {
  const ChannelHeaderSearchToggle({
    required this.channelId,
    required this.guildId,
    required this.size,
    this.headerWidth,
    this.dm,
    this.highContrast = false,
    super.key,
  });

  final String channelId;
  final String? guildId;
  final ChannelHeaderSearchSize size;
  final double? headerWidth;
  final DmConversation? dm;
  final bool highContrast;

  @override
  ConsumerState<ChannelHeaderSearchToggle> createState() =>
      _ChannelHeaderSearchToggleState();
}

class _ChannelHeaderSearchToggleState
    extends ConsumerState<ChannelHeaderSearchToggle> {
  static const double _kMediumWidth = 144;
  static const double _kIconSize = 32;
  static const double _kOverlayInset = 128;

  final GlobalKey _fieldKey = GlobalKey();
  final FocusNode _focusNode = FocusNode();
  final LayerLink _layerLink = LayerLink();
  final OverlayPortalController _overlayController = OverlayPortalController();
  bool _expandRequested = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
    _overlayController.show();
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChanged)
      ..dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (!mounted) {
      return;
    }
    setState(() {
      if (!_focusNode.hasFocus) {
        _expandRequested = false;
      }
    });
  }

  void _expand() {
    setState(() => _expandRequested = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _focusNode.requestFocus();
      _expandRequested = false;
    });
  }

  Widget _buildField(double width) {
    return ChannelHeaderSearchField(
      key: _fieldKey,
      channelId: widget.channelId,
      guildId: widget.guildId,
      dm: widget.dm,
      highContrast: widget.highContrast,
      width: width,
      focusNode: _focusNode,
    );
  }

  double get _overlayWidth => math.max(
    0,
    math.min(
      kChannelHeaderSearchFieldWidth,
      (widget.headerWidth ?? kChannelHeaderSearchFieldWidth) - _kOverlayInset,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final bool compact = widget.size == ChannelHeaderSearchSize.icon;
    final bool hasQuery = ref.watch(
      channelHeaderSearchProvider.select(
        (ChannelHeaderSearchState state) =>
            state.isActive || state.displayText.isNotEmpty,
      ),
    );
    final bool expanded =
        compact && (_expandRequested || _focusNode.hasFocus || hasQuery);
    final Alignment anchor = AlignmentDirectional.centerEnd.resolve(
      Directionality.of(context),
    );
    return OverlayPortal(
      controller: _overlayController,
      overlayChildBuilder: (BuildContext overlayContext) {
        if (!compact) {
          return const SizedBox.shrink();
        }
        return CompositedTransformFollower(
          link: _layerLink,
          targetAnchor: anchor,
          followerAnchor: anchor,
          child: Align(
            alignment: anchor,
            child: ExcludeFocus(
              excluding: !expanded,
              child: Offstage(
                offstage: !expanded,
                child: TickerMode(
                  enabled: expanded,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.colors.backgroundSecondaryLighter,
                      borderRadius: context.layout.radiusXl,
                    ),
                    child: _buildField(_overlayWidth),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      child: switch (widget.size) {
        ChannelHeaderSearchSize.full => _buildField(
          kChannelHeaderSearchFieldWidth,
        ),
        ChannelHeaderSearchSize.medium => _buildField(_kMediumWidth),
        ChannelHeaderSearchSize.icon => CompositedTransformTarget(
          link: _layerLink,
          child: SizedBox.square(
            dimension: _kIconSize,
            child: expanded
                ? null
                : ChannelHeaderIconButton(
                    icon: PhosphorIconsBold.magnifyingGlass,
                    label: FluxerLocalizations.of(context).uiSearch,
                    onPressed: _expand,
                  ),
          ),
        ),
      },
    );
  }
}
