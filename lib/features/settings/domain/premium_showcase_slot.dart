import 'package:fluxer_app/features/settings/domain/premium_perk.dart';

enum PremiumShowcaseSlot {
  expressions(PremiumPerk.globalExpressions),
  profile(PremiumPerk.animatedProfile),
  stream(PremiumPerk.screenShare),
  upload(PremiumPerk.uploadSize);

  const PremiumShowcaseSlot(this.perk);

  final PremiumPerk perk;
}
