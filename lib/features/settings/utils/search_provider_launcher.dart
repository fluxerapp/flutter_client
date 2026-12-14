import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/media/fluxer_media_cdn.dart';
import 'package:fluxer_app/features/chat/utils/media/attachment_url_refresh.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/mode.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/search_provider/picker_modal.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';

Future<void> launchSearchProvider(
  BuildContext context, {
  required SearchProviderMode mode,
  required String query,
  String? engineId,
  bool? useRootNavigator,
}) async {
  final String trimmed = query.trim();
  if (trimmed.isEmpty) {
    return;
  }
  final ProviderContainer container = ProviderScope.containerOf(
    context,
    listen: false,
  );
  SearchProviderCategoryState category() => container
      .read(advancedPreferencesProvider)
      .searchEngines
      .categoryFor(mode);
  final String? resolved =
      engineId ??
      category().defaultEngine?.id ??
      await showSearchProviderPickerModal(context, mode: mode);
  if (resolved == null || !context.mounted) {
    return;
  }
  String value = trimmed;
  if (mode == SearchProviderMode.image &&
      attachmentUrlMayNeedRefresh(value, DateTime.now())) {
    value = await refreshAttachmentUrl(
      api: container.read(fluxerClientProvider).messages,
      url: value,
      mediaEndpoint: fluxerMediaCdn,
    );
    if (!context.mounted) {
      return;
    }
  }
  final String? url = category().buildSearchUrl(resolved, value);
  if (url == null || url.isEmpty) {
    return;
  }
  await handleExternalLinkTap(context, url, useRootNavigator: useRootNavigator);
}
