import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum AppButtonVariant { primary, accent, outline }

/// Shared button: navy (primary), orange (accent) or outlined. Always 48 dp tall.
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSpacing.radius));
    const size = Size(64, AppSpacing.minTouch);
    final text = Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold));

    if (variant == AppButtonVariant.outline) {
      final style = OutlinedButton.styleFrom(
        minimumSize: size,
        foregroundColor: AppColors.navy,
        side: const BorderSide(color: AppColors.navy),
        shape: shape,
      );
      if (icon == null) {
        return OutlinedButton(onPressed: onPressed, style: style, child: text);
      }
      return OutlinedButton.icon(onPressed: onPressed, style: style, icon: Icon(icon), label: text);
    }

    final accent = variant == AppButtonVariant.accent;
    final style = ElevatedButton.styleFrom(
      minimumSize: size,
      backgroundColor: accent ? AppColors.orange : AppColors.navy,
      foregroundColor: accent ? AppColors.text : Colors.white,
      elevation: 0,
      shape: shape,
    );
    if (icon == null) {
      return ElevatedButton(onPressed: onPressed, style: style, child: text);
    }
    return ElevatedButton.icon(onPressed: onPressed, style: style, icon: Icon(icon), label: text);
  }
}
