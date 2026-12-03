import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/gifts/providers/gift_inventory_provider.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/commerce/open_user_billing_settings.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> openGiftInventoryAt(
  BuildContext context,
  WidgetRef ref,
  String? shareCode,
) {
  ref.read(giftInventoryFocusProvider.notifier).shareCode = shareCode;
  return openUserBillingSettings(context, UserSettingsSection.giftsAndCodes);
}
