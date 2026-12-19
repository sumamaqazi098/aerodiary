/// User settings. Stored as key and value rows in the `settings` table.
class AppSettings {
  final String homeAirport;
  final String unit; // 'km' or 'mi'
  final int speedKmh;
  final bool showPrice;

  const AppSettings({
    this.homeAirport = 'KHI',
    this.unit = 'km',
    this.speedKmh = 800,
    this.showPrice = true,
  });

  AppSettings copyWith({String? homeAirport, String? unit, int? speedKmh, bool? showPrice}) {
    return AppSettings(
      homeAirport: homeAirport ?? this.homeAirport,
      unit: unit ?? this.unit,
      speedKmh: speedKmh ?? this.speedKmh,
      showPrice: showPrice ?? this.showPrice,
    );
  }
}
