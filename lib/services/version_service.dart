import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'app_config_service.dart';

class VersionService {
  // Flag to track if dialog was already shown in this session
  static bool _hasShownUpdateDialog = false;

  static Future<void> checkUpdate(BuildContext context) async {
    // Only show once per app session
    if (_hasShownUpdateDialog) return;

    final packageInfo = await PackageInfo.fromPlatform();
    final currentVersion = packageInfo.version;

    if (_shouldUpdate(currentVersion, AppConfig.latestVersion)) {
      if (context.mounted) {
        _hasShownUpdateDialog = true;
        _showUpdateDialog(context, currentVersion, AppConfig.latestVersion);
      }
    }
  }

  static bool _shouldUpdate(String current, String latest) {
    List<int> currentParts = _parseVersion(current);
    List<int> latestParts = _parseVersion(latest);

    for (int i = 0; i < latestParts.length; i++) {
      int currentPart = i < currentParts.length ? currentParts[i] : 0;
      if (latestParts[i] > currentPart) return true;
      if (latestParts[i] < currentPart) return false;
    }
    return false;
  }

  static List<int> _parseVersion(String version) {
    // Remove all non-numeric characters except dots (e.g., "V2.0.1" -> "2.0.1")
    String cleanVersion = version.replaceAll(RegExp(r'[^0-9.]'), '');
    
    // If empty after cleaning (e.g. only letters), return [0]
    if (cleanVersion.isEmpty) return [0];

    try {
      return cleanVersion.split('.').map((e) {
        // Handle empty parts like "1..0" -> 0
        if (e.trim().isEmpty) return 0;
        return int.parse(e);
      }).toList();
    } catch (e) {
      // Fallback: unable to parse, treat as version 0
      return [0];
    }
  }

  static void _showUpdateDialog(
      BuildContext context, String currentVersion, String latestVersion) {
        final l10n = AppLocalizations.of(context)!;

    showGeneralDialog(
      context: context,
      barrierDismissible: !AppConfig.mustUpdate,
      barrierLabel: '',
      barrierColor: Colors.black87,
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, anim1, anim2) {
        return Container();
      },
      transitionBuilder: (context, anim1, anim2, child) {
        final curvedAnimation = CurvedAnimation(
          parent: anim1,
          curve: Curves.easeOutBack,
        );

        return ScaleTransition(
          scale: curvedAnimation,
          child: FadeTransition(
            opacity: anim1,
            child: PopScope(
              canPop: !AppConfig.mustUpdate,
              child: Center(
                child: Container(
                  margin: const EdgeInsets.all(24),
                  constraints: const BoxConstraints(maxWidth: 380),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.deepPurple.shade800,
                        Colors.indigo.shade900,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withValues(alpha: 0.4),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // App Logo
                          SizedBox(
                            width: 150,
                            height: 150,
                            child: Image.asset(
                              'assets/images/logo1.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Title
                          Text(
                            l10n.updateAvailableTitle,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),

                          // Version Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            child: Text(l10n.vcurrentversionVlatestversion(currentVersion, latestVersion), style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.amber.shade300,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Description
                          Text(
                            AppConfig.mustUpdate
                                ? l10n.updateRequiredDesc
                                : l10n.updateAvailableDesc,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white.withValues(alpha: 0.85),
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 28),

                          // Update Button
                          SizedBox(
                            width: double.infinity,
                            height: 54,
                            child: ElevatedButton(
                              onPressed: () async {
                                if (AppConfig.updateUrl != null) {
                                  final url = Uri.parse(AppConfig.updateUrl!);
                                  if (await canLaunchUrl(url)) {
                                    await launchUrl(url,
                                        mode: LaunchMode.externalApplication);
                                  }
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber.shade500,
                                foregroundColor: Colors.black87,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.system_update_alt_rounded,
                                      size: 22),
                                  const SizedBox(width: 10),
                                  Text(
                                    l10n.updateNowButton,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Later Button (only if not required)
                          if (!AppConfig.mustUpdate) ...[
                            const SizedBox(height: 12),
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white.withValues(alpha: 0.7),
                              ),
                              child: Text(
                                l10n.updateLaterButton,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],

                          // Required Update Warning
                          if (AppConfig.mustUpdate) ...[
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.red.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.red.withValues(alpha: 0.4),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.warning_amber_rounded,
                                    size: 18,
                                    color: Colors.red.shade300,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    l10n.updateRequiredWarning,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.red.shade300,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
