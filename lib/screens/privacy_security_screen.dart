import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'blocked_users_screen.dart';
import 'notification_preferences_screen.dart';
import '../services/age_eligibility_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

/// Kinetic Folio Privacy, Child-Safety & Muted Tags settings screen.
class PrivacySecurityScreen extends StatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  State<PrivacySecurityScreen> createState() => _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState extends State<PrivacySecurityScreen> {
  final TextEditingController _tagController = TextEditingController();
  bool _loading = true;
  bool _saving = false;
  bool _isMinorAccount = false;
  bool _hideFollowLists = false;
  String _dmPolicy = 'everyone'; // 'everyone' | 'following' | 'none'
  List<String> _mutedTags = [];

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  @override
  void dispose() {
    _tagController.dispose();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    try {
      final results = await Future.wait([
        FirebaseFirestore.instance.collection('users').doc(uid).get(),
        FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .collection('private')
            .doc('account')
            .get()
            .then<DocumentSnapshot<Map<String, dynamic>>?>((d) => d)
            .catchError((_) => null),
      ]);
      final userData = Map<String, dynamic>.from(
        results[0]?.data() ?? {},
      );
      final privSnap = results[1];
      if (privSnap != null && privSnap.exists && privSnap.data() != null) {
        userData.addAll(privSnap.data()!);
      }

      final isMinor = AgeEligibilityService.isMinorProfileData(userData);
      final rawPolicy = (userData['dmPolicy'] ?? 'everyone').toString().trim();
      final validPolicy =
          const {'everyone', 'following', 'none'}.contains(rawPolicy)
              ? rawPolicy
              : 'everyone';
      final rawMuted = userData['mutedTags'];
      final muted = rawMuted is List
          ? rawMuted
              .map((e) => e.toString().trim().toLowerCase())
              .where((e) => e.isNotEmpty)
              .toSet()
              .take(30)
              .toList()
          : <String>[];

      if (mounted) {
        setState(() {
          _isMinorAccount = isMinor;
          _hideFollowLists = isMinor ? true : (userData['hideFollowLists'] == true);
          _dmPolicy = validPolicy;
          _mutedTags = muted;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _saveField(Map<String, dynamic> fields) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    setState(() => _saving = true);
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .set(fields, SetOptions(merge: true));
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _addMutedTag() {
    final raw = _tagController.text
        .trim()
        .toLowerCase()
        .replaceAll('#', '')
        .replaceAll(RegExp(r'\s+'), '');
    if (raw.isEmpty || _mutedTags.contains(raw) || _mutedTags.length >= 30) {
      _tagController.clear();
      return;
    }
    final next = [..._mutedTags, raw];
    setState(() {
      _mutedTags = next;
      _tagController.clear();
    });
    _saveField({'mutedTags': next});
  }

  void _removeMutedTag(String tag) {
    final next = _mutedTags.where((e) => e != tag).toList();
    setState(() => _mutedTags = next);
    _saveField({'mutedTags': next});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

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
                label: folioUpper(context, l10n.privacySafetyCenterTitle),
                fontSize: 11.5,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              ),
            ),
          ],
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
              children: [
                if (_isMinorAccount)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: FolioBentoCard(
                      backgroundColor: t.petrolTeal.withValues(alpha: 0.12),
                      borderColor: t.petrolTeal.withValues(alpha: 0.4),
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.shield_rounded,
                            color: t.petrolTeal,
                            size: 22,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.dmSafetyRestrictedNotice,
                                  style: FolioTypography.body(
                                    color: t.inkPrimary,
                                    fontSize: 12.5,
                                    height: 1.45,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  l10n.settingsV2AdultFilterMinorLocked,
                                  style: FolioTypography.body(
                                    color: t.petrolTeal,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // 1. Direct Messages Privacy Policy
                FolioBentoCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.mail_lock_outlined,
                              size: 18, color: t.signalCoral),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              l10n.dmPolicyTitle,
                              style: FolioTypography.display(
                                color: t.inkPrimary,
                                fontSize: 15.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      for (final opt in [
                        ('everyone', l10n.dmPolicyEveryone),
                        ('following', l10n.dmPolicyFollowing),
                        ('none', l10n.dmPolicyNone),
                      ])
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: InkWell(
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                            onTap: _saving
                                ? null
                                : () {
                                    HapticFeedback.selectionClick();
                                    setState(() => _dmPolicy = opt.$1);
                                    _saveField({'dmPolicy': opt.$1});
                                  },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 11,
                              ),
                              decoration: BoxDecoration(
                                color: _dmPolicy == opt.$1
                                    ? t.signalCoral.withValues(alpha: 0.12)
                                    : t.surfaceElevated,
                                borderRadius: BorderRadius.circular(
                                  FolioMetrics.midRadius,
                                ),
                                border: Border.all(
                                  color: _dmPolicy == opt.$1
                                      ? t.signalCoral
                                      : t.borderSubtle,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    _dmPolicy == opt.$1
                                        ? Icons.radio_button_checked_rounded
                                        : Icons.radio_button_off_rounded,
                                    size: 18,
                                    color: _dmPolicy == opt.$1
                                        ? t.signalCoral
                                        : t.inkMuted,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      opt.$2,
                                      style: FolioTypography.body(
                                        color: t.inkPrimary,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // 2. Hide Followers / Following List
                FolioBentoCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  child: SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    activeTrackColor: t.signalCoral,
                    title: Text(
                      l10n.hideFollowListsSettingTitle,
                      style: FolioTypography.display(
                        color: t.inkPrimary,
                        fontSize: 14.5,
                      ),
                    ),
                    subtitle: Text(
                      l10n.hideFollowListsSettingSubtitle,
                      style: FolioTypography.body(
                        color: t.inkSecondary,
                        fontSize: 12,
                      ),
                    ),
                    value: _hideFollowLists,
                    onChanged: (_isMinorAccount || _saving)
                        ? null
                        : (val) {
                            setState(() => _hideFollowLists = val);
                            _saveField({'hideFollowLists': val});
                          },
                  ),
                ),
                const SizedBox(height: 14),

                // 3. Muted Tags (Content Filtering)
                FolioBentoCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.visibility_off_outlined,
                              size: 18, color: t.petrolTeal),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              l10n.mutedTagsTitle,
                              style: FolioTypography.display(
                                color: t.inkPrimary,
                                fontSize: 15.5,
                              ),
                            ),
                          ),
                          FolioMonoBadge(
                            label: '${_mutedTags.length}/30',
                            fontSize: 10,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.mutedTagsSubtitle,
                        style: FolioTypography.body(
                          color: t.inkSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _tagController,
                              onSubmitted: (_) => _addMutedTag(),
                              style: FolioTypography.body(
                                color: t.inkPrimary,
                                fontSize: 13.5,
                              ),
                              decoration: InputDecoration(
                                hintText: l10n.mutedTagsInputHint,
                                isDense: true,
                                filled: true,
                                fillColor: t.surfaceElevated,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    FolioMetrics.midRadius,
                                  ),
                                  borderSide: BorderSide(color: t.borderSubtle),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          FolioIconButton(
                            icon: Icons.add_rounded,
                            backgroundColor: t.signalCoral,
                            iconColor: Colors.white,
                            borderColor: t.signalCoral,
                            onPressed: _addMutedTag,
                          ),
                        ],
                      ),
                      if (_mutedTags.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _mutedTags
                              .map(
                                (tag) => Chip(
                                  label: Text(
                                    '#$tag',
                                    style: FolioTypography.mono(
                                      color: t.inkPrimary,
                                      fontSize: 11.5,
                                    ),
                                  ),
                                  deleteIcon: const Icon(
                                    Icons.close_rounded,
                                    size: 15,
                                  ),
                                  onDeleted: () => _removeMutedTag(tag),
                                  backgroundColor: t.surfaceElevated,
                                  side: BorderSide(color: t.borderSubtle),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // 4. Quick Safety Shortcuts (Blocked Users & Notification Prefs)
                FolioBentoCard(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: t.statusDanger.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.block_rounded,
                              color: t.statusDanger, size: 19),
                        ),
                        title: Text(
                          l10n.webBlockedUsersTitle,
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        trailing: Icon(Icons.arrow_forward_ios_rounded,
                            size: 14, color: t.inkMuted),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const BlockedUsersScreen(),
                          ),
                        ),
                      ),
                      Divider(
                        height: 1,
                        indent: 66,
                        color: t.borderSubtle,
                        thickness: FolioMetrics.hairline,
                      ),
                      ListTile(
                        leading: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: t.signalCoral.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.notifications_active_outlined,
                              color: t.signalCoral, size: 19),
                        ),
                        title: Text(
                          l10n.settingsV2NotificationsTitle,
                          style: FolioTypography.body(
                            color: t.inkPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        trailing: Icon(Icons.arrow_forward_ios_rounded,
                            size: 14, color: t.inkMuted),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const NotificationPreferencesScreen(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
