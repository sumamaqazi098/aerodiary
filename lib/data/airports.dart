import '../models/airport.dart';

/// Airports the user can pick from. This list ships with the app, so picking
/// two airports fills in the distance without any internet connection.
const List<Airport> airports = [
  // Pakistan
  Airport('KHI', 'Karachi', 'Pakistan', 24.9065, 67.1608, ['city', 'food']),
  Airport('LHE', 'Lahore', 'Pakistan', 31.5216, 74.4036, ['culture', 'food']),
  Airport('ISB', 'Islamabad', 'Pakistan', 33.5491, 72.8256, ['nature', 'city']),
  Airport('PEW', 'Peshawar', 'Pakistan', 33.9939, 71.5146, ['culture', 'food']),
  Airport('MUX', 'Multan', 'Pakistan', 30.2032, 71.4191, ['culture']),
  Airport('SKT', 'Sialkot', 'Pakistan', 32.5356, 74.3639, ['city']),
  Airport('UET', 'Quetta', 'Pakistan', 30.2514, 66.9378, ['nature']),
  // Middle East
  Airport('DXB', 'Dubai', 'UAE', 25.2532, 55.3657, ['city', 'food']),
  Airport('AUH', 'Abu Dhabi', 'UAE', 24.4330, 54.6511, ['city', 'culture']),
  Airport('SHJ', 'Sharjah', 'UAE', 25.3286, 55.5172, ['city']),
  Airport('DOH', 'Doha', 'Qatar', 25.2731, 51.6081, ['city', 'culture']),
  Airport('JED', 'Jeddah', 'Saudi Arabia', 21.6796, 39.1565, ['culture', 'beach']),
  Airport('MED', 'Madinah', 'Saudi Arabia', 24.5534, 39.7051, ['culture']),
  Airport('RUH', 'Riyadh', 'Saudi Arabia', 24.9576, 46.6988, ['city']),
  Airport('DMM', 'Dammam', 'Saudi Arabia', 26.4712, 49.7979, ['city']),
  Airport('MCT', 'Muscat', 'Oman', 23.5933, 58.2844, ['beach', 'nature']),
  Airport('BAH', 'Manama', 'Bahrain', 26.2708, 50.6336, ['city']),
  Airport('KWI', 'Kuwait City', 'Kuwait', 29.2266, 47.9689, ['city']),
  Airport('IST', 'Istanbul', 'Turkey', 41.2753, 28.7519, ['culture', 'food', 'city']),
  Airport('GYD', 'Baku', 'Azerbaijan', 40.4675, 50.0467, ['city', 'food']),
  Airport('TBS', 'Tbilisi', 'Georgia', 41.6692, 44.9547, ['nature', 'food']),
  // Central and South Asia
  Airport('TAS', 'Tashkent', 'Uzbekistan', 41.2579, 69.2812, ['culture']),
  Airport('ALA', 'Almaty', 'Kazakhstan', 43.3521, 77.0405, ['nature']),
  Airport('DEL', 'Delhi', 'India', 28.5562, 77.1000, ['culture', 'food']),
  Airport('BOM', 'Mumbai', 'India', 19.0896, 72.8656, ['city', 'food']),
  Airport('CMB', 'Colombo', 'Sri Lanka', 7.1808, 79.8841, ['beach', 'nature']),
  Airport('MLE', 'Male', 'Maldives', 4.1918, 73.5291, ['beach']),
  Airport('DAC', 'Dhaka', 'Bangladesh', 23.8433, 90.3978, ['city']),
  Airport('KTM', 'Kathmandu', 'Nepal', 27.6966, 85.3591, ['nature', 'culture']),
  // East and South East Asia
  Airport('SIN', 'Singapore', 'Singapore', 1.3644, 103.9915, ['city', 'food']),
  Airport('KUL', 'Kuala Lumpur', 'Malaysia', 2.7456, 101.7099, ['city', 'food']),
  Airport('BKK', 'Bangkok', 'Thailand', 13.6900, 100.7501, ['food', 'beach']),
  Airport('HKG', 'Hong Kong', 'China', 22.3080, 113.9185, ['city', 'food']),
  Airport('PEK', 'Beijing', 'China', 40.0799, 116.6031, ['culture']),
  Airport('PVG', 'Shanghai', 'China', 31.1443, 121.8083, ['city']),
  Airport('HND', 'Tokyo', 'Japan', 35.5494, 139.7798, ['city', 'culture', 'food']),
  Airport('ICN', 'Seoul', 'South Korea', 37.4602, 126.4407, ['city', 'food']),
  // Europe
  Airport('LHR', 'London', 'United Kingdom', 51.4700, -0.4543, ['city', 'culture']),
  Airport('MAN', 'Manchester', 'United Kingdom', 53.3537, -2.2750, ['city']),
  Airport('CDG', 'Paris', 'France', 49.0097, 2.5479, ['culture', 'food', 'city']),
  Airport('FRA', 'Frankfurt', 'Germany', 50.0379, 8.5622, ['city']),
  Airport('AMS', 'Amsterdam', 'Netherlands', 52.3105, 4.7683, ['city', 'culture']),
  Airport('FCO', 'Rome', 'Italy', 41.8003, 12.2389, ['culture', 'food']),
  Airport('MAD', 'Madrid', 'Spain', 40.4983, -3.5676, ['culture', 'food']),
  Airport('ZRH', 'Zurich', 'Switzerland', 47.4582, 8.5555, ['nature']),
  // Americas
  Airport('JFK', 'New York', 'USA', 40.6413, -73.7781, ['city']),
  Airport('ORD', 'Chicago', 'USA', 41.9742, -87.9073, ['city']),
  Airport('LAX', 'Los Angeles', 'USA', 33.9416, -118.4085, ['city', 'beach']),
  Airport('YYZ', 'Toronto', 'Canada', 43.6777, -79.6248, ['city', 'nature']),
  // Africa and Oceania
  Airport('CAI', 'Cairo', 'Egypt', 30.1219, 31.4056, ['culture']),
  Airport('NBO', 'Nairobi', 'Kenya', -1.3192, 36.9278, ['nature']),
  Airport('JNB', 'Johannesburg', 'South Africa', -26.1392, 28.2460, ['city', 'nature']),
  Airport('SYD', 'Sydney', 'Australia', -33.9399, 151.1753, ['city', 'beach']),
  Airport('MEL', 'Melbourne', 'Australia', -37.6690, 144.8410, ['city', 'food']),
];

final Map<String, Airport> _byCode = {for (final a in airports) a.code: a};

Airport? airportByCode(String code) => _byCode[code.toUpperCase()];

/// Search by code, city or country. An empty query returns every airport.
List<Airport> searchAirports(String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return airports;
  return airports
      .where((a) =>
          a.code.toLowerCase().contains(q) ||
          a.city.toLowerCase().contains(q) ||
          a.country.toLowerCase().contains(q))
      .toList();
}
