import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/material_ui.dart';

bool composerSlowmodeIndicatorVisible(WidgetRef ref, String channelId) {
  if (channelId.isEmpty) {
    return false;
  }
  final int rateLimit = ref.watch(
    channelByIdProvider(
      channelId,
    ).select((channel) => channel.value?.rateLimitPerUser ?? 0),
  );
  return rateLimit > 0;
}

class ComposerStatusRowScope extends InheritedWidget {
  const ComposerStatusRowScope({
    required this.width,
    required super.child,
    super.key,
  });

  static const double kNarrowWidth = 480;

  final double width;

  static bool isNarrowOf(BuildContext context) {
    final double? width = context
        .dependOnInheritedWidgetOfExactType<ComposerStatusRowScope>()
        ?.width;
    return width != null && width <= kNarrowWidth;
  }

  @override
  bool updateShouldNotify(ComposerStatusRowScope oldWidget) =>
      (width <= kNarrowWidth) != (oldWidget.width <= kNarrowWidth);
}
