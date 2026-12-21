import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/initial.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/account_rail/tone.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/material_ui.dart';

class AccountRailPicture extends StatelessWidget {
  const AccountRailPicture({
    required this.account,
    required this.tone,
    required this.size,
    super.key,
  });

  final StoredAccount account;
  final AccountRailTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    final String? url = account.avatarUrl(size: 96);
    final Widget initial = AccountRailInitial(
      text: account.displayName,
      color: tone.text,
      size: size,
    );
    return url == null
        ? initial
        : FluxerNetworkAvatarImage(
            size: size,
            imageUrl: url,
            borderRadius: BorderRadius.circular(size / 2),
            placeholderColor: tone.avatar,
            errorBuilder: () => initial,
          );
  }
}
