import 'dart:io';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart';

/// Result model for video processing operations
class VideoProcessingResult {
  final bool success;
  final String? outputPath;
  final String? errorMessage;
  final Duration? duration;

  VideoProcessingResult({
    required this.success,
    this.outputPath,
    this.errorMessage,
    this.duration,
  });
}

/// Service to handle video transcoding and optimizations using FFmpeg.
/// Specialized in converting AV1 to H.264 for device compatibility.
class VideoProcessingService {
  
  /// Transcodes a video file to H.264 (MP4).
  /// Perfect for fixing AV1 compatibility issues on emulators and older devices.
  Future<VideoProcessingResult> convertToH264({
    required String inputPath,
    String? outputPath,
    bool optimizeForWeb = true,
  }) async {
    try {
      final file = File(inputPath);
      if (!await file.exists()) {
        return VideoProcessingResult(
          success: false,
          errorMessage: "Girdi dosyası bulunamadı: $inputPath",
        );
      }

      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/converted_${DateTime.now().millisecondsSinceEpoch}.mp4';

      // FFmpeg command parts:
      // -i: input file
      // -c:v libx264: video codec H.264
      // -preset superfast: faster encoding
      // -crf 23: standard quality (lower is better, 18-28 is typical)
      // -c:a aac: audio codec AAC
      // -movflags +faststart: optimize for streaming/web
      
      String command = '-i "$inputPath" -c:v libx264 -preset superfast -crf 23 -c:a aac -b:a 128k';
      
      if (optimizeForWeb) {
        command += ' -movflags +faststart';
      }
      
      command += ' "$output"';

      debugPrint("🎬 [VideoProcessingService] Running FFmpeg: $command");
      
      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        debugPrint("✅ [VideoProcessingService] Conversion success: $output");
        return VideoProcessingResult(
          success: true,
          outputPath: output,
        );
      } else if (ReturnCode.isCancel(returnCode)) {
        debugPrint("🟠 [VideoProcessingService] Conversion cancelled");
        return VideoProcessingResult(
          success: false,
          errorMessage: "İşlem iptal edildi.",
        );
      } else {
        final logs = await session.getLogsAsString();
        final failStackTrace = await session.getFailStackTrace();
        debugPrint("🔴 [VideoProcessingService] Conversion failed: $logs");
        return VideoProcessingResult(
          success: false,
          errorMessage: "Hata: $logs\n$failStackTrace",
        );
      }
    } catch (e) {
      debugPrint("🔴 [VideoProcessingService] Exception: $e");
      return VideoProcessingResult(
        success: false,
        errorMessage: e.toString(),
      );
    }
  }

  /// Cancels all active FFmpeg operations
  Future<void> cancelAll() async {
    await FFmpegKit.cancel();
  }

  /// Extracts the duration of a video file
  Future<Duration?> getVideoDuration(String filePath) async {
    try {
      final session = await FFmpegKit.execute('-i "$filePath"');
      final output = await session.getOutput();
      
      if (output == null) return null;

      final durationMatch = RegExp(r'Duration: (\d{2}):(\d{2}):(\d{2})\.(\d{2})')
          .firstMatch(output);
          
      if (durationMatch != null) {
        final hours = int.parse(durationMatch.group(1)!);
        final minutes = int.parse(durationMatch.group(2)!);
        final seconds = int.parse(durationMatch.group(3)!);
        final ms = int.parse(durationMatch.group(4)!) * 10;
        
        return Duration(
          hours: hours,
          minutes: minutes,
          seconds: seconds,
          milliseconds: ms,
        );
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
