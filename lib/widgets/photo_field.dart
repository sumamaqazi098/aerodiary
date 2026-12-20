import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../services/photo_service.dart';
import '../theme/app_theme.dart';
import 'app_button.dart';

/// Photo preview with Take photo, Gallery and Remove buttons.
/// Shows a friendly message when the camera permission is denied.
class PhotoField extends StatelessWidget {
  final Uint8List? photo;
  final ValueChanged<Uint8List?> onChanged;

  const PhotoField({super.key, required this.photo, required this.onChanged});

  static final PhotoService _service = PhotoService();

  Future<void> _handle(BuildContext context, Future<PhotoResult> Function() action) async {
    final result = await action();
    if (!context.mounted) return;
    switch (result.status) {
      case PhotoStatus.picked:
        onChanged(result.bytes);
      case PhotoStatus.cancelled:
        break;
      case PhotoStatus.permissionDenied:
        _message(context,
            'Camera permission was denied. Allow it in your phone settings, or choose a photo from the gallery.');
      case PhotoStatus.failed:
        _message(context, 'Could not open the camera or gallery. Please try again.');
    }
  }

  void _message(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 180,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radius),
            border: Border.all(color: AppColors.border),
          ),
          child: photo == null
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.photo_outlined, size: 40, color: AppColors.mutedText),
                      SizedBox(height: 4),
                      Text('No photo yet', style: AppTextStyles.caption),
                    ],
                  ),
                )
              : Image.memory(photo!, fit: BoxFit.cover),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Take photo',
                icon: Icons.photo_camera_outlined,
                variant: AppButtonVariant.outline,
                onPressed: () => _handle(context, _service.takePhoto),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppButton(
                label: 'Gallery',
                icon: Icons.photo_library_outlined,
                variant: AppButtonVariant.outline,
                onPressed: () => _handle(context, _service.chooseFromGallery),
              ),
            ),
          ],
        ),
        if (photo != null)
          TextButton.icon(
            onPressed: () => onChanged(null),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Remove photo'),
          ),
      ],
    );
  }
}
