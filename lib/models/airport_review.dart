class AirportReview {
  final String code;
  final String city;
  final String country;
  final double overall;
  final double food;
  final double clean;
  final double queues;
  final double wifi;
  final int visits;

  const AirportReview({
    required this.code,
    required this.city,
    required this.country,
    required this.overall,
    required this.food,
    required this.clean,
    required this.queues,
    required this.wifi,
    required this.visits,
  });
}
