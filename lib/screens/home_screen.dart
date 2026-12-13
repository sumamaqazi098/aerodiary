import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/filter_options.dart';
import '../models/journey.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/app_text_field.dart';
import '../widgets/empty_state.dart';
import '../widgets/journey_card.dart';
import '../widgets/stat_tile.dart';
import 'add_edit_journey_screen.dart';
import 'filter_sheet.dart';
import 'journey_detail_screen.dart';

/// Screen 1: start screen with the journey list, search and filter.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  FilterOptions _filters = const FilterOptions();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Journey> get _visible {
    final q = _query.trim().toLowerCase();
    final list = dummyJourneys.where((j) {
      final matchesText = q.isEmpty ||
          j.fromCode.toLowerCase().contains(q) ||
          j.toCode.toLowerCase().contains(q) ||
          j.fromCity.toLowerCase().contains(q) ||
          j.toCity.toLowerCase().contains(q) ||
          j.airline.toLowerCase().contains(q);
      final matchesRating = j.overall >= _filters.minRating;
      final matchesYear = _filters.year == null || j.date.year == _filters.year;
      return matchesText && matchesRating && matchesYear;
    }).toList();

    if (_filters.sort == 'Oldest') {
      list.sort((a, b) => a.date.compareTo(b.date));
    } else if (_filters.sort == 'Top rated') {
      list.sort((a, b) => b.overall.compareTo(a.overall));
    } else {
      list.sort((a, b) => b.date.compareTo(a.date));
    }
    return list;
  }

  Future<void> _openFilter() async {
    final result = await showFilterSheet(context, _filters);
    if (result != null && mounted) {
      setState(() => _filters = result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final journeys = _visible;
    final totalKm = dummyJourneys.fold<int>(0, (sum, j) => sum + j.distanceKm);
    final avg = dummyJourneys.fold<double>(0, (sum, j) => sum + j.overall) / dummyJourneys.length;

    return Scaffold(
      appBar: AppBar(title: const Text('AeroDiary')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditJourneyScreen()),
        ),
        backgroundColor: AppColors.orange,
        foregroundColor: AppColors.text,
        tooltip: 'Add journey',
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _searchController,
                    hint: 'Search airport or airline',
                    icon: Icons.search,
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 56,
                  height: 56,
                  child: Material(
                    color: AppColors.orange,
                    borderRadius: BorderRadius.circular(AppSpacing.radius),
                    child: IconButton(
                      onPressed: _openFilter,
                      tooltip: 'Filter',
                      icon: const Icon(Icons.tune, color: AppColors.text),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(child: StatTile(value: '${dummyJourneys.length}', label: 'Journeys')),
                const SizedBox(width: 8),
                Expanded(child: StatTile(value: formatNumber(totalKm), label: 'km flown')),
                const SizedBox(width: 8),
                Expanded(child: StatTile(value: avg.toStringAsFixed(1), label: 'Avg rating')),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: journeys.isEmpty
                ? const EmptyState(
                    icon: Icons.flight_takeoff,
                    title: 'No journeys found',
                    message: 'Try a different search or reset the filters.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                    itemCount: journeys.length,
                    itemBuilder: (context, i) => JourneyCard(
                      journey: journeys[i],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => JourneyDetailScreen(journey: journeys[i])),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
