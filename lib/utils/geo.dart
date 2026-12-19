import 'dart:math';

import '../models/airport.dart';

/// Great circle distance between two airports in kilometres (haversine formula).
int distanceKm(Airport a, Airport b) {
  const earthRadiusKm = 6371.0;
  double rad(double deg) => deg * pi / 180;
  final dLat = rad(b.lat - a.lat);
  final dLon = rad(b.lon - a.lon);
  final h = sin(dLat / 2) * sin(dLat / 2) +
      cos(rad(a.lat)) * cos(rad(b.lat)) * sin(dLon / 2) * sin(dLon / 2);
  return (2 * earthRadiusKm * asin(sqrt(h))).round();
}

/// Estimated flight time in minutes: cruise time plus 30 minutes for taxi,
/// take off and landing. The speed comes from Settings.
int estimateMinutes(int km, int speedKmh) {
  if (speedKmh <= 0) return 0;
  return (km / speedKmh * 60).round() + 30;
}
