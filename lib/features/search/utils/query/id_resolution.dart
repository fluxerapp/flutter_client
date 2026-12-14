import 'package:fluxer_app/features/search/domain/parse_context.dart';
import 'package:fluxer_app/features/search/domain/parse_hints.dart';
import 'package:fluxer_app/shared/utils/snowflake_id.dart';

final RegExp _userTagPattern = RegExp(r'^([A-Za-z0-9_]+)#(\d{4})$');
final RegExp _bareUsernamePattern = RegExp(r'^[A-Za-z0-9_]+$');

String? resolveSearchUserId(
  String tag,
  SearchParseHints hints,
  SearchParseContext context,
) {
  final String trimmed = tag.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  if (isProbablySnowflake(trimmed)) {
    return trimmed;
  }
  if (trimmed.toLowerCase() == '@me') {
    return context.currentUserId;
  }
  final String? hinted = hints.usersByTag[trimmed];
  if (hinted != null && hinted.isNotEmpty) {
    return hinted;
  }
  if (!_userTagPattern.hasMatch(trimmed) &&
      !_bareUsernamePattern.hasMatch(trimmed)) {
    return null;
  }
  return context.resolveUserByTag?.call(trimmed);
}

String? resolveSearchChannelId(
  String name,
  SearchParseHints hints,
  SearchParseContext context,
) {
  final String trimmed = name.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  final String? hinted = hints.channelsByName[trimmed];
  if (hinted != null && hinted.isNotEmpty) {
    return hinted;
  }
  return context.resolveChannelByName?.call(trimmed);
}
