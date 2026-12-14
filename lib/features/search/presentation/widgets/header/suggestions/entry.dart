import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/search/domain/suggestion_section.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchSuggestion {
  const HeaderSearchSuggestion({
    required this.section,
    required this.label,
    this.subtitle,
    this.filterKey,
    this.userId,
    this.channelId,
    this.channelType,
    this.avatarImageUrl,
    this.avatarColor,
    this.value,
    this.historyText,
    this.isDefault = false,
  }) : isSectionHeader = false,
       icon = null,
       sectionActionLabel = null,
       onSectionAction = null;

  const HeaderSearchSuggestion.header({
    required this.section,
    required this.label,
    required IconData this.icon,
    this.sectionActionLabel,
    this.onSectionAction,
  }) : isSectionHeader = true,
       subtitle = null,
       filterKey = null,
       userId = null,
       channelId = null,
       channelType = null,
       avatarImageUrl = null,
       avatarColor = null,
       value = null,
       historyText = null,
       isDefault = false;

  final SearchSuggestionSection section;
  final String label;
  final String? subtitle;
  final IconData? icon;
  final String? filterKey;
  final String? userId;
  final String? channelId;
  final ChannelType? channelType;
  final String? avatarImageUrl;
  final int? avatarColor;
  final String? value;
  final String? historyText;
  final bool isSectionHeader;
  final String? sectionActionLabel;
  final VoidCallback? onSectionAction;
  final bool isDefault;

  bool get selectable => !isSectionHeader;
}
