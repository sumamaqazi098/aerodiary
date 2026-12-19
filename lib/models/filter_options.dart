class FilterOptions {
  final int minRating;
  final int? year;
  final String sort;

  const FilterOptions({this.minRating = 0, this.year, this.sort = 'Newest'});

  bool get isDefault => minRating == 0 && year == null && sort == 'Newest';
}
