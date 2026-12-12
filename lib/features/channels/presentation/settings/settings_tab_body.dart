import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/domain/channel_settings_tab.dart';
import 'package:fluxer_app/features/channels/presentation/settings/tabs/invites_widget.dart';
import 'package:fluxer_app/features/channels/presentation/settings/tabs/overview_widget.dart';
import 'package:fluxer_app/features/channels/presentation/settings/tabs/permissions_settings_widget.dart';
import 'package:fluxer_app/features/channels/presentation/settings/tabs/webhooks_widget.dart';
import 'package:fluxer_app/features/forum/presentation/settings/overview_settings.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSettingsTabBody extends StatelessWidget {
  const ChannelSettingsTabBody({
    required this.channel,
    required this.tab,
    required this.permissions,
    this.scrollController,
    super.key,
  });

  final Channel channel;
  final ChannelSettingsTab tab;
  final int permissions;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return switch (tab) {
      ChannelSettingsTab.overview when channel.isThreadOnly =>
        ForumOverviewSettings(
          forum: channel,
          permissions: permissions,
          scrollController: scrollController,
        ),
      ChannelSettingsTab.overview => ChannelOverviewWidget(
        channel: channel,
        permissions: permissions,
        scrollController: scrollController,
      ),
      ChannelSettingsTab.permissions => ChannelPermissionsSettingsWidget(
        channel: channel,
        permissions: permissions,
        scrollController: scrollController,
      ),
      ChannelSettingsTab.invites => ChannelInvitesWidget(
        channel: channel,
        permissions: permissions,
        scrollController: scrollController,
      ),
      ChannelSettingsTab.webhooks => ChannelWebhooksWidget(
        channel: channel,
        permissions: permissions,
        scrollController: scrollController,
      ),
    };
  }
}
