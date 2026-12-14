import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_info.dart';
import 'package:fluxer_app/features/settings/domain/premium_page_palette.dart';
import 'package:fluxer_app/features/settings/providers/commerce/premium_page_info_provider.dart';

final premiumPagePaletteProvider = Provider<PremiumPagePalette>((Ref ref) {
  final PremiumPageInfo info = ref.watch(premiumPageInfoProvider);
  return info.selfHosted
      ? PremiumPagePalette.fromHex(info.premiumPageColor)
      : PremiumPagePalette.standard;
});
