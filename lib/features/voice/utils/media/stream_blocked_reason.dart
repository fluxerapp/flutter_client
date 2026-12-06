String? streamBlockedReason({
  required bool isConnected,
  required bool active,
  required bool canStream,
  required bool isStage,
  required String noPermission,
  required String stageBlocked,
}) {
  if (!isConnected || active || canStream) {
    return null;
  }
  return isStage ? stageBlocked : noPermission;
}
