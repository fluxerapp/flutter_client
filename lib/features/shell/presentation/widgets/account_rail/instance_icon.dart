import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/avatar.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/initial.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/tone.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/icons/fluxer_brand_logo.dart';
import 'package:fluxer_app/material_ui.dart';

class AccountRailInstanceIcon extends StatelessWidget {
  const AccountRailInstanceIcon({
    required this.account,
    required this.tone,
    super.key,
  });

  static const double _kSize = AccountRailAvatar.kSize;
  static const Color _kBrand = Color(0xFF4641D9);

  final StoredAccount account;
  final AccountRailTone tone;

  @override
  Widget build(BuildContext context) {
    final String? url = account.instanceIconUrl;
    final Widget fallback = account.isOfficialInstance
        ? const FluxerBrandLogo(size: _kSize, backgroundColor: _kBrand)
        : AccountRailInitial(
            text: instanceShortName(account.instanceDomain),
            color: tone.text,
            size: _kSize,
          );
    return url == null
        ? fallback
        : FluxerNetworkAvatarImage(
            size: _kSize,
            imageUrl: url,
            borderRadius: BorderRadius.circular(_kSize / 2),
            placeholderColor: tone.avatar,
            errorBuilder: () => fallback,
          );
  }
}
