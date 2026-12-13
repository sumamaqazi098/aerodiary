import 'package:flutter/material.dart';
import '../models/filter_options.dart';
import '../theme/app_theme.dart';
import '../widgets/app_button.dart';
import '../widgets/section_title.dart';

/// Screen 7: filter bottom sheet that opens over Home.
Future<FilterOptions?> showFilterSheet(BuildContext context, FilterOptions current) {
  return showModalBottomSheet<FilterOptions>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => _FilterSheet(initial: current),
  );
}

class _FilterSheet extends StatefulWidget {
  final FilterOptions initial;

  const _FilterSheet({required this.initial});

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late int _minRating;
  late int? _year;
  late String _sort;

  @override
  void initState() {
    super.initState();
    _minRating = widget.initial.minRating;
    _year = widget.initial.year;
    _sort = widget.initial.sort;
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      selectedColor: AppColors.orange,
      backgroundColor: Colors.white,
      labelStyle: const TextStyle(color: AppColors.text, fontWeight: FontWeight.w600),
      onSelected: (_) => onTap(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Filter journeys', style: AppTextStyles.heading),
            const SectionTitle('Minimum rating'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _chip('Any', _minRating == 0, () => setState(() => _minRating = 0)),
                _chip('3+ stars', _minRating == 3, () => setState(() => _minRating = 3)),
                _chip('4+ stars', _minRating == 4, () => setState(() => _minRating = 4)),
                _chip('5 stars', _minRating == 5, () => setState(() => _minRating = 5)),
              ],
            ),
            const SectionTitle('Year'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _chip('Any', _year == null, () => setState(() => _year = null)),
                _chip('2026', _year == 2026, () => setState(() => _year = 2026)),
                _chip('2025', _year == 2025, () => setState(() => _year = 2025)),
              ],
            ),
            const SectionTitle('Sort by'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _chip('Newest', _sort == 'Newest', () => setState(() => _sort = 'Newest')),
                _chip('Oldest', _sort == 'Oldest', () => setState(() => _sort = 'Oldest')),
                _chip('Top rated', _sort == 'Top rated', () => setState(() => _sort = 'Top rated')),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Reset',
                    variant: AppButtonVariant.outline,
                    onPressed: () => Navigator.pop(context, const FilterOptions()),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    label: 'Apply',
                    onPressed: () => Navigator.pop(
                      context,
                      FilterOptions(minRating: _minRating, year: _year, sort: _sort),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
