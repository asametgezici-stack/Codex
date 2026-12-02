import 'package:flutter/material.dart';

class AppConfig {
  static double logoHeight = 40.0;
  static Color primaryColor = Colors.orange;
  static Color scaffoldBgColor = Colors.white;

  static String? logoUrl;
  static String latestVersion = '0.0.0';
  static String? updateUrl;
  static bool mustUpdate = false;
  static bool isCodexAiEnabled = true;
  static bool isAppleAuthEnabled = false;
  static bool adsEnabled = true;
  static String? adScriptCode;
  static String? adBannerImageUrl;
  static String? adBannerTitle;
  static String? adBannerDescription;
  static String? adBannerTargetUrl;

  static Color hexToColor(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    try {
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (e) {
      return Colors.orange;
    }
  }

  static String colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}';
  }

  static void updateConfigFromMap(Map<String, dynamic> data) {
    if (data['logoSize'] != null) {
      logoHeight = (data['logoSize'] as num).toDouble();
    }
    if (data['primaryColor'] != null) {
      primaryColor = hexToColor(data['primaryColor']);
    }
    if (data['scaffoldColor'] != null) {
      scaffoldBgColor = hexToColor(data['scaffoldColor']);
    }
    logoUrl = data['logoUrl'];
    if (data['latestVersion'] != null) {
      latestVersion = data['latestVersion'];
    }
    updateUrl = data['updateUrl'];
    if (data['mustUpdate'] != null) {
      mustUpdate = data['mustUpdate'] ?? false;
    }
    if (data['isCodexAiEnabled'] != null) {
      isCodexAiEnabled = data['isCodexAiEnabled'] ?? true;
    }
    if (data['isAppleAuthEnabled'] != null) {
      isAppleAuthEnabled = data['isAppleAuthEnabled'] ?? false;
    }
    if (data['adsEnabled'] != null) {
      adsEnabled = data['adsEnabled'] ?? true;
    }
    adScriptCode = data['adScriptCode'];
    adBannerImageUrl = data['adBannerImageUrl'];
    adBannerTitle = data['adBannerTitle'];
    adBannerDescription = data['adBannerDescription'];
    adBannerTargetUrl = data['adBannerTargetUrl'];
  }
}

