import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/suggestion.dart';
import '../theme/app_theme.dart';
import '../widgets/app_button.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';
import 'add_edit_journey_screen.dart';

/// Screen 5: next trip suggestions with a Suggested tab and a Wishlist tab.
class SuggestionsScreen extends StatefulWidget {
  const SuggestionsScreen({super.key});

  @override
  State<SuggestionsScreen> createState() => _SuggestionsScreenState();
}

class _SuggestionsScreenState extends State<SuggestionsScreen> {
  final Set<String> _saved = {...initialWishlist};

  void _toggle(String code) {
    setState(() {
      if (_saved.contains(code)) {
        _saved.remove(code);
      } else {
        _saved.add(code);
      }
    });
  }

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

  Widget _suggestedTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: Text('Based on your highest-rated trips', style: AppTextStyles.caption),
        ),
        for (final Suggestion s in dummySuggestions)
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
                  label: _saved.contains(s.code) ? 'Saved to wishlist' : 'Save to wishlist',
                  icon: _saved.contains(s.code) ? Icons.check : Icons.bookmark_add_outlined,
                  variant: _saved.contains(s.code) ? AppButtonVariant.outline : AppButtonVariant.accent,
                  onPressed: () => _toggle(s.code),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _wishlistTab() {
    final items = dummySuggestions.where((s) => _saved.contains(s.code)).toList();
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
        for (final Suggestion s in items)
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
                    IconButton(
                      onPressed: () => _toggle(s.code),
                      tooltip: 'Remove from wishlist',
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ],
                ),
                Text(s.reason, style: AppTextStyles.body),
                const SizedBox(height: 12),
                AppButton(
                  label: 'Mark as visited',
                  icon: Icons.flight_land,
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AddEditJourneyScreen(prefillTo: s.code)),
                  ),
                ),
              ],
            ),
          ),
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
        body: TabBarView(children: [_suggestedTab(), _wishlistTab()]),
      ),
    );
  }
}
