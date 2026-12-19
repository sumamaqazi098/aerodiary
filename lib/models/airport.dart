class Airport {
  final String code;
  final String city;
  final String country;
  final double lat;
  final double lon;

  /// Trip styles used by the next trip suggestions (city, beach, culture, nature, food).
  final List<String> tags;

  const Airport(this.code, this.city, this.country, this.lat, this.lon, this.tags);

  String get label => '$code · $city';
}
