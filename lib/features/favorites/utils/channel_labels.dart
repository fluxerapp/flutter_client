import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String favoriteChannelsLabel(
  FluxerLocalizations l10n, {
  required bool favoritesEnabled,
}) => favoritesEnabled ? l10n.favoritesChannelsTitle : l10n.favoritesTitle;

String toggleFavoriteChannelLabel(
  FluxerLocalizations l10n, {
  required bool favorited,
  required bool favoritesEnabled,
}) => switch ((favoritesEnabled, favorited)) {
  (true, true) => l10n.favoritesRemoveFromFavoriteChannels,
  (true, false) => l10n.favoritesAddToFavoriteChannels,
  (false, true) => l10n.favoritesRemoveFromFavorites,
  (false, false) => l10n.favoritesAddToFavorites,
};
