import 'package:package_info_plus/package_info_plus.dart';

class AppVersionInfo {
  final String version;
  final String buildNumber;

  const AppVersionInfo({
    required this.version,
    required this.buildNumber,
  });

  String get shortLabel => version.isEmpty ? '' : 'v$version';

  String get fullLabel => buildNumber.isEmpty
      ? shortLabel
      : 'v$version+$buildNumber';
}

class AppVersionService {
  AppVersionService._();
  static final AppVersionService instance = AppVersionService._();

  AppVersionInfo? _cached;
  Future<AppVersionInfo>? _inFlight;

  AppVersionInfo? get cached => _cached;

  Future<AppVersionInfo> load() {
    if (_cached != null) return Future.value(_cached!);
    return _inFlight ??= _fetch();
  }

  Future<AppVersionInfo> _fetch() async {
    try {
      final info = await PackageInfo.fromPlatform();
      final result = AppVersionInfo(
        version: info.version.trim(),
        buildNumber: info.buildNumber.trim(),
      );
      _cached = result;
      return result;
    } catch (_) {
      const fallback = AppVersionInfo(version: '', buildNumber: '');
      _cached = fallback;
      return fallback;
    } finally {
      _inFlight = null;
    }
  }
}
