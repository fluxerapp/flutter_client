import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/chat_content.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/mature_content/presentation/widgets/channel_gate.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/location_tab_description.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/focus_outline.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/header.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tab_info_provider.dart';
import 'package:fluxer_app/features/shell/utils/location_tab_labels.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class SplitConversationPane extends ConsumerWidget {
  const SplitConversationPane({
    required this.tab,
    required this.channelId,
    required this.outlined,
    super.key,
  });

  final LocationTab tab;
  final String channelId;
  final bool outlined;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final ProviderContainer side = ref.read(chatPanesProvider.notifier).side;
    final LocationTabDescription description = ref.watch(
      locationTabDescriptionProvider(tab.route),
    );
    final String label = locationTabLabel(
      description,
      l10n,
      productName: ref.watch(
        instanceRuntimeConfigProvider.select((config) => config.productName),
      ),
    );
    final AsyncValue<bool> gate = ref.watch(
      shouldShowMatureContentGateProvider(channelId),
    );
    final Widget body = switch (gate.value) {
      true => MatureContentChannelGate(
        channelId: channelId,
        channelType: description is LocationTabChannelDescription
            ? description.type
            : null,
      ),
      false => ChannelChatContent(
        key: ValueKey<String>(channelId),
        channelId: channelId,
        targetMessageId: extractMessageId(Uri.parse(tab.route).path),
        showTopBar: false,
        showCallPanels: false,
      ),
      null => const SizedBox.shrink(),
    };
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.tabsSplitPane(label),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.backgroundSecondaryLighter,
          border: BorderDirectional(
            start: BorderSide(color: context.colors.userAreaDividerColor),
          ),
        ),
        child: UncontrolledProviderScope(
          container: side,
          child: Stack(
            children: <Widget>[
              Column(
                children: <Widget>[
                  SplitPaneHeader(
                    tabId: tab.id,
                    description: description,
                    label: label,
                  ),
                  Expanded(child: body),
                ],
              ),
              if (outlined) const Positioned.fill(child: SplitFocusOutline()),
            ],
          ),
        ),
      ),
    );
  }
}
