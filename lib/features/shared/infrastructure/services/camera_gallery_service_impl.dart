import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';

// Asume que este es tu CameraGalleryService abstracto base
abstract class CameraGalleryServiceMain {
  Future<String?> selectPhoto();
  Future<String?> takePhoto();
  Future<String?> selectVideo();
}

class CameraGalleryServiceImpl extends CameraGalleryServiceMain {
  final ImagePicker _picker = ImagePicker();

  @override
  Future<String?> selectPhoto() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      preferredCameraDevice: CameraDevice.rear,
    );
    return photo?.path;
  }

  Future<String?> selectPhotoProfile(BuildContext context) async {
    final ImageSource? source = await _showSelectionDialog(context);
    if (source == null) return null;

    if (!await _requestPermission(source)) return null;

    final XFile? photo = await _picker.pickImage(
      source: source,
      imageQuality: 80,
      preferredCameraDevice: CameraDevice.rear,
    );
    return photo?.path;
  }

  Future<ImageSource?> _showSelectionDialog(BuildContext context) async {
    return showDialog<ImageSource>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text("¿De dónde quieres tomar la foto?"),
        actions: <Widget>[
          TextButton(
            child: const Text("Cámara"),
            onPressed: () => Navigator.pop(context, ImageSource.camera),
          ),
          TextButton(
            child: const Text("Galería"),
            onPressed: () => Navigator.pop(context, ImageSource.gallery),
          ),
        ],
      ),
    );
  }

  Future<bool> _requestPermission(ImageSource source) async {
    PermissionStatus status;
    if (source == ImageSource.camera) {
      status = await Permission.camera.request();
    } else {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        status = await Permission.storage.request();
      } else {
        status = await Permission.photos.request();
      }
    }
    return status.isGranted;
  }

  @override
  Future<String?> takePhoto() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
      preferredCameraDevice: CameraDevice.rear,
    );
    return photo?.path;
  }

  @override
  Future<String?> selectVideo() async {
    final XFile? video = await _picker.pickVideo(
      source: ImageSource.gallery,
      preferredCameraDevice: CameraDevice.rear,
    );
    return video?.path;
  }
}
