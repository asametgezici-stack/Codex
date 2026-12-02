import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';
import 'image_compression_service.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final Uuid _uuid = const Uuid();

  Future<String> uploadMatchPhoto(dynamic file, String userId) async {
    try {
      String fileName = _uuid.v4();
      return await ImageCompressionService.uploadImage(
        file: file,
        storagePath: 'match_profiles/$userId/$fileName.jpg',
        preset: ImageUploadPreset.cover,
        storage: _storage,
      );
    } catch (e) {
      throw Exception("Fotoğraf yükleme hatası: $e");
    }
  }
}
