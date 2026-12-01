import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/audience_row.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/audience_ranges.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageAudienceList extends ConsumerStatefulWidget {
  const VoiceStageAudienceList({
    required this.guildId,
    required this.channelId,
    this.scrollController,
    this.padding = EdgeInsets.zero,
    this.header,
    this.grouped = false,
    this.rowPadding,
    super.key,
  });

  final String guildId;
  final String channelId;
  final ScrollController? scrollController;
  final EdgeInsets padding;
  final Widget? header;
  final bool grouped;
  final EdgeInsetsGeometry? rowPadding;

  static const double rowExtent = 48;
  static const double desktopMaxHeight = 384;

  @override
  ConsumerState<VoiceStageAudienceList> createState() =>
      _VoiceStageAudienceListState();
}

class _VoiceStageAudienceListState
    extends ConsumerState<VoiceStageAudienceList> {
  ScrollController? _ownController;
  late StageAudience _audience;
  StageAudienceRanges _ranges = const <(int, int)>[];

  ScrollController get _controller =>
      widget.scrollController ?? (_ownController ??= ScrollController());

  @override
  void initState() {
    super.initState();
    _audience = ref.read(
      stageAudienceProvider(readAccountUserId(ref)).notifier,
    );
    _controller.addListener(_syncRanges);
    scheduleMicrotask(_syncRanges);
  }

  @override
  void didUpdateWidget(covariant VoiceStageAudienceList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollController != widget.scrollController) {
      (oldWidget.scrollController ?? _ownController)?.removeListener(
        _syncRanges,
      );
      _controller.addListener(_syncRanges);
    }
    if (oldWidget.channelId != widget.channelId ||
        oldWidget.guildId != widget.guildId) {
      _audience.unsubscribe(oldWidget.guildId, oldWidget.channelId);
      _ranges = const <(int, int)>[];
      scheduleMicrotask(_syncRanges);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_syncRanges);
    _ownController?.dispose();
    final StageAudience audience = _audience;
    final String guildId = widget.guildId;
    final String channelId = widget.channelId;
    scheduleMicrotask(() => audience.unsubscribe(guildId, channelId));
    super.dispose();
  }

  void _syncRanges() {
    if (!mounted) {
      return;
    }
    int first = 0;
    int last = 0;
    final ScrollController controller = _controller;
    if (controller.hasClients && controller.positions.length == 1) {
      final ScrollPosition position = controller.position;
      first = (position.pixels / VoiceStageAudienceList.rowExtent).floor();
      last =
          ((position.pixels + position.viewportDimension) /
                  VoiceStageAudienceList.rowExtent)
              .ceil();
    }
    final StageAudienceRanges ranges = buildStageAudienceRanges(first, last);
    if (listEquals(ranges, _ranges)) {
      return;
    }
    _ranges = ranges;
    _audience.subscribe(widget.guildId, widget.channelId, ranges);
  }

  @override
  Widget build(BuildContext context) {
    final StageAudienceList? list = ref.watch(
      stageAudienceListProvider(widget.channelId),
    );
    final int count = list?.count ?? 0;
    final StagePermissions permissions = ref.watch(
      stagePermissionsProvider(widget.channelId),
    );
    final bool live = ref.watch(stageLiveProvider(widget.channelId));
    final String? currentUserId = ref.watch(currentUserIdProvider);
    final StageCommands commands = StageCommands(ref);
    final Widget rows = SliverFixedExtentList.builder(
      itemExtent: VoiceStageAudienceList.rowExtent,
      itemCount: count,
      itemBuilder: (BuildContext context, int index) {
        final StageAudienceEntry? entry = list?.entryAt(index);
        if (entry == null) {
          return VoiceStageAudiencePlaceholderRow(padding: widget.rowPadding);
        }
        return VoiceStageAudienceRow(
          key: ValueKey<String>(entry.userId),
          guildId: widget.guildId,
          channelId: widget.channelId,
          entry: entry,
          permissions: permissions,
          live: live,
          isSelf: entry.userId == currentUserId,
          commands: commands,
          padding: widget.rowPadding,
        );
      },
    );
    final Widget? header = widget.header;
    return CustomScrollView(
      controller: _controller,
      slivers: <Widget>[
        SliverPadding(
          padding: widget.padding,
          sliver: SliverMainAxisGroup(
            slivers: <Widget>[
              if (header != null) SliverToBoxAdapter(child: header),
              if (widget.grouped)
                DecoratedSliver(
                  decoration: BoxDecoration(
                    color: FluxerBottomSheet.cardColorOf(context),
                    borderRadius: context.layout.radiusXxl,
                  ),
                  sliver: rows,
                )
              else
                rows,
            ],
          ),
        ),
      ],
    );
  }
}
