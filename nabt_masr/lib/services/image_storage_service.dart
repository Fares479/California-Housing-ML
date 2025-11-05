import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';

class ImageStorageService {
  final ImagePicker _picker = ImagePicker();

  // Pick image from camera
  Future<String?> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );
      
      if (image != null) {
        return await _saveImage(image);
      }
      return null;
    } catch (e) {
      print('Error picking image from camera: $e');
      return null;
    }
  }

  // Pick image from gallery
  Future<String?> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );
      
      if (image != null) {
        return await _saveImage(image);
      }
      return null;
    } catch (e) {
      print('Error picking image from gallery: $e');
      return null;
    }
  }

  // Save image to app directory
  Future<String> _saveImage(XFile image) async {
    try {
      final Directory appDir = await getApplicationDocumentsDirectory();
      final String imagesPath = '${appDir.path}/images';
      
      // Create images directory if it doesn't exist
      final Directory imagesDir = Directory(imagesPath);
      if (!await imagesDir.exists()) {
        await imagesDir.create(recursive: true);
      }
      
      // Generate unique filename
      final String fileName = 'img_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final String filePath = '$imagesPath/$fileName';
      
      // Copy image to app directory
      final File imageFile = File(image.path);
      await imageFile.copy(filePath);
      
      return filePath;
    } catch (e) {
      print('Error saving image: $e');
      rethrow;
    }
  }

  // Get image file
  File? getImageFile(String? path) {
    if (path == null || path.isEmpty) return null;
    
    final file = File(path);
    if (file.existsSync()) {
      return file;
    }
    return null;
  }

  // Delete image
  Future<bool> deleteImage(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      print('Error deleting image: $e');
      return false;
    }
  }

  // Get all images
  Future<List<String>> getAllImages() async {
    try {
      final Directory appDir = await getApplicationDocumentsDirectory();
      final String imagesPath = '${appDir.path}/images';
      final Directory imagesDir = Directory(imagesPath);
      
      if (!await imagesDir.exists()) {
        return [];
      }
      
      final List<FileSystemEntity> files = imagesDir.listSync();
      return files
          .where((file) => file is File)
          .map((file) => file.path)
          .toList();
    } catch (e) {
      print('Error getting all images: $e');
      return [];
    }
  }

  // Clear all images
  Future<void> clearAllImages() async {
    try {
      final Directory appDir = await getApplicationDocumentsDirectory();
      final String imagesPath = '${appDir.path}/images';
      final Directory imagesDir = Directory(imagesPath);
      
      if (await imagesDir.exists()) {
        await imagesDir.delete(recursive: true);
      }
    } catch (e) {
      print('Error clearing all images: $e');
    }
  }
}
