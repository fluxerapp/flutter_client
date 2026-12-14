enum SearchProviderMode {
  text('{query}'),
  translate('{query}'),
  image('{url}');

  const SearchProviderMode(this.placeholder);

  final String placeholder;
}
