import 'package:fluxer_app/core/router/route_names.dart';

final RegExp _snowflakePattern = RegExp(r'^[0-9]{1,20}$');

final RegExp _querySeparatorPattern = RegExp('[?#]');

bool _isSnowflake(String value) => _snowflakePattern.hasMatch(value);

String? handoffPathForLocation(String location) {
  final String path = location.split(_querySeparatorPattern).first;
  if (path == RoutePaths.notificationsPath || path == RoutePaths.youPath) {
    return path;
  }
  final List<String> segments = path
      .split('/')
      .where((String segment) => segment.isNotEmpty)
      .toList(growable: false);
  if (segments.length < 2 || segments.first != 'channels') {
    return null;
  }
  final String scope = segments[1];
  final String? channelId = segments.length >= 3 ? segments[2] : null;
  switch (scope) {
    case '@me':
      if (channelId != null && _isSnowflake(channelId)) {
        return RoutePaths.dmChannel(channelId);
      }
      return RoutePaths.me;
    case '@favorites':
      if (channelId != null && _isSnowflake(channelId)) {
        return RoutePaths.favoritesChannel(channelId);
      }
      return RoutePaths.favoritesBase;
    case '@explore' || '@discover':
      return RoutePaths.discover;
  }
  if (!_isSnowflake(scope)) {
    return null;
  }
  if (channelId != null && _isSnowflake(channelId)) {
    return RoutePaths.guildChannel(scope, channelId);
  }
  return RoutePaths.guild(scope);
}

String? handoffPathFor({
  required String location,
  required String? shellLocation,
}) {
  return handoffPathForLocation(location) ??
      (shellLocation == null ? null : handoffPathForLocation(shellLocation));
}
