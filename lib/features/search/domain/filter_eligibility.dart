class SearchFilterEligibility {
  const SearchFilterEligibility({
    required this.isInGuildChannel,
    this.hidePersonalInformation = false,
  });

  final bool isInGuildChannel;
  final bool hidePersonalInformation;
}
