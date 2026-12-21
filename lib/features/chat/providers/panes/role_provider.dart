import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/pane_role.dart';

final Provider<ChatPaneRole> chatPaneRoleProvider = Provider<ChatPaneRole>(
  (Ref ref) => ChatPaneRole.main,
);
