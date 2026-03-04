import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

/// CameraService encapsulates all image capture and storage logic.
/// You can use it for both still capture and gallery pick if needed.
class CameraService {
  final ImagePicker _imagePicker = ImagePicker();

  /// Capture image from camera
  Future<File?> captureImage(
      {CameraDevice cameraDevice = CameraDevice.rear}) async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: cameraDevice,
        imageQuality: 90, // You can tune this for quality/performance tradeoff
      );
      if (pickedFile != null) {
        return File(pickedFile.path);
      }
      return null;
    } catch (e) {
      debugPrint('CameraService.captureImage error: $e');
      return null;
    }
  }

  /// Pick image from gallery
  Future<File?> pickImageFromGallery() async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 90,
      );
      if (pickedFile != null) {
        return File(pickedFile.path);
      }
      return null;
    } catch (e) {
      debugPrint('CameraService.pickImageFromGallery error: $e');
      return null;
    }
  }

  /// Save image file to app's document directory (returns new File path)
  Future<File?> saveImageToAppDirectory(File imageFile) async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final fileName =
          DateTime.now().millisecondsSinceEpoch.toString() + ".jpg";
      final savedImage = await imageFile.copy('${appDir.path}/$fileName');
      return savedImage;
    } catch (e) {
      debugPrint('CameraService.saveImageToAppDirectory error: $e');
      return null;
    }
  }

  /// Optional: Remove image file by its path
  Future<void> deleteImage(String imagePath) async {
    try {
      final file = File(imagePath);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      debugPrint('CameraService.deleteImage error: $e');
    }
  }
}
