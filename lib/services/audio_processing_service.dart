import 'dart:io';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/return_code.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit_config.dart';
import 'package:path_provider/path_provider.dart';

/// Audio processing result model
class AudioProcessingResult {
  final bool success;
  final String? outputPath;
  final String? errorMessage;
  final Duration? duration;

  AudioProcessingResult({
    required this.success,
    this.outputPath,
    this.errorMessage,
    this.duration,
  });
}

/// Advanced Audio Processing Service using FFmpeg
/// Provides professional audio processing capabilities for podcast recording
class AudioProcessingService {
  
  /// Dispose resources
  void dispose() {
    // Cancel any ongoing FFmpeg operations
    FFmpegKit.cancel();
  }

  // ==================== AUDIO TRIMMING ====================

  /// Trim audio using FFmpeg
  Future<AudioProcessingResult> trimAudio({
    required String inputPath,
    required Duration startTime,
    required Duration endTime,
    String? outputPath,
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/trimmed_${DateTime.now().millisecondsSinceEpoch}.m4a';

      final startSeconds = startTime.inMilliseconds / 1000;
      final durationSeconds = (endTime - startTime).inMilliseconds / 1000;

      // FFmpeg command for trimming
      final command = '-i "$inputPath" -ss $startSeconds -t $durationSeconds -c copy "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(
          success: true,
          outputPath: output,
          duration: endTime - startTime,
        );
      } else {
        final logs = await session.getLogsAsString();
        return AudioProcessingResult(
          success: false,
          errorMessage: 'FFmpeg error: $logs',
        );
      }
    } catch (e) {
      return AudioProcessingResult(
        success: false,
        errorMessage: e.toString(),
      );
    }
  }

  // ==================== CUT REGIONS (REMOVE PARTS) ====================

  /// Remove multiple regions from audio file
  /// cutRegions: List of (startMs, endMs) tuples to remove
  Future<AudioProcessingResult> cutRegions({
    required String inputPath,
    required List<(int startMs, int endMs)> cutRegions,
    String? outputPath,
  }) async {
    try {
      if (cutRegions.isEmpty) {
        return AudioProcessingResult(
          success: true,
          outputPath: inputPath,
        );
      }

      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/cut_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // Build FFmpeg filter for cutting multiple regions
      // Using select filter to keep only non-cut regions
      final sortedRegions = List<(int, int)>.from(cutRegions)
        ..sort((a, b) => a.$1.compareTo(b.$1));

      // Build the select expression
      final selectParts = <String>[];
      int lastEnd = 0;

      for (final region in sortedRegions) {
        final startSec = region.$1 / 1000;
        
        if (lastEnd < region.$1) {
          // Keep region before cut
          selectParts.add('between(t,${lastEnd / 1000},$startSec)');
        }
        lastEnd = region.$2;
      }
      
      // Add final region (after last cut)
      selectParts.add('gte(t,${lastEnd / 1000})');

      final selectExpr = selectParts.join('+');
      
      // FFmpeg command with select filter
      final command = '-i "$inputPath" -af "aselect=\'$selectExpr\',asetpts=N/SR/TB" "$output"';
      
      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(
          success: true,
          outputPath: output,
        );
      } else {
        final logs = await session.getLogsAsString();
        return AudioProcessingResult(
          success: false,
          errorMessage: 'FFmpeg cut error: $logs',
        );
      }
    } catch (e) {
      return AudioProcessingResult(
        success: false,
        errorMessage: e.toString(),
      );
    }
  }

  // ==================== NOISE REDUCTION ====================

  /// Apply noise reduction using FFmpeg filters (afftdn - FFT Denoiser)
  Future<AudioProcessingResult> reduceNoise({
    required String inputPath,
    String? outputPath,
    double noiseFloor = -30, // dB (lower = more aggressive)
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/denoised_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // FFmpeg noise reduction using afftdn (FFT Denoiser) filter
      // nf: noise floor in dB (default -25)
      // nt: noise type (w=white, v=vinyl, s=shellac, c=custom)
      // nr: noise reduction in dB
      final command = '-i "$inputPath" -af "afftdn=nf=$noiseFloor:nt=w:nr=12" "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(
          success: true,
          outputPath: output,
        );
      } else {
        final logs = await session.getLogsAsString();
        return AudioProcessingResult(
          success: false,
          errorMessage: 'FFmpeg noise reduction error: $logs',
        );
      }
    } catch (e) {
      return AudioProcessingResult(
        success: false,
        errorMessage: e.toString(),
      );
    }
  }

  // ==================== AUDIO CLEANING ====================

  /// Apply comprehensive audio cleaning
  /// - High-pass filter (remove rumble)
  /// - Noise gate (reduce background noise)
  /// - Compressor (normalize volume)
  /// - Limiter (prevent clipping)
  Future<AudioProcessingResult> cleanAudio({
    required String inputPath,
    String? outputPath,
    bool removeRumble = true,
    bool applyNoiseGate = true,
    bool applyCompressor = true,
    bool applyLimiter = true,
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/cleaned_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // Build filter chain
      final filters = <String>[];
      
      // High-pass filter at 80Hz to remove rumble
      if (removeRumble) {
        filters.add('highpass=f=80');
      }
      
      // Noise gate - removes quiet passages
      if (applyNoiseGate) {
        filters.add('agate=threshold=0.01:attack=0.5:release=50');
      }
      
      // Dynamic range compression
      if (applyCompressor) {
        filters.add('acompressor=threshold=0.5:ratio=4:attack=5:release=50');
      }
      
      // Limiter to prevent clipping
      if (applyLimiter) {
        filters.add('alimiter=limit=0.95:attack=5:release=50');
      }

      if (filters.isEmpty) {
        // No processing needed
        return AudioProcessingResult(
          success: true,
          outputPath: inputPath,
        );
      }

      final filterChain = filters.join(',');
      final command = '-i "$inputPath" -af "$filterChain" "$output"';
      
      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(
          success: true,
          outputPath: output,
        );
      } else {
        final logs = await session.getLogsAsString();
        return AudioProcessingResult(
          success: false,
          errorMessage: 'FFmpeg clean error: $logs',
        );
      }
    } catch (e) {
      return AudioProcessingResult(
        success: false,
        errorMessage: e.toString(),
      );
    }
  }

  // ==================== AUDIO EFFECTS ====================

  /// Add reverb effect using aecho filter
  Future<AudioProcessingResult> addReverb({
    required String inputPath,
    String? outputPath,
    double roomSize = 0.5, // 0.0 to 1.0
    double wetLevel = 0.3, // 0.0 to 1.0
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/reverb_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // Using aecho filter for reverb-like effect
      final delay = (roomSize * 100 + 50).toInt(); // 50-150ms delay
      final decay = (0.3 + wetLevel * 0.4); // 0.3-0.7 decay
      
      final command = '-i "$inputPath" -af "aecho=0.8:$wetLevel:$delay:$decay" "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(success: true, outputPath: output);
      } else {
        return AudioProcessingResult(success: false, errorMessage: 'Reverb failed');
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  /// Normalize audio volume to target LUFS
  Future<AudioProcessingResult> normalizeVolume({
    required String inputPath,
    String? outputPath,
    double targetLoudness = -16.0, // LUFS (podcast standard)
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/normalized_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // loudnorm filter for EBU R128 normalization
      final command = '-i "$inputPath" -af "loudnorm=I=$targetLoudness:TP=-1.5:LRA=11" "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(success: true, outputPath: output);
      } else {
        return AudioProcessingResult(success: false, errorMessage: 'Normalize failed');
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  /// Concatenate multiple audio files
  Future<AudioProcessingResult> concatenateAudioFiles({
    required List<String> inputPaths,
    String? outputPath,
  }) async {
    if (inputPaths.isEmpty) {
      return AudioProcessingResult(success: false, errorMessage: 'No input files');
    }
    
    if (inputPaths.length == 1) {
      return AudioProcessingResult(success: true, outputPath: inputPaths.first);
    }

    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/concat_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // Create a temporary list file for concat demuxer
      final listFile = File('${dir.path}/concat_list.txt');
      final listContent = inputPaths.map((p) => "file '$p'").join('\n');
      await listFile.writeAsString(listContent);

      final command = '-f concat -safe 0 -i "${listFile.path}" -c copy "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      // Clean up list file
      if (await listFile.exists()) {
        await listFile.delete();
      }

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(success: true, outputPath: output);
      } else {
        return AudioProcessingResult(success: false, errorMessage: 'Concat failed');
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  /// Convert audio format
  Future<AudioProcessingResult> convertFormat({
    required String inputPath,
    required String outputFormat, // e.g., 'mp3', 'm4a', 'wav'
    String? outputPath,
    int? bitrate, // kbps
    int? sampleRate, // Hz
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/converted_${DateTime.now().millisecondsSinceEpoch}.$outputFormat';

      var command = '-i "$inputPath"';
      
      if (bitrate != null) {
        command += ' -b:a ${bitrate}k';
      }
      
      if (sampleRate != null) {
        command += ' -ar $sampleRate';
      }
      
      command += ' "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(success: true, outputPath: output);
      } else {
        return AudioProcessingResult(success: false, errorMessage: 'Convert failed');
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  /// Remove echo from audio
  Future<AudioProcessingResult> removeEcho({
    required String inputPath,
    String? outputPath,
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/noecho_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // Use highpass and lowpass filters to reduce echo
      final command = '-i "$inputPath" -af "highpass=f=100,lowpass=f=8000,afftdn=nf=-20" "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(success: true, outputPath: output);
      } else {
        return AudioProcessingResult(success: false, errorMessage: 'Echo removal failed');
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  // ==================== UTILITIES ====================

  /// Get audio duration
  Future<Duration?> getAudioDuration(String filePath) async {
    try {
      final session = await FFmpegKit.execute(
        '-i "$filePath" -f null -'
      );
      
      final output = await session.getOutput();
      
      // Parse duration from FFmpeg output
      final durationMatch = RegExp(r'Duration: (\d{2}):(\d{2}):(\d{2})\.(\d{2})')
          .firstMatch(output ?? '');
          
      if (durationMatch != null) {
        final hours = int.parse(durationMatch.group(1)!);
        final minutes = int.parse(durationMatch.group(2)!);
        final seconds = int.parse(durationMatch.group(3)!);
        final milliseconds = int.parse(durationMatch.group(4)!) * 10;
        
        return Duration(
          hours: hours,
          minutes: minutes,
          seconds: seconds,
          milliseconds: milliseconds,
        );
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Get audio info (format, sample rate, channels, etc.)
  Future<Map<String, dynamic>?> getAudioInfo(String filePath) async {
    try {
      final session = await FFmpegKit.execute(
        '-i "$filePath" -f null -'
      );
      
      final output = await session.getOutput() ?? '';
      
      final info = <String, dynamic>{};
      
      // Duration
      final durationMatch = RegExp(r'Duration: (\d{2}:\d{2}:\d{2}\.\d{2})')
          .firstMatch(output);
      if (durationMatch != null) {
        info['duration'] = durationMatch.group(1);
      }
      
      // Bitrate
      final bitrateMatch = RegExp(r'bitrate: (\d+) kb/s').firstMatch(output);
      if (bitrateMatch != null) {
        info['bitrate'] = int.parse(bitrateMatch.group(1)!);
      }
      
      // Sample rate
      final sampleMatch = RegExp(r'(\d+) Hz').firstMatch(output);
      if (sampleMatch != null) {
        info['sampleRate'] = int.parse(sampleMatch.group(1)!);
      }
      
      // Channels
      if (output.contains('stereo')) {
        info['channels'] = 2;
      } else if (output.contains('mono')) {
        info['channels'] = 1;
      }
      
      return info;
    } catch (e) {
      return null;
    }
  }

  // ==================== NEW: EQUALIZER & MIXING ====================

  /// Adjust bass and treble using FFmpeg equalizer
  /// bass: -10 to +10 dB, treble: -10 to +10 dB
  Future<AudioProcessingResult> adjustBassAndTreble({
    required String inputPath,
    String? outputPath,
    double bass = 0, // -10 to +10
    double treble = 0, // -10 to +10
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/eq_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // Bass: boost/cut frequencies below 300Hz
      // Treble: boost/cut frequencies above 3000Hz
      final bassGain = bass.clamp(-10.0, 10.0);
      final trebleGain = treble.clamp(-10.0, 10.0);
      
      final command = '-i "$inputPath" -af "equalizer=f=100:t=h:w=200:g=$bassGain,equalizer=f=4000:t=h:w=2000:g=$trebleGain" "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(success: true, outputPath: output);
      } else {
        final logs = await session.getLogsAsString();
        return AudioProcessingResult(success: false, errorMessage: 'EQ error: $logs');
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  /// Mix voice recording with background music
  /// voiceVolume: 0.0-1.0, musicVolume: 0.0-1.0
  Future<AudioProcessingResult> mixWithBackgroundMusic({
    required String voicePath,
    required String musicPath,
    String? outputPath,
    double voiceVolume = 1.0,
    double musicVolume = 0.3,
    bool loopMusic = true,
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/mixed_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // Get voice duration to limit mix length
      final voiceDuration = await getAudioDuration(voicePath);
      final durationSeconds = voiceDuration?.inSeconds ?? 300;

      // Build FFmpeg command for mixing two audio sources
      // -shortest ensures output is as long as the shortest input (voice)
      String command;
      if (loopMusic) {
        command = '-stream_loop -1 -i "$musicPath" -i "$voicePath" '
            '-filter_complex "[0:a]volume=$musicVolume[music];[1:a]volume=$voiceVolume[voice];[music][voice]amix=inputs=2:duration=shortest[out]" '
            '-map "[out]" -t $durationSeconds "$output"';
      } else {
        command = '-i "$voicePath" -i "$musicPath" '
            '-filter_complex "[0:a]volume=$voiceVolume[voice];[1:a]volume=$musicVolume[music];[voice][music]amix=inputs=2:duration=first[out]" '
            '-map "[out]" "$output"';
      }

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(success: true, outputPath: output);
      } else {
        final logs = await session.getLogsAsString();
        return AudioProcessingResult(success: false, errorMessage: 'Mix error: $logs');
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  /// Adjust audio pitch without changing speed
  /// pitchMultiplier: 0.5 (lower) to 2.0 (higher), 1.0 = no change
  Future<AudioProcessingResult> adjustPitch({
    required String inputPath,
    String? outputPath,
    double pitchMultiplier = 1.0,
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/pitch_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // Use asetrate and atempo to change pitch without speed change
      // First change sample rate (changes pitch), then use atempo to fix speed
      final pitch = pitchMultiplier.clamp(0.5, 2.0);
      final tempoCorrection = 1.0 / pitch;
      
      final command = '-i "$inputPath" -af "asetrate=44100*$pitch,aresample=44100,atempo=$tempoCorrection" "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(success: true, outputPath: output);
      } else {
        return AudioProcessingResult(success: false, errorMessage: 'Pitch adjust failed');
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  /// Add fade in and/or fade out effects
  /// fadeInDuration: seconds for fade in (0 = no fade in)
  /// fadeOutDuration: seconds for fade out (0 = no fade out)
  Future<AudioProcessingResult> addFadeEffects({
    required String inputPath,
    String? outputPath,
    double fadeInDuration = 0,
    double fadeOutDuration = 0,
  }) async {
    try {
      if (fadeInDuration <= 0 && fadeOutDuration <= 0) {
        return AudioProcessingResult(success: true, outputPath: inputPath);
      }

      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/fade_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // Get audio duration for fade out calculation
      final duration = await getAudioDuration(inputPath);
      final totalSeconds = duration?.inSeconds.toDouble() ?? 60;

      final filters = <String>[];
      
      if (fadeInDuration > 0) {
        filters.add('afade=t=in:st=0:d=$fadeInDuration');
      }
      
      if (fadeOutDuration > 0) {
        final fadeOutStart = totalSeconds - fadeOutDuration;
        filters.add('afade=t=out:st=$fadeOutStart:d=$fadeOutDuration');
      }

      final filterChain = filters.join(',');
      final command = '-i "$inputPath" -af "$filterChain" "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(success: true, outputPath: output);
      } else {
        return AudioProcessingResult(success: false, errorMessage: 'Fade effect failed');
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  /// Apply bass boost effect
  Future<AudioProcessingResult> applyBassBoost({
    required String inputPath,
    String? outputPath,
    double boostLevel = 5.0, // dB boost (0-15)
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ?? 
          '${dir.path}/bassboost_${DateTime.now().millisecondsSinceEpoch}.m4a';

      final boost = boostLevel.clamp(0.0, 15.0);
      final command = '-i "$inputPath" -af "equalizer=f=60:t=h:w=50:g=$boost,equalizer=f=120:t=h:w=100:g=${boost * 0.7}" "$output"';

      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        return AudioProcessingResult(success: true, outputPath: output);
      } else {
        return AudioProcessingResult(success: false, errorMessage: 'Bass boost failed');
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  /// Apply all selected studio mastering effects & optional trim in one high-quality FFmpeg pass.
  /// - `noiseLevel`: 0=Off, 1=Light, 2=Studio (adaptive), 3=Max (deep clean + noise gate)
  /// - `loudnessNormalize`: EBU R128 -16 LUFS broadcast normalization + true-peak limiter
  /// - `trimStartMs` / `trimEndMs`: Optional non-destructive start/end trim in milliseconds
  Future<AudioProcessingResult> applyMultipleEffects({
    required String inputPath,
    String? outputPath,
    bool noiseReduction = false,
    int? noiseLevel,
    bool voiceClarity = false,
    bool loudnessNormalize = false,
    double bass = 0, // -10 to +10 dB
    double mid = 0, // -10 to +10 dB
    double treble = 0, // -10 to +10 dB
    double pitch = 1.0, // 0.5 to 2.0
    double speed = 1.0, // 0.5 to 2.0
    bool reverb = false,
    double reverbLevel = 0.3,
    int? trimStartMs,
    int? trimEndMs,
  }) async {
    try {
      final dir = await getTemporaryDirectory();
      final output = outputPath ??
          '${dir.path}/mastered_${DateTime.now().millisecondsSinceEpoch}.m4a';

      final int effectiveNoiseLevel =
          noiseLevel ?? (noiseReduction ? 2 : 0);
      final bool hasTrim = (trimStartMs != null && trimStartMs > 0) ||
          (trimEndMs != null && trimEndMs > 0);

      // Detect actual source sample rate to keep pitch shifting 100% accurate (44.1k vs 48k)
      int sourceSampleRate = 44100;
      if (pitch != 1.0 || speed != 1.0) {
        final info = await getAudioInfo(inputPath);
        if (info != null && info['sampleRate'] is int && (info['sampleRate'] as int) >= 8000) {
          sourceSampleRate = info['sampleRate'] as int;
        }
      }

      final filters = <String>[];

      // 1. Background Noise Cleaning & Rumble Cut (High-Pass + Adaptive FFT Denoiser + Soft Gate)
      if (effectiveNoiseLevel == 1) {
        filters.add('highpass=f=75');
        filters.add('afftdn=nf=-30:nt=w:nr=8:tn=1');
      } else if (effectiveNoiseLevel == 2) {
        filters.add('highpass=f=85');
        filters.add('afftdn=nf=-26:nt=w:nr=14:tn=1');
        filters.add('agate=threshold=0.008:ratio=2.5:attack=6:release=90');
      } else if (effectiveNoiseLevel >= 3) {
        filters.add('highpass=f=100');
        filters.add('afftdn=nf=-22:nt=w:nr=20:tn=1');
        filters.add('agate=threshold=0.015:ratio=3.5:attack=5:release=75');
      }

      // 2. Broadcast Voice Clarity (De-mud + Presence + Air + Vocal Compressor)
      if (voiceClarity) {
        if (effectiveNoiseLevel == 0) {
          filters.add('highpass=f=80');
        }
        filters.add('equalizer=f=240:t=q:w=1.2:g=-2.0'); // Remove boxiness/mud
        filters.add('equalizer=f=3200:t=q:w=1.4:g=3.2'); // Vocal intelligibility
        filters.add('highshelf=f=9500:g=1.6'); // Crisp studio air
        filters.add('acompressor=threshold=-18dB:ratio=3:attack=8:release=120:makeup=2dB');
      }

      // 3. 3-Band Parametric Equalizer
      if (bass.abs() >= 0.1) {
        filters.add('equalizer=f=110:t=q:w=1.0:g=${bass.clamp(-10.0, 10.0).toStringAsFixed(1)}');
      }
      if (mid.abs() >= 0.1) {
        filters.add('equalizer=f=1000:t=q:w=1.2:g=${mid.clamp(-10.0, 10.0).toStringAsFixed(1)}');
      }
      if (treble.abs() >= 0.1) {
        filters.add('equalizer=f=4800:t=q:w=1.0:g=${treble.clamp(-10.0, 10.0).toStringAsFixed(1)}');
      }

      // 4. Smooth Studio Room Reverb (diffused dual-tap instead of metallic slapback)
      if (reverb) {
        final wet = reverbLevel.clamp(0.05, 0.7);
        final d1 = (0.14 + wet * 0.35).toStringAsFixed(2);
        final d2 = (0.08 + wet * 0.22).toStringAsFixed(2);
        filters.add('aecho=0.88:0.86:28|54:$d1|$d2');
      }

      // 5. Pitch & Speed (Sample-rate aware, artifact-safe atempo chaining)
      if ((pitch - 1.0).abs() >= 0.01 || (speed - 1.0).abs() >= 0.01) {
        final p = pitch.clamp(0.5, 2.0);
        final s = speed.clamp(0.5, 2.0);
        final tempoCorrection = s / p;

        filters.add('asetrate=${(sourceSampleRate * p).round()},aresample=44100');

        double remaining = tempoCorrection;
        while (remaining < 0.5) {
          filters.add('atempo=0.5');
          remaining /= 0.5;
        }
        while (remaining > 2.0) {
          filters.add('atempo=2.0');
          remaining /= 2.0;
        }
        filters.add('atempo=${remaining.toStringAsFixed(4)}');
      }

      // 6. Broadcast EBU R128 Loudness Normalization (-16 LUFS) + True-Peak Limiter
      if (loudnessNormalize) {
        filters.add('loudnorm=I=-16:TP=-1.5:LRA=11');
        filters.add('alimiter=limit=0.95:attack=5:release=50');
      } else if (filters.isNotEmpty) {
        // Always guard against clipping when EQ/effects are active
        filters.add('alimiter=limit=0.95:attack=5:release=50');
      }

      if (filters.isEmpty && !hasTrim) {
        return AudioProcessingResult(success: true, outputPath: inputPath);
      }

      final cmdParts = <String>['-y'];
      if (trimStartMs != null && trimStartMs > 0) {
        cmdParts.add('-ss ${(trimStartMs / 1000.0).toStringAsFixed(3)}');
      }
      cmdParts.add('-i "$inputPath"');
      if (trimEndMs != null && trimEndMs > 0) {
        final startMs = trimStartMs ?? 0;
        final durMs = (trimEndMs - startMs).clamp(300, 3600000);
        cmdParts.add('-t ${(durMs / 1000.0).toStringAsFixed(3)}');
      }
      if (filters.isNotEmpty) {
        cmdParts.add('-af "${filters.join(',')}"');
      }
      cmdParts.add('-c:a aac -b:a 192k -ar 44100 -ac 1 -movflags +faststart "$output"');

      final command = cmdParts.join(' ');
      final session = await FFmpegKit.execute(command);
      final returnCode = await session.getReturnCode();

      if (ReturnCode.isSuccess(returnCode)) {
        final outDur = await getAudioDuration(output);
        return AudioProcessingResult(
          success: true,
          outputPath: output,
          duration: outDur,
        );
      } else {
        final logs = await session.getLogsAsString();
        return AudioProcessingResult(
          success: false,
          errorMessage: 'FFmpeg error: ${logs.length > 260 ? logs.substring(logs.length - 260) : logs}',
        );
      }
    } catch (e) {
      return AudioProcessingResult(success: false, errorMessage: e.toString());
    }
  }

  /// Cancel any ongoing FFmpeg operation
  Future<void> cancelOperation() async {
    await FFmpegKit.cancel();
  }

  /// Enable FFmpeg logging for debugging
  void enableLogging() {
    FFmpegKitConfig.enableLogs();
  }

  /// Disable FFmpeg logging
  void disableLogging() {
    FFmpegKitConfig.disableLogs();
  }
}
