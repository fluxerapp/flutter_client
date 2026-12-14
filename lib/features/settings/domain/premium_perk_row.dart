import 'package:flutter/widgets.dart';
import 'package:fluxer_app/features/settings/domain/premium_perk.dart';

@immutable
class PremiumPerkRow {
  const PremiumPerkRow({
    required this.perk,
    required this.icon,
    required this.label,
    this.free,
    this.premium,
  });

  final PremiumPerk perk;
  final IconData icon;
  final String label;
  final String? free;
  final String? premium;

  bool get numeric => premium != null;
}
