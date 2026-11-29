import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/context_menu/search_provider_menu_items.dart';
import 'package:fluxer_app/features/profile/domain/user_profile_image_kind.dart';
import 'package:fluxer_app/features/settings/domain/search_provider_engine.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

typedef UserProfileImageTask =
    void Function(Future<void> Function(BuildContext host) task);

Future<void> showUserProfileImageMenu(
  BuildContext context,
  WidgetRef ref, {
  required Offset position,
  required String? url,
  required UserProfileImageKind kind,
}) async {
  if (url == null || url.isEmpty) {
    return;
  }
  await FluxerActionMenu.show(
    context,
    position: position,
    builder: (BuildContext menuContext, VoidCallback close) =>
        buildUserProfileImageItems(
          ref: ref,
          l10n: FluxerLocalizations.of(menuContext),
          url: url,
          kind: kind,
          runOnHost: (Future<void> Function(BuildContext host) task) {
            close();
            if (context.mounted) {
              unawaited(task(context));
            }
          },
        ),
  );
}

List<Widget> buildUserProfileImageItems({
  required WidgetRef ref,
  required FluxerLocalizations l10n,
  required String url,
  required UserProfileImageKind kind,
  required UserProfileImageTask runOnHost,
}) {
  final SearchProviderCategoryState engines = ref.read(
    advancedPreferencesProvider.select((s) => s.searchEngines.reverseImage),
  );
  final bool avatar = kind == UserProfileImageKind.avatar;
  return <Widget>[
    FluxerMenuItem(
      label: avatar
          ? l10n.userProfileCopyAvatarUrl
          : l10n.userProfileCopyBannerUrl,
      icon: PhosphorIconsBold.link,
      onPressed: () => runOnHost(
        (BuildContext host) => copyToClipboard(context: host, value: url),
      ),
    ),
    FluxerMenuItem(
      label: avatar ? l10n.userProfileOpenAvatar : l10n.userProfileOpenBanner,
      icon: PhosphorIconsFill.arrowSquareOut,
      onPressed: () =>
          runOnHost((BuildContext host) => handleExternalLinkTap(host, url)),
    ),
    ...buildSearchProviderMenuItems(
      l10n: l10n,
      category: engines,
      defaultLabel: avatar
          ? l10n.userProfileReverseSearchAvatar
          : l10n.userProfileReverseSearchBanner,
      icon: PhosphorIconsBold.magnifyingGlass,
      query: url,
      onOpenUrl: (String searchUrl) => runOnHost(
        (BuildContext host) => handleExternalLinkTap(host, searchUrl),
      ),
    ),
  ];
}
