class FilterOptions {
  final int minRating;
  final int? year;
  final String sort;

  const FilterOptions({this.minRating = 0, this.year, this.sort = 'Newest'});
}
