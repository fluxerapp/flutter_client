bool resolveStageVideoAllowed({
  required bool? videoEnabled,
  required int speakers,
  required int listeners,
  required int maxVideoUsers,
}) {
  if (videoEnabled != null) {
    return videoEnabled;
  }
  return speakers + listeners <= maxVideoUsers;
}
