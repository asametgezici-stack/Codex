import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'app_config_service.dart';

class VersionService {
  // Flag to track if dialog was already shown in this session
  static bool _hasShownUpdateDialog = false;

  static Future<void> checkUpdate(BuildContext context) async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      return;
    }
    // Only show once per app session
    if (_hasShownUpdateDialog) return;

    // Read release settings directly so the check does not depend on the
    // asynchronous app_config listener completing first.
    try {
      final config = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('general')
          .get()
          .timeout(const Duration(seconds: 4));
      if (config.exists && config.data() != null) {
        AppConfig.updateConfigFromMap(config.data()!);
      }
    } catch (e) {
      debugPrint('Mandatory update configuration unavailable: $e');
      // Keep the app usable if Firebase is unreachable.
    }

    final packageInfo = await PackageInfo.fromPlatform();
    final currentVersion = packageInfo.version;
    final currentBuild = packageInfo.buildNumber;

    if (_shouldUpdate(
      currentVersion,
      currentBuild,
      AppConfig.latestVersion,
      AppConfig.latestBuildNumber,
    )) {
      if (context.mounted) {
        _hasShownUpdateDialog = true;
        await _showUpdateDialog(
          context,
          currentVersion,
          AppConfig.latestVersion,
          isMandatory: AppConfig.mustUpdate,
        );
      }
    }
  }

  static bool _shouldUpdate(
    String current,
    String currentBuild,
    String latest,
    String latestBuild,
  ) {
    final currentParts = _parseVersion(current);
    final latestParts = _parseVersion(latest);

    for (int i = 0; i < currentParts.length || i < latestParts.length; i++) {
      int currentPart = i < currentParts.length ? currentParts[i] : 0;
      int latestPart = i < latestParts.length ? latestParts[i] : 0;
      if (latestPart > currentPart) return true;
      if (latestPart < currentPart) return false;
    }

    final latestBuildFromVersion = latest.contains('+')
        ? latest.substring(latest.indexOf('+') + 1).trim()
        : '';
    final requiredBuild = int.tryParse(
          latestBuild.trim().isNotEmpty
              ? latestBuild.trim()
              : latestBuildFromVersion,
        ) ??
        0;
    final installedBuild = int.tryParse(currentBuild.trim()) ?? 0;
    return requiredBuild > installedBuild;
  }

  static List<int> _parseVersion(String version) {
    final clean = version
        .trim()
        .replaceFirst(RegExp(r'^[vV]'), '')
        .split('+')
        .first
        .split('-')
        .first;
    if (clean.isEmpty) return const [0];
    return clean.split('.').map((part) {
      final numericPart = RegExp(r'^\d+').firstMatch(part)?.group(0);
      return int.tryParse(numericPart ?? '') ?? 0;
    }).toList();
  }

  static Future<bool> _openStore() async {
    final isApple = defaultTargetPlatform == TargetPlatform.iOS;
    final platformUrl = isApple
        ? AppConfig.iosUpdateUrl
        : AppConfig.androidUpdateUrl;
    final configuredUrl = platformUrl != null && platformUrl.trim().isNotEmpty
        ? platformUrl
        : AppConfig.updateUrl;
    final candidates = <String>[];
    if (configuredUrl != null && configuredUrl.trim().isNotEmpty) {
      candidates.add(configuredUrl.trim());
    }
    if (isApple) {
      // Set iosUpdateUrl to the product page for a direct App Store link.
      candidates.add(
        'https://apps.apple.com/search?term=Codex%20Read%20%26%20Write%20Stories',
      );
    } else {
      candidates.add('market://details?id=com.codex.story.official');
      candidates.add(
        'https://play.google.com/store/apps/details?id=com.codex.story.official',
      );
    }

    for (final candidate in candidates) {
      try {
        if (await launchUrl(
          Uri.parse(candidate),
          mode: LaunchMode.externalApplication,
        )) {
          return true;
        }
      } catch (_) {
        // Try the next store URL, including the Play web fallback.
      }
    }
    return false;
  }

  static Future<void> _showUpdateDialog(
    BuildContext context,
    String currentVersion,
    String latestVersion, {
    required bool isMandatory,
  }) {
    final l10n = AppLocalizations.of(context)!;

    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: !isMandatory,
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
              canPop: !isMandatory,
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
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // App Logo
                          SizedBox(
                            width: 120,
                            height: 120,
                            child: Image.asset(
                              'assets/images/logo1.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Title
                          Text(
                            l10n.updateAvailableTitle,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFFAF7F2),
                              letterSpacing: 0.3,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),

                          // Version Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF97316).withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFF97316).withValues(alpha: 0.45),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              l10n.vcurrentversionVlatestversion(currentVersion, latestVersion),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFF97316),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),

                          // Description
                          Text(
                            isMandatory
                                ? l10n.updateRequiredDesc
                                : l10n.updateAvailableDesc,
                            style: TextStyle(
                              fontSize: 14.5,
                              color: const Color(0xFFFAF7F2).withValues(alpha: 0.85),
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),

                          // Update Button
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: () async {
                                final opened = await _openStore();
                                if (!opened && context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(l10n.unknownError)),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFF97316),
                                foregroundColor: const Color(0xFFFAF7F2),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.system_update_alt_rounded,
                                      size: 20),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Text(
                                      l10n.updateNowButton,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Later Button (only if not required)
                          if (!isMandatory) ...[
                            const SizedBox(height: 12),
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              style: TextButton.styleFrom(
                                foregroundColor: const Color(0xFFFAF7F2).withValues(alpha: 0.72),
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
                          if (isMandatory) ...[
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.red.withValues(alpha: 0.18),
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
                                  Flexible(
                                    child: Text(
                                      l10n.updateRequiredWarning,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.red.shade300,
                                        fontWeight: FontWeight.w500,
                                      ),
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
