import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

/// What happened when the user tried to add a photo.
enum PhotoStatus { picked, cancelled, permissionDenied, failed }

class PhotoResult {
  final PhotoStatus status;
  final Uint8List? bytes;

  const PhotoResult(this.status, [this.bytes]);
}

/// The app's one device integration: camera and gallery through image_picker.
/// Every error is caught here and returned as a status, so a denied
/// permission never crashes the app.
class PhotoService {
  final ImagePicker _picker = ImagePicker();

  Future<PhotoResult> takePhoto() => _pick(ImageSource.camera);

  Future<PhotoResult> chooseFromGallery() => _pick(ImageSource.gallery);

  Future<PhotoResult> _pick(ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 70,
      );
      if (file == null) return const PhotoResult(PhotoStatus.cancelled);
      return PhotoResult(PhotoStatus.picked, await file.readAsBytes());
    } on PlatformException catch (e) {
      if (e.code == 'camera_access_denied' || e.code == 'photo_access_denied') {
        return const PhotoResult(PhotoStatus.permissionDenied);
      }
      return const PhotoResult(PhotoStatus.failed);
    } catch (_) {
      return const PhotoResult(PhotoStatus.failed);
    }
  }
}
