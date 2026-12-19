import 'dart:typed_data';

import '../data/airports.dart';
import '../utils/format.dart';

/// One flight the user took. Maps to one row of the `journeys` table.
class Journey {
  final int? id;
  final String fromCode;
  final String toCode;
  final DateTime date;
  final String airline;
  final String flightNo;
  final int distanceKm;
  final int durationMin;
  final int seat;
  final int crew;
  final int comfort;
  final int clean;
  final int queues;
  final int wifi;
  final int food;
  final String meal;
  final int? price;
  final Uint8List? photo;
  final DateTime createdAt;

  const Journey({
    this.id,
    required this.fromCode,
    required this.toCode,
    required this.date,
    required this.airline,
    this.flightNo = '',
    required this.distanceKm,
    required this.durationMin,
    required this.seat,
    required this.crew,
    required this.comfort,
    required this.clean,
    required this.queues,
    required this.wifi,
    required this.food,
    this.meal = '',
    this.price,
    this.photo,
    required this.createdAt,
  });

  String get fromCity => airportByCode(fromCode)?.city ?? fromCode;
  String get toCity => airportByCode(toCode)?.city ?? toCode;
  String get duration => formatDuration(durationMin);

  /// Overall rating = average of seat, crew, comfort and airport food.
  double get overall => (seat + crew + comfort + food) / 4;

  double? get costPerKm => (price == null || distanceKm == 0) ? null : price! / distanceKm;

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'from_code': fromCode,
        'to_code': toCode,
        'travel_date': toDbDate(date),
        'airline': airline,
        'flight_no': flightNo,
        'distance_km': distanceKm,
        'duration_min': durationMin,
        'seat': seat,
        'crew': crew,
        'comfort': comfort,
        'clean': clean,
        'queues': queues,
        'wifi': wifi,
        'food': food,
        'meal': meal,
        'price': price,
        'photo': photo,
        'created_at': createdAt.toIso8601String(),
      };

  factory Journey.fromMap(Map<String, Object?> m) => Journey(
        id: m['id'] as int,
        fromCode: m['from_code'] as String,
        toCode: m['to_code'] as String,
        date: DateTime.parse(m['travel_date'] as String),
        airline: m['airline'] as String,
        flightNo: (m['flight_no'] as String?) ?? '',
        distanceKm: m['distance_km'] as int,
        durationMin: m['duration_min'] as int,
        seat: m['seat'] as int,
        crew: m['crew'] as int,
        comfort: m['comfort'] as int,
        clean: m['clean'] as int,
        queues: m['queues'] as int,
        wifi: m['wifi'] as int,
        food: m['food'] as int,
        meal: (m['meal'] as String?) ?? '',
        price: m['price'] as int?,
        photo: m['photo'] as Uint8List?,
        createdAt: DateTime.parse(m['created_at'] as String),
      );
}
