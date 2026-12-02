import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reading_provider.g.dart';

class ReadingSettings {
  final double fontSize;
  final Color bgColor;
  final Color textColor;
  final String fontFamily;

  ReadingSettings({
    this.fontSize = 18.0,
    this.bgColor = const Color(0xFFFDFBF7),
    this.textColor = Colors.black87,
    this.fontFamily = 'Roboto',
  });

  ReadingSettings copyWith({
    double? fontSize,
    Color? bgColor,
    Color? textColor,
    String? fontFamily,
  }) {
    return ReadingSettings(
      fontSize: fontSize ?? this.fontSize,
      bgColor: bgColor ?? this.bgColor,
      textColor: textColor ?? this.textColor,
      fontFamily: fontFamily ?? this.fontFamily,
    );
  }
}

@riverpod
class ReadingSettingsNotifier extends _$ReadingSettingsNotifier {
  @override
  ReadingSettings build() {
    return ReadingSettings();
  }

  void setFontSize(double size) {
    state = state.copyWith(fontSize: size);
  }

  void setTheme(Color bg, Color text) {
    state = state.copyWith(bgColor: bg, textColor: text);
  }

  void setFontFamily(String family) {
    state = state.copyWith(fontFamily: family);
  }
}

@riverpod
FlutterTts tts(Ref ref) {
  final tts = FlutterTts();
  tts.setLanguage("tr-TR");
  tts.setPitch(1.0);
  tts.setSpeechRate(0.65);
  ref.onDispose(() {
    tts.stop();
  });
  return tts;
}

@riverpod
class IsSpeaking extends _$IsSpeaking {
  @override
  bool build() {
    return false;
  }

  void start() {
    state = true;
  }

  void stop() {
    state = false;
  }
}
