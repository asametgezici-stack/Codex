import 'package:url_launcher/url_launcher.dart';

/// Official Codex corporate, legal, and platform web links (`codexstories.com`).
class CodexLinks {
  CodexLinks._();

  static const String domain = 'codexstories.com';
  static const String baseUrl = 'https://codexstories.com';
  static const String privacyUrl = 'https://codexstories.com/privacy';
  static const String termsUrl = 'https://codexstories.com/terms';
  static const String rulesUrl = 'https://codexstories.com/rules';
  static const String aboutUrl = 'https://codexstories.com/about';
  static const String helpUrl = 'https://codexstories.com/help';
  static const String contactUrl = 'https://codexstories.com/contact';
  static const String supportEmail = 'hello@codexstories.com';

  static Future<void> openExternal(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      try {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      } catch (_) {}
    }
  }
}
