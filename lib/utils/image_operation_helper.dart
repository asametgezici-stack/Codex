import 'package:flutter/foundation.dart'; // For kIsWeb
import 'package:universal_io/io.dart' as io;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ImageOperationHelper {
  final ImagePicker _picker = ImagePicker();

  Future<dynamic> pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery, maxWidth: 800);
    if (pickedFile == null) return null;
    return kIsWeb ? pickedFile : io.File(pickedFile.path);
  }

  Future<dynamic> pickAndCropImage({
    required BuildContext context,
    required bool isProfile,
  }) async {
    try {
      final pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 95,
      );
      if (pickedFile == null) return null;

      final l10n = AppLocalizations.of(context)!;
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedFile.path,
        maxWidth: isProfile ? 1080 : 1920,
        maxHeight: isProfile ? 1080 : 1080,
        compressQuality: 95,
        compressFormat: ImageCompressFormat.jpg,
        aspectRatio: isProfile
            ? const CropAspectRatio(ratioX: 1, ratioY: 1)
            : const CropAspectRatio(ratioX: 16, ratioY: 9),
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: isProfile ? l10n.changeProfilePhoto : l10n.changeCoverPhoto,
            toolbarColor: Colors.black,
            toolbarWidgetColor: Colors.white,
            lockAspectRatio: true,
          ),
          IOSUiSettings(
            title: isProfile ? l10n.changeProfilePhoto : l10n.changeCoverPhoto,
            aspectRatioLockEnabled: true,
          ),
          WebUiSettings(
            context: context,
            presentStyle: WebPresentStyle.dialog,
            size: const CropperSize(width: 520, height: 520),
          ),
        ],
      );

      if (croppedFile == null) return null;
      return kIsWeb ? croppedFile : io.File(croppedFile.path);
    } catch (e) {
      debugPrint("Image Operation Error: $e");
      return null;
    }
  }

  Future<String?> uploadImage({
    required dynamic imageFile,
    required String folderName,
  }) async {
    try {
      final fileName = "${DateTime.now().millisecondsSinceEpoch}.jpg";
      final ref = FirebaseStorage.instance.ref().child(folderName).child(fileName);
      
      if (kIsWeb) {
        // use putData or putBlob for web
        if (imageFile is XFile) {
          await ref.putData(await imageFile.readAsBytes(), SettableMetadata(contentType: 'image/jpeg'));
        } else if (imageFile is CroppedFile) {
          await ref.putData(await imageFile.readAsBytes(), SettableMetadata(contentType: 'image/jpeg'));
        }
      } else {
        await ref.putFile(imageFile as io.File);
      }
      
      return await ref.getDownloadURL();
    } catch (e) {
      debugPrint("Upload Error: $e");
      return null;
    }
  }
}
