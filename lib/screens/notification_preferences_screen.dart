import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

/// Granular notification preferences synced to `users/{uid}.notificationPrefs`
/// (100% shared schema with Web `/settings?tab=notifications`).
class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  State<NotificationPreferencesScreen> createState() =>
      _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState
    extends State<NotificationPreferencesScreen> {
  bool _loading = true;
  bool _saving = false;

  final Map<String, bool> _prefs = {
    'newChapters': true,
    'comments': true,
    'directMessages': true,
    'bookClubs': true,
    'followers': true,
    'announcements': true,
    'streak': true,
  };

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    try {
      final snap =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final raw = snap.data()?['notificationPrefs'];
      if (raw is Map) {
        for (final key in _prefs.keys) {
          if (raw[key] is bool) {
            _prefs[key] = raw[key] as bool;
          }
        }
      }
    } catch (_) {}
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _togglePref(String key, bool val) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    HapticFeedback.selectionClick();
    setState(() {
      _prefs[key] = val;
      _saving = true;
    });
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set(
        {
          'notificationPrefs': Map<String, bool>.from(_prefs),
        },
        SetOptions(merge: true),
      );
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() => _prefs[key] = !val);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    final items = [
      (
        'newChapters',
        Icons.auto_stories_rounded,
        t.signalCoral,
        l10n.settingsV2NotifNewChapters,
      ),
      (
        'comments',
        Icons.chat_bubble_outline_rounded,
        t.petrolTeal,
        l10n.settingsV2NotifComments,
      ),
      (
        'directMessages',
        Icons.mail_outline_rounded,
        const Color(0xFF2563EB),
        l10n.settingsV2NotifDirectMessages,
      ),
      (
        'bookClubs',
        Icons.groups_rounded,
        const Color(0xFF0D9488),
        l10n.settingsV2NotifBookClubs,
      ),
      (
        'followers',
        Icons.favorite_outline_rounded,
        const Color(0xFFE11D48),
        l10n.settingsV2NotifFollowers,
      ),
      (
        'announcements',
        Icons.campaign_outlined,
        const Color(0xFFD97706),
        l10n.settingsV2NotifAnnouncements,
      ),
      (
        'streak',
        Icons.local_fire_department_rounded,
        const Color(0xFFEA580C),
        l10n.settingsV2NotifStreak,
      ),
    ];

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 62,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.settingsV2NotificationsTitle),
                fontSize: 11.5,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              ),
            ),
          ],
        ),
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator(color: t.signalCoral))
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
              children: [
                FolioBentoCard(
                  backgroundColor: t.contrastBlock,
                  borderColor: t.contrastBlock,
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: t.signalCoral.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.notifications_active_rounded,
                          color: t.signalCoral,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.settingsV2NotificationsTitle,
                              style: FolioTypography.display(
                                color: t.contrastInk,
                                fontSize: 16.5,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              l10n.settingsV2NotificationsSubtitle,
                              style: FolioTypography.body(
                                color: t.contrastInk.withValues(alpha: 0.74),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                FolioBentoCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    children: items.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final (key, icon, color, label) = entry.value;
                      return Column(
                        children: [
                          if (idx > 0)
                            Divider(
                              height: 1,
                              indent: 66,
                              color: t.borderSubtle,
                              thickness: FolioMetrics.hairline,
                            ),
                          SwitchListTile.adaptive(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 4,
                            ),
                            activeTrackColor: t.signalCoral,
                            secondary: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(icon, color: color, size: 19),
                            ),
                            title: Text(
                              label,
                              style: FolioTypography.body(
                                color: t.inkPrimary,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            value: _prefs[key] ?? true,
                            onChanged:
                                _saving ? null : (v) => _togglePref(key, v),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
    );
  }
}
