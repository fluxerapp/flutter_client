sealed class GiftClaimStatus {
  const GiftClaimStatus();
}

class GiftClaimable extends GiftClaimStatus {
  const GiftClaimable();
}

class GiftSentByViewer extends GiftClaimStatus {
  const GiftSentByViewer();
}

class GiftClaimBlocked extends GiftClaimStatus {
  const GiftClaimBlocked({
    required this.reason,
    required this.short,
    required this.expired,
  });

  final String reason;
  final String short;
  final bool expired;
}
