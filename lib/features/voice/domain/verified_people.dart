typedef VerifiedKeys = Map<String, List<String>>;

extension VerifiedPeopleKeys on VerifiedKeys {
  bool isVerified(String userId, String fingerprint) =>
      this[userId]?.contains(fingerprint) ?? false;
}
