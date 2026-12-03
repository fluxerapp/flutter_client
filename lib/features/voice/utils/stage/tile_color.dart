import 'package:fluxer_app/core/media/fluxer_media_url.dart';

int? stageTileColor({
  required String userId,
  required int? avatarColor,
  required String? avatar,
  required int? accentColor,
}) {
  if (avatarColor != null) {
    return avatarColor;
  }
  if (avatar == null || avatar.isEmpty) {
    return FluxerMediaUrl.defaultAvatarPrimaryColor(userId);
  }
  return accentColor;
}
