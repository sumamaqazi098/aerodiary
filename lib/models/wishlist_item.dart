/// A place the user wants to fly to. Maps to one row of the `wishlist` table.
class WishlistItem {
  final String airportCode;
  final DateTime addedAt;

  const WishlistItem({required this.airportCode, required this.addedAt});

  Map<String, Object?> toMap() => {
        'airport_code': airportCode,
        'added_at': addedAt.toIso8601String(),
      };

  factory WishlistItem.fromMap(Map<String, Object?> m) => WishlistItem(
        airportCode: m['airport_code'] as String,
        addedAt: DateTime.parse(m['added_at'] as String),
      );
}
