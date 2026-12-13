class Journey {
  final int id;
  final String fromCode;
  final String fromCity;
  final String toCode;
  final String toCity;
  final DateTime date;
  final String airline;
  final String flightNo;
  final int distanceKm;
  final String duration;
  final int seat;
  final int crew;
  final int comfort;
  final int clean;
  final int queues;
  final int wifi;
  final int food;
  final String meal;
  final int? price;

  const Journey({
    required this.id,
    required this.fromCode,
    required this.fromCity,
    required this.toCode,
    required this.toCity,
    required this.date,
    required this.airline,
    required this.flightNo,
    required this.distanceKm,
    required this.duration,
    required this.seat,
    required this.crew,
    required this.comfort,
    required this.clean,
    required this.queues,
    required this.wifi,
    required this.food,
    required this.meal,
    this.price,
  });

  /// Overall rating = average of seat, crew, comfort and airport food.
  double get overall => (seat + crew + comfort + food) / 4;

  double? get costPerKm => price == null ? null : price! / distanceKm;
}
