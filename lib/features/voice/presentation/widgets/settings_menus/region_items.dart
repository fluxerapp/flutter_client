import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/rtc_regions_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

const String kAutomaticVoiceRegionId = 'automatic';

String voiceRegionDisplayName(
  FluxerLocalizations l10n,
  String id,
  String name,
) {
  if (id == kAutomaticVoiceRegionId) {
    return l10n.channelSettingsVoiceRegionAutomatic;
  }
  if (name.isNotEmpty && name != id) {
    return name;
  }
  return id
      .split('-')
      .where((String part) => part.isNotEmpty)
      .map((String part) {
        final String lower = part.toLowerCase();
        if (lower == 'us' || lower == 'eu') {
          return lower.toUpperCase();
        }
        return '${lower[0].toUpperCase()}${lower.substring(1)}';
      })
      .join(' ');
}

String watchVoiceCallRegionLabel(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required String channelId,
}) {
  final String current = _watchCurrentRegion(ref, channelId);
  if (current == kAutomaticVoiceRegionId) {
    return l10n.channelSettingsVoiceRegionAutomatic;
  }
  final RtcRegionResponse? match = _watchRegions(
    ref,
  ).where((RtcRegionResponse r) => r.id == current).firstOrNull;
  return voiceRegionDisplayName(l10n, current, match?.name ?? '');
}

String _watchCurrentRegion(WidgetRef ref, String channelId) =>
    ref.watch(
      activeCallsProvider(
        watchAccountUserId(ref),
      ).select((Map<String, CallState> calls) => calls[channelId]?.region),
    ) ??
    kAutomaticVoiceRegionId;

List<RtcRegionResponse> _watchRegions(WidgetRef ref) =>
    ref.watch(voiceRtcRegionsProvider).value ?? const <RtcRegionResponse>[];

Future<void> _selectRegion(
  WidgetRef ref,
  FluxerLocalizations l10n, {
  required String channelId,
  required String regionId,
}) async {
  final FluxerClient client = ref.read(fluxerClientProvider);
  final Toast toasts = ref.read(toastProvider.notifier);
  try {
    await client.channels.updateCallRegion(
      channelId: channelId,
      body: CallUpdateBodySchema(region: JsonNullable<String>.of(regionId)),
    );
  } on Object catch (error, stackTrace) {
    talker.warning('Failed to update call region', error, stackTrace);
    toasts.show(
      FluxerToast(
        message: l10n.voiceMenuVoiceRegionFailed,
        variant: FluxerToastVariant.danger,
      ),
    );
  }
}

List<Widget> buildVoiceRegionItems(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required String channelId,
}) {
  final String current = _watchCurrentRegion(ref, channelId);
  final List<RtcRegionResponse> regions =
      _watchRegions(ref)
          .where((RtcRegionResponse r) => r.id != kAutomaticVoiceRegionId)
          .toList()
        ..sort(
          (RtcRegionResponse a, RtcRegionResponse b) => voiceRegionDisplayName(
            l10n,
            a.id,
            a.name,
          ).compareTo(voiceRegionDisplayName(l10n, b.id, b.name)),
        );
  Widget option(String id, String label) => FluxerMenuRadioItem(
    label: label,
    isSelected: current == id,
    onPressed: () {
      if (current != id) {
        unawaited(_selectRegion(ref, l10n, channelId: channelId, regionId: id));
      }
    },
  );
  return <Widget>[
    option(kAutomaticVoiceRegionId, l10n.channelSettingsVoiceRegionAutomatic),
    for (final RtcRegionResponse region in regions)
      option(region.id, voiceRegionDisplayName(l10n, region.id, region.name)),
  ];
}

Widget voiceRegionSubmenuItem(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required String channelId,
}) {
  return FluxerMenuSubmenuItem(
    label: l10n.channelSettingsVoiceRegion,
    hint: watchVoiceCallRegionLabel(l10n, ref, channelId: channelId),
    submenuBuilder: (BuildContext _) =>
        buildVoiceRegionItems(l10n, ref, channelId: channelId),
  );
}

Future<void> showVoiceRegionMenu(
  BuildContext context, {
  required String channelId,
  required Offset position,
}) {
  return FluxerActionMenu.showReactive(
    context,
    position: position,
    sheetTitle: FluxerLocalizations.of(context).channelSettingsVoiceRegion,
    builder: (BuildContext menuContext, WidgetRef ref, VoidCallback _) =>
        buildVoiceRegionItems(
          FluxerLocalizations.of(menuContext),
          ref,
          channelId: channelId,
        ),
  );
}
