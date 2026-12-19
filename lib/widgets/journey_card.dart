import 'package:flutter/material.dart';

import '../models/journey.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import 'app_card.dart';

/// One row in the journey list on Home.
class JourneyCard extends StatelessWidget {
  final Journey journey;
  final String unit;
  final bool showPrice;
  final VoidCallback? onTap;

  const JourneyCard({
    super.key,
    required this.journey,
    this.unit = 'km',
    this.showPrice = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (journey.photo != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(journey.photo!, width: 56, height: 56, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${journey.fromCode} → ${journey.toCode}',
                    style: AppTextStyles.title.copyWith(fontSize: 18)),
                const SizedBox(height: 4),
                Text('${formatDate(journey.date)} · ${journey.airline}',
                    style: AppTextStyles.body, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text('${formatDistance(journey.distanceKm, unit)} · ${journey.duration}',
                    style: AppTextStyles.caption),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: AppColors.orange, size: 20),
                  const SizedBox(width: 4),
                  Text(journey.overall.toStringAsFixed(1), style: AppTextStyles.title),
                ],
              ),
              if (showPrice && journey.price != null)
                Text('Rs ${formatNumber(journey.price!)}', style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}
