import 'package:flutter/foundation.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';

class UserProfileModalCallbacks {
  const UserProfileModalCallbacks({
    required this.onClose,
    required this.onMessage,
    required this.onEditProfile,
    required this.onToggleGlobalProfile,
    required this.onOpenUser,
    required this.onOpenCommunity,
    required this.onOpenGroup,
  });

  final VoidCallback onClose;
  final VoidCallback onMessage;
  final VoidCallback onEditProfile;
  final VoidCallback onToggleGlobalProfile;
  final ValueChanged<String> onOpenUser;
  final ValueChanged<String> onOpenCommunity;
  final ValueChanged<DmConversation> onOpenGroup;
}
