import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart' show compute, debugPrint;
import 'package:image/image.dart' as img;
import 'package:image_cropper/image_cropper.dart' show CroppedFile;
import 'package:image_picker/image_picker.dart' show XFile;

enum ImageUploadPreset {
  avatar,
  cover,
  banner,
  post,
}

class _CompressParams {
  final Uint8List bytes;
  final int maxDimension;
  final int initialQuality;
  final int targetMaxBytes;

  const _CompressParams({
    required this.bytes,
    required this.maxDimension,
    required this.initialQuality,
    required this.targetMaxBytes,
  });
}

class _CompressedPayload {
  final Uint8List bytes;
  final String contentType;

  const _CompressedPayload({
    required this.bytes,
    required this.contentType,
  });
}

_CompressedPayload _compressInIsolate(_CompressParams params) {
  // Preserve animated GIFs untouched if detected by header.
  if (params.bytes.length >= 6 &&
      params.bytes[0] == 0x47 &&
      params.bytes[1] == 0x49 &&
      params.bytes[2] == 0x46) {
    final decodedGif = img.decodeGif(params.bytes);
    if (decodedGif != null && decodedGif.numFrames > 1) {
      return _CompressedPayload(bytes: params.bytes, contentType: 'image/gif');
    }
  }

  final decoded = img.decodeImage(params.bytes);
  if (decoded == null) {
    return _CompressedPayload(bytes: params.bytes, contentType: 'image/jpeg');
  }

  final oriented = img.bakeOrientation(decoded);
  final int longestSide =
      oriented.width > oriented.height ? oriented.width : oriented.height;

  final img.Image resized;
  if (longestSide > params.maxDimension) {
    if (oriented.width >= oriented.height) {
      resized = img.copyResize(
        oriented,
        width: params.maxDimension,
        interpolation: img.Interpolation.linear,
      );
    } else {
      resized = img.copyResize(
        oriented,
        height: params.maxDimension,
        interpolation: img.Interpolation.linear,
      );
    }
  } else {
    resized = oriented;
  }

  final qualities = <int>{
    params.initialQuality,
    76,
    68,
    58,
  }.where((q) => q <= params.initialQuality).toList()
    ..sort((a, b) => b.compareTo(a));

  Uint8List output = Uint8List.fromList(
    img.encodeJpg(resized, quality: qualities.first),
  );
  for (final q in qualities.skip(1)) {
    if (output.length <= params.targetMaxBytes) break;
    output = Uint8List.fromList(img.encodeJpg(resized, quality: q));
  }

  return _CompressedPayload(bytes: output, contentType: 'image/jpeg');
}

/// Shared client-side image compression and Firebase Storage upload pipeline.
class ImageCompressionService {
  static _CompressParams _buildParams(
    Uint8List bytes,
    ImageUploadPreset preset,
  ) {
    switch (preset) {
      case ImageUploadPreset.avatar:
        return _CompressParams(
          bytes: bytes,
          maxDimension: 512,
          initialQuality: 84,
          targetMaxBytes: 110 * 1024,
        );
      case ImageUploadPreset.cover:
        return _CompressParams(
          bytes: bytes,
          maxDimension: 1080,
          initialQuality: 84,
          targetMaxBytes: 185 * 1024,
        );
      case ImageUploadPreset.banner:
        return _CompressParams(
          bytes: bytes,
          maxDimension: 1280,
          initialQuality: 82,
          targetMaxBytes: 220 * 1024,
        );
      case ImageUploadPreset.post:
        return _CompressParams(
          bytes: bytes,
          maxDimension: 1200,
          initialQuality: 82,
          targetMaxBytes: 220 * 1024,
        );
    }
  }

  static Future<Uint8List> _extractBytes(dynamic source) async {
    if (source is Uint8List) return source;
    if (source is List<int>) return Uint8List.fromList(source);
    if (source is XFile) return await source.readAsBytes();
    if (source is CroppedFile) return await source.readAsBytes();
    final dynamic dyn = source;
    final dynamic result = await dyn.readAsBytes();
    if (result is Uint8List) return result;
    if (result is List<int>) return Uint8List.fromList(result);
    throw ArgumentError('Unsupported image source: ${source.runtimeType}');
  }

  static Future<({Uint8List bytes, String contentType})> compressImage(
    dynamic source, {
    ImageUploadPreset preset = ImageUploadPreset.cover,
  }) async {
    final rawBytes = await _extractBytes(source);
    try {
      final compressed = await compute(
        _compressInIsolate,
        _buildParams(rawBytes, preset),
      );
      return (bytes: compressed.bytes, contentType: compressed.contentType);
    } catch (e) {
      debugPrint('Image compression fallback to raw bytes: $e');
      return (bytes: rawBytes, contentType: 'image/jpeg');
    }
  }

  static Future<String> uploadImage({
    required dynamic file,
    required String storagePath,
    ImageUploadPreset preset = ImageUploadPreset.cover,
    FirebaseStorage? storage,
  }) async {
    final compressed = await compressImage(file, preset: preset);
    final ref = (storage ?? FirebaseStorage.instance).ref().child(storagePath);
    await ref.putData(
      compressed.bytes,
      SettableMetadata(
        contentType: compressed.contentType,
        cacheControl: 'public, max-age=31536000',
      ),
    );
    return await ref.getDownloadURL();
  }
}
