import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/premium/plutonium_store_gate.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_dart/export.dart';

final premiumPageInfoProvider = Provider<PremiumPageInfo>((Ref ref) {
  final WellKnownFluxerResponse? response =
      ref.watch(wellKnownProvider).value ??
      ref.watch(activeInstanceProvider).wellKnown;
  return PremiumPageInfo.fromWellKnown(
    response,
    config: ref.watch(instanceRuntimeConfigProvider),
    official: ref.watch(isActiveInstanceOfficialProvider),
    externalSupportVisible: isPremiumExternalSupportVisible(),
  );
});
