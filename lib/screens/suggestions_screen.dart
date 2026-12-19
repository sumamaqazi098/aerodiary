import 'package:flutter/material.dart';

import '../data/airports.dart';
import '../models/suggestion.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/insights.dart';
import '../widgets/app_button.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';
import 'add_edit_journey_screen.dart';

/// Screen 5: next trip suggestions from the user's best rated trips,
/// and a wishlist that is saved in the database.
class SuggestionsScreen extends StatelessWidget {
  const SuggestionsScreen({super.key});

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(text, style: AppTextStyles.caption),
    );
  }

  Widget _suggestedTab(BuildContext context) {
    final list = nextTripSuggestions(appState.journeys, appState.settings.homeAirport);
    if (list.isEmpty) {
      return const EmptyState(
        icon: Icons.explore_outlined,
        title: 'No suggestions yet',
        message: 'Rate a trip 4 stars or more and we will suggest similar places you have not been to.',
      );
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: Text('Based on your highest rated trips', style: AppTextStyles.caption),
        ),
        for (final Suggestion s in list)
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('${s.city} (${s.code}), ${s.country}',
                          style: AppTextStyles.title.copyWith(fontSize: 17)),
                    ),
                    _tag(s.tag),
                  ],
                ),
                const SizedBox(height: 8),
                Text(s.reason, style: AppTextStyles.body),
                const SizedBox(height: 12),
                AppButton(
                  label: appState.inWishlist(s.code) ? 'Saved to wishlist' : 'Save to wishlist',
                  icon: appState.inWishlist(s.code) ? Icons.check : Icons.bookmark_add_outlined,
                  variant: appState.inWishlist(s.code) ? AppButtonVariant.outline : AppButtonVariant.accent,
                  onPressed: () => appState.toggleWishlist(s.code),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _wishlistTab(BuildContext context) {
    final items = appState.wishlist;
    if (items.isEmpty) {
      return const EmptyState(
        icon: Icons.bookmark_border,
        title: 'Your wishlist is empty',
        message: 'Save a suggestion and it will show up here.',
      );
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final w in items)
          Builder(builder: (context) {
            final a = airportByCode(w.airportCode);
            return AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          a == null ? w.airportCode : '${a.city} (${a.code}), ${a.country}',
                          style: AppTextStyles.title.copyWith(fontSize: 17),
                        ),
                      ),
                      IconButton(
                        onPressed: () => appState.toggleWishlist(w.airportCode),
                        tooltip: 'Remove from wishlist',
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  AppButton(
                    label: 'I flew here',
                    icon: Icons.flight_land,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => AddEditJourneyScreen(prefillTo: w.airportCode)),
                    ),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Next Trip Suggestions'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: AppColors.orange,
            tabs: [Tab(text: 'Suggested'), Tab(text: 'My Wishlist')],
          ),
        ),
        body: ListenableBuilder(
          listenable: appState,
          builder: (context, _) => TabBarView(children: [_suggestedTab(context), _wishlistTab(context)]),
        ),
      ),
    );
  }
}
