import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/app_button.dart';
import '../widgets/app_card.dart';
import '../widgets/rating_stars.dart';
import '../widgets/section_title.dart';
import 'add_edit_journey_screen.dart';

/// Screen 3: boarding pass style detail page, read from the database.
class JourneyDetailScreen extends StatelessWidget {
  final int journeyId;

  const JourneyDetailScreen({super.key, required this.journeyId});

  Future<void> _confirmDelete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this journey?'),
        content: const Text('It will be removed from your diary for good. This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    await appState.deleteJourney(journeyId);
    messenger.showSnackBar(const SnackBar(content: Text('Journey deleted')));
  }

  Widget _info(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.white70)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final j = appState.journeyById(journeyId);
        if (j == null) {
          // Shown only for a moment while the page closes after a delete.
          return Scaffold(appBar: AppBar(title: const Text('Journey Detail')));
        }
        final unit = appState.settings.unit;
        final flight = j.flightNo.isEmpty ? j.airline : '${j.airline} ${j.flightNo}';

        return Scaffold(
          appBar: AppBar(title: const Text('Journey Detail')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: AppColors.navy, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('BOARDING PASS',
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white70, letterSpacing: 1.5)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(j.fromCode,
                                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                            Text(j.fromCity, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                          ],
                        ),
                        const Expanded(child: Icon(Icons.flight, color: AppColors.orange, size: 32)),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(j.toCode,
                                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                            Text(j.toCity, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(children: [_info('Date', formatDate(j.date)), _info('Flight', flight)]),
                    const SizedBox(height: 12),
                    Row(children: [_info('Distance', formatDistance(j.distanceKm, unit)), _info('Flight time', j.duration)]),
                  ],
                ),
              ),
              if (j.price != null)
                AppCard(
                  margin: const EdgeInsets.only(top: 12),
                  child: Row(
                    children: [
                      const Icon(Icons.payments_outlined),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Ticket: Rs ${formatNumber(j.price!)}  ·  Rs ${j.costPerKm!.toStringAsFixed(0)} per km',
                          style: AppTextStyles.body,
                        ),
                      ),
                    ],
                  ),
                ),
              const SectionTitle('Flight experience'),
              AppCard(
                child: Column(children: [
                  RatingRow(label: 'Seat', value: j.seat),
                  RatingRow(label: 'Crew', value: j.crew),
                  RatingRow(label: 'Comfort', value: j.comfort),
                ]),
              ),
              SectionTitle('Airport experience (${j.toCode})'),
              AppCard(
                child: Column(children: [
                  RatingRow(label: 'Cleanliness', value: j.clean),
                  RatingRow(label: 'Queues', value: j.queues),
                  RatingRow(label: 'Wifi', value: j.wifi),
                  RatingRow(label: 'Food', value: j.food),
                ]),
              ),
              if (j.meal.isNotEmpty) ...[
                const SectionTitle('Food tried'),
                AppCard(
                  child: Row(children: [
                    const Icon(Icons.restaurant),
                    const SizedBox(width: 12),
                    Expanded(child: Text(j.meal, style: AppTextStyles.body)),
                  ]),
                ),
              ],
              const SectionTitle('Photo'),
              Container(
                height: 200,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSpacing.radius),
                  border: Border.all(color: AppColors.border),
                ),
                child: j.photo == null
                    ? const Center(child: Text('No photo added. Tap Edit to add one.', style: AppTextStyles.caption))
                    : Image.memory(j.photo!, fit: BoxFit.cover),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: 'Delete',
                      icon: Icons.delete_outline,
                      variant: AppButtonVariant.outline,
                      onPressed: () => _confirmDelete(context),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppButton(
                      label: 'Edit',
                      icon: Icons.edit_outlined,
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => AddEditJourneyScreen(journey: j)),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
