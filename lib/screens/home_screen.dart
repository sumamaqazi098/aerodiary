import 'package:flutter/material.dart';

import '../models/filter_options.dart';
import '../models/journey.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/app_text_field.dart';
import '../widgets/empty_state.dart';
import '../widgets/journey_card.dart';
import '../widgets/stat_tile.dart';
import 'add_edit_journey_screen.dart';
import 'filter_sheet.dart';
import 'journey_detail_screen.dart';

/// Screen 1: start screen with the journey list from the database,
/// plus search, filter and sort.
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

  List<Journey> _visible(List<Journey> all) {
    final q = _query.trim().toLowerCase();
    final list = all.where((j) {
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

    switch (_filters.sort) {
      case 'Oldest':
        list.sort((a, b) => a.date.compareTo(b.date));
      case 'Top rated':
        list.sort((a, b) => b.overall.compareTo(a.overall));
      case 'Longest':
        list.sort((a, b) => b.distanceKm.compareTo(a.distanceKm));
      default:
        list.sort((a, b) => b.date.compareTo(a.date));
    }
    return list;
  }

  Future<void> _openFilter(List<Journey> all) async {
    final years = all.map((j) => j.date.year).toSet().toList()..sort((a, b) => b.compareTo(a));
    final result = await showFilterSheet(context, _filters, years);
    if (result != null && mounted) {
      setState(() => _filters = result);
    }
  }

  void _openAdd() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const AddEditJourneyScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final all = appState.journeys;
        final settings = appState.settings;
        final journeys = _visible(all);
        final totalKm = all.fold<int>(0, (sum, j) => sum + j.distanceKm);
        final avg = all.isEmpty ? 0.0 : all.fold<double>(0, (sum, j) => sum + j.overall) / all.length;

        return Scaffold(
          appBar: AppBar(title: const Text('AeroDiary')),
          floatingActionButton: FloatingActionButton(
            onPressed: _openAdd,
            backgroundColor: AppColors.orange,
            foregroundColor: AppColors.text,
            tooltip: 'Add journey',
            child: const Icon(Icons.add),
          ),
          body: all.isEmpty
              ? EmptyState(
                  icon: Icons.flight_takeoff,
                  title: 'No journeys yet',
                  message: 'Tap the + button to log your first flight.',
                  actionLabel: 'Add journey',
                  onAction: _openAdd,
                )
              : Column(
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
                              color: _filters.isDefault ? AppColors.orange : AppColors.navy,
                              borderRadius: BorderRadius.circular(AppSpacing.radius),
                              child: IconButton(
                                onPressed: () => _openFilter(all),
                                tooltip: 'Filter and sort',
                                icon: Icon(Icons.tune,
                                    color: _filters.isDefault ? AppColors.text : Colors.white),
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
                          Expanded(child: StatTile(value: '${all.length}', label: 'Journeys')),
                          const SizedBox(width: 8),
                          Expanded(
                            child: StatTile(
                              value: formatDistance(totalKm, settings.unit).split(' ').first,
                              label: settings.unit == 'mi' ? 'miles flown' : 'km flown',
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: StatTile(value: avg.toStringAsFixed(1), label: 'Avg rating')),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: journeys.isEmpty
                          ? const EmptyState(
                              icon: Icons.search_off,
                              title: 'No journeys found',
                              message: 'Try a different search or reset the filters.',
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                              itemCount: journeys.length,
                              itemBuilder: (context, i) => JourneyCard(
                                journey: journeys[i],
                                unit: settings.unit,
                                showPrice: settings.showPrice,
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => JourneyDetailScreen(journeyId: journeys[i].id!),
                                  ),
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
