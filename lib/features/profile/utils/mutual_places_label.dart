import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

String mutualPlacesLabel(
  FluxerLocalizations l10n, {
  required int groupCount,
  required int communityCount,
}) {
  if (groupCount > 0 && communityCount > 0) {
    return l10n.userProfileTabMutualPlaces(groupCount + communityCount);
  }
  if (groupCount > 0) {
    return l10n.userProfileTabMutualGroups(groupCount);
  }
  return l10n.userProfileMutualCommunities(communityCount);
}

String mutualPlacesTitle(
  FluxerLocalizations l10n, {
  required int groupCount,
  required int communityCount,
}) {
  if (groupCount > 0 && communityCount > 0) {
    return l10n.userProfileMutualPlacesTitle;
  }
  if (groupCount > 0) {
    return l10n.userProfileMutualGroupsTitle;
  }
  return l10n.userProfileMutualCommunitiesTitle;
}
