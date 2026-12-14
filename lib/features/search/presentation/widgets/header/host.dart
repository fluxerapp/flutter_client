import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/material_ui.dart';

abstract interface class HeaderSearchFieldHost {
  BuildContext get context;
  bool get mounted;
  bool get hasFocus;
  bool get suggestionsVisible;
  String get channelId;
  String? get guildId;
  DmConversation? get dm;

  void refresh();
  void showSuggestions();
  void hideSuggestions();
  void unfocus();
}
