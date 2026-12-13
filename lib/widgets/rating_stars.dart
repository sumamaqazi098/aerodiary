import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Read-only row of 5 stars.
class RatingStars extends StatelessWidget {
  final num rating;
  final double size;

  const RatingStars({super.key, required this.rating, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
        (i) => Icon(i < rating.round() ? Icons.star : Icons.star_border, color: AppColors.orange, size: size),
      ),
    );
  }
}

/// Label on the left, stars on the right.
class RatingRow extends StatelessWidget {
  final String label;
  final num value;

  const RatingRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppTextStyles.body)),
          RatingStars(rating: value),
        ],
      ),
    );
  }
}

/// Tappable stars for forms. Every star is a 48 x 48 dp touch target.
class RatingInput extends StatelessWidget {
  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  const RatingInput({super.key, required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.text)),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            5,
            (i) => IconButton(
              onPressed: () => onChanged(i + 1),
              tooltip: '${i + 1} stars',
              icon: Icon(i < value ? Icons.star : Icons.star_border, color: AppColors.orange, size: 28),
            ),
          ),
        ),
      ],
    );
  }
}
