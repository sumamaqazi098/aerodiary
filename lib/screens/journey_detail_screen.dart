import 'package:flutter/material.dart';
import '../models/journey.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/app_button.dart';
import '../widgets/app_card.dart';
import '../widgets/rating_stars.dart';
import '../widgets/section_title.dart';
import 'add_edit_journey_screen.dart';

/// Screen 3: boarding-pass style detail page.
class JourneyDetailScreen extends StatelessWidget {
  final Journey journey;

  const JourneyDetailScreen({super.key, required this.journey});

  Future<void> _confirmDelete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete journey?'),
        content: const Text('This removes the journey from your diary. (Demo only: nothing is deleted yet.)'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Journey deleted (demo only)')),
      );
      Navigator.pop(context);
    }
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
    final j = journey;
    return Scaffold(
      appBar: AppBar(title: const Text('Journey Detail')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.navy,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('BOARDING PASS',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white70, letterSpacing: 1.5)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(j.fromCode, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                        Text(j.fromCity, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                      ],
                    ),
                    const Expanded(child: Icon(Icons.flight, color: AppColors.orange, size: 32)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(j.toCode, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                        Text(j.toCity, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(children: [_info('Date', formatDate(j.date)), _info('Flight', '${j.airline} ${j.flightNo}')]),
                const SizedBox(height: 12),
                Row(children: [_info('Distance', '${formatNumber(j.distanceKm)} km'), _info('Flight time', j.duration)]),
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
            child: Column(
              children: [
                RatingRow(label: 'Seat', value: j.seat),
                RatingRow(label: 'Crew', value: j.crew),
                RatingRow(label: 'Comfort', value: j.comfort),
              ],
            ),
          ),
          SectionTitle('Airport experience (${j.toCode})'),
          AppCard(
            child: Column(
              children: [
                RatingRow(label: 'Cleanliness', value: j.clean),
                RatingRow(label: 'Queues', value: j.queues),
                RatingRow(label: 'Wifi', value: j.wifi),
                RatingRow(label: 'Food', value: j.food),
              ],
            ),
          ),
          const SectionTitle('Food tried'),
          AppCard(
            child: Row(
              children: [
                const Icon(Icons.restaurant),
                const SizedBox(width: 12),
                Expanded(child: Text(j.meal, style: AppTextStyles.body)),
              ],
            ),
          ),
          const SectionTitle('Photo'),
          Container(
            height: 140,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSpacing.radius),
              border: Border.all(color: AppColors.border),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.photo_outlined, size: 40, color: AppColors.mutedText),
                  SizedBox(height: 4),
                  Text('Photo will be added in Assignment 3', style: AppTextStyles.caption),
                ],
              ),
            ),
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
  }
}
