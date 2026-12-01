import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/gifts/domain/recipient.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/material_ui.dart';

class GiftRecipientRow extends StatelessWidget {
  const GiftRecipientRow({
    required this.recipient,
    required this.onTap,
    super.key,
  });

  static const double _kAvatarSize = 32;

  final GiftRecipient recipient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    return Material(
      color: Colors.transparent,
      borderRadius: layout.radiusMd,
      child: InkWell(
        onTap: onTap,
        borderRadius: layout.radiusMd,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: layout.s3,
            vertical: layout.s2,
          ),
          child: Row(
            children: <Widget>[
              FluxerAvatar.userPresence(
                userId: recipient.id,
                imageUrl: recipient.avatarUrl,
                fallbackText: recipient.name,
                avatarColor: recipient.avatarColor,
                size: _kAvatarSize,
                showStatus: false,
              ),
              SizedBox(width: layout.s3),
              Expanded(
                child: Text(
                  recipient.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.username.copyWith(
                    fontSize: 15,
                    height: 18 / 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
