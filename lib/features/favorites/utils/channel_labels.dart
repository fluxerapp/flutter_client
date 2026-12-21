import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String toggleFavoriteChannelLabel(
  FluxerLocalizations l10n, {
  required bool favorited,
}) => favorited
    ? l10n.favoritesRemoveFromFavoriteChannels
    : l10n.favoritesAddToFavoriteChannels;
