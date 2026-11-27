import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart'; // For XFile
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final Uuid _uuid = const Uuid();

  Future<String> uploadMatchPhoto(dynamic file, String userId) async {
    try {
      String fileName = _uuid.v4();
      Reference ref = _storage.ref().child('match_profiles/$userId/$fileName.jpg');
      
      if (kIsWeb) {
        final bytes = await (file as XFile).readAsBytes();
        await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
      } else {
        await ref.putFile(file as File);
      }
      return await ref.getDownloadURL();
    } catch (e) {
      throw Exception("Fotoğraf yükleme hatası: $e");
    }
  }
}
