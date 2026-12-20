import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../providers/theme_mode_provider.dart';
import '../../screens/announcements_screen.dart';
import '../../screens/coin_store_screen.dart';
import '../../screens/founding_author_screen.dart';
import '../../screens/growth_hub_screen.dart';
import '../../screens/help_support_screen.dart';
import '../../screens/leaderboard_screen.dart';
import '../../screens/library_screen.dart';
import '../../screens/privacy_security_screen.dart';
import '../../screens/profile_screen.dart';
import '../../screens/quote_studio_screen.dart';
import '../../screens/saved_teasers_screen.dart';
import '../../services/platform_announcement_service.dart';
import '../../services/user_session_stream.dart';
import '../../theme/mobile_folio_theme.dart';
import '../../widgets/auth/login_dialog.dart';
import '../../widgets/common/codex_cached_image.dart';
import '../mobile/folio_bento.dart';
import '../common/app_version_badge.dart';
import '../../utils/codex_links.dart';

/// Kinetic Folio Bento drawer preserving every existing library, saved-teaser,
/// monetization, leaderboard, theme picker, support, and share workflow.
class MainDrawer extends ConsumerWidget {
  final String currentUserId;
  final bool isDarkMode;
  final VoidCallback toggleTheme;

  const MainDrawer({
    super.key,
    required this.currentUserId,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final themeMode = ref.watch(themeModeProvider);

    return Drawer(
      width: (MediaQuery.of(context).size.width * 0.84).clamp(290.0, 370.0),
      backgroundColor: t.bgCanvas,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.horizontal(
          left: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildBentoIdentityHeader(context, l10n, t),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
                children: [
                  // 2x2 Quick Bento Navigation Grid
                  Row(
                    children: [
                      Expanded(
                        child: _BentoQuickTile(
                          icon: Icons.auto_stories_rounded,
                          accent: t.signalCoral,
                          title: l10n.library,
                          subtitle: l10n.readingList,
                          onTap: () => _openAuthed(
                            context,
                            () => const LibraryScreen(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _BentoQuickTile(
                          icon: Icons.history_rounded,
                          accent: t.petrolTeal,
                          title: l10n.readingHistory,
                          onTap: () => _openAuthed(
                            context,
                            () => const LibraryScreen(initialTabIndex: 2),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _BentoQuickTile(
                          icon: Icons.bookmarks_rounded,
                          accent: t.statusSuccess,
                          title: l10n.saved,
                          subtitle: l10n.savedTeasersSubtitle,
                          onTap: () => _openAuthed(
                            context,
                            () => const SavedTeasersScreen(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _BentoQuickTile(
                          icon: Icons.diamond_rounded,
                          accent: t.signalCoral,
                          title: l10n.coinStore,
                          onTap: () => _openAuthed(
                            context,
                            () => const CoinStoreScreen(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Premium Highlight Module
                  FolioBentoCard(
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CoinStoreScreen(
                            initialFocusPremium: true,
                          ),
                        ),
                      );
                    },
                    backgroundColor: t.contrastBlock,
                    borderColor: t.signalCoral.withValues(alpha: 0.4),
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: t.signalCoral,
                            borderRadius: BorderRadius.circular(
                              FolioMetrics.innerRadius,
                            ),
                          ),
                          child: const Icon(
                            Icons.workspace_premium_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  FolioMonoBadge(
                                    label: 'PRO',
                                    backgroundColor: t.signalCoral,
                                    textColor: Colors.white,
                                    borderColor: Colors.transparent,
                                    fontSize: 9,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                      vertical: 1.5,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      l10n.premiumMembership,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.display(
                                        color: t.contrastInk,
                                        fontSize: 14.5,
                                        letterSpacing: -0.2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text(
                                l10n.premiumBenefit,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.body(
                                  color: t.contrastInk.withValues(alpha: 0.72),
                                  fontSize: 11.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 16,
                          color: t.signalCoral,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Quote Studio Row (accessible to all readers & writers)
                  _DrawerRowTile(
                    icon: Icons.format_quote_rounded,
                    accent: t.signalCoral,
                    title: l10n.quoteStudioTitle,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const QuoteStudioScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),

                  // Leaderboard Row
                  _DrawerRowTile(
                    icon: Icons.emoji_events_rounded,
                    accent: t.statusWarning,
                    title: l10n.leaderboard,
                    onTap: () => _openAuthed(
                      context,
                      () => const LeaderboardScreen(),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Founding Author Program (First 100 Verified Authors — directly below Leaderboard)
                  _DrawerRowTile(
                    icon: Icons.workspace_premium_rounded,
                    accent: const Color(0xFFF59E0B),
                    title: l10n.foundingAuthorMenuTitle,
                    subtitle: l10n.foundingAuthorMenuSub,
                    highlightBorder: true,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FoundingAuthorScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),

                  // Growth & Motivation Hub Row
                  _DrawerRowTile(
                    icon: Icons.local_fire_department_rounded,
                    accent: t.signalCoral,
                    title: l10n.ecoV2GrowthHubTitle,
                    onTap: () => _openAuthed(
                      context,
                      () => const GrowthHubScreen(),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Platform Updates & News Row (with live unread news badge)
                  ValueListenableBuilder<int>(
                    valueListenable:
                        PlatformAnnouncementService.unreadCountNotifier,
                    builder: (context, unreadNewsCount, _) {
                      return _DrawerRowTile(
                        icon: Icons.campaign_rounded,
                        accent: t.signalCoral,
                        title: l10n.updatesAndNews,
                        badgeCount: unreadNewsCount,
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AnnouncementsScreen(),
                            ),
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 8),

                  // Privacy & Safety Center Row (DM Policy, Follow Privacy, Muted Tags)
                  _DrawerRowTile(
                    icon: Icons.shield_outlined,
                    accent: t.petrolTeal,
                    title: l10n.privacySafetyCenterTitle,
                    onTap: () => _openAuthed(
                      context,
                      () => const PrivacySecurityScreen(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Theme Segmented Bento Switcher
                  FolioBentoCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isDarkMode
                                  ? Icons.dark_mode_rounded
                                  : Icons.light_mode_rounded,
                              color: t.signalCoral,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.theme,
                              style: FolioTypography.display(
                                color: t.inkPrimary,
                                fontSize: 13.5,
                                letterSpacing: -0.2,
                              ),
                            ),
                            const Spacer(),
                            FolioMonoBadge(
                              label: folioUpper(
                                context,
                                themeMode == ThemeMode.system
                                    ? l10n.system
                                    : (themeMode == ThemeMode.dark
                                        ? l10n.nightMode
                                        : l10n.dayMode),
                              ),
                              fontSize: 9,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            _themeChip(
                              t: t,
                              label: l10n.system,
                              icon: Icons.brightness_auto_rounded,
                              selected: themeMode == ThemeMode.system,
                              onTap: () => ref
                                  .read(themeModeProvider.notifier)
                                  .setMode(ThemeMode.system),
                            ),
                            const SizedBox(width: 6),
                            _themeChip(
                              t: t,
                              label: l10n.dayMode,
                              icon: Icons.light_mode_rounded,
                              selected: themeMode == ThemeMode.light,
                              onTap: () => ref
                                  .read(themeModeProvider.notifier)
                                  .setMode(ThemeMode.light),
                            ),
                            const SizedBox(width: 6),
                            _themeChip(
                              t: t,
                              label: l10n.nightMode,
                              icon: Icons.dark_mode_rounded,
                              selected: themeMode == ThemeMode.dark,
                              onTap: () => ref
                                  .read(themeModeProvider.notifier)
                                  .setMode(ThemeMode.dark),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  _DrawerRowTile(
                    icon: Icons.help_outline_rounded,
                    accent: t.inkSecondary,
                    title: l10n.helpSupport,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HelpSupportScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  _DrawerRowTile(
                    icon: Icons.share_rounded,
                    accent: t.statusSuccess,
                    title: l10n.shareApp,
                    onTap: () {
                      Navigator.pop(context);
                      SharePlus.instance.share(
                        ShareParams(text: l10n.shareAppText),
                      );
                    },
                  ),
                  // Codex Web Portal Promo Card (hidden on iOS per App Store Guideline 3.1.1)
                  if (kIsWeb ||
                      (defaultTargetPlatform != TargetPlatform.iOS &&
                          defaultTargetPlatform != TargetPlatform.macOS)) ...[
                    const SizedBox(height: 12),
                    FolioBentoCard(
                      onTap: () {
                        Navigator.pop(context);
                        CodexLinks.openExternal(CodexLinks.baseUrl);
                      },
                      backgroundColor: t.contrastBlock,
                      borderColor: t.signalCoral.withValues(alpha: 0.35),
                      borderRadius: FolioMetrics.midRadius,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: t.signalCoral.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.language_rounded,
                              color: t.signalCoral,
                              size: 19,
                            ),
                          ),
                          const SizedBox(width: 11),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.codexWebPromoTitle,
                                  style: FolioTypography.display(
                                    fontSize: 12.5,
                                    color: t.contrastInk,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  CodexLinks.domain,
                                  style: FolioTypography.mono(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: t.signalCoral,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.open_in_new_rounded,
                            size: 16,
                            color: t.contrastInk.withValues(alpha: 0.7),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (kIsWeb ||
                            (defaultTargetPlatform != TargetPlatform.iOS &&
                                defaultTargetPlatform != TargetPlatform.macOS))
                          GestureDetector(
                            onTap: () =>
                                CodexLinks.openExternal(CodexLinks.baseUrl),
                            child: Text(
                              CodexLinks.domain,
                              style: FolioTypography.mono(
                                fontSize: 9.5,
                                letterSpacing: 0.8,
                                color: t.inkMuted.withValues(alpha: 0.7),
                              ),
                            ),
                          )
                        else
                          Text(
                            CodexLinks.domain,
                            style: FolioTypography.mono(
                              fontSize: 9.5,
                              letterSpacing: 0.8,
                              color: t.inkMuted.withValues(alpha: 0.7),
                            ),
                          ),
                        const AppVersionBadge(
                          alignment: Alignment.centerRight,
                          padding: EdgeInsets.zero,
                          fontSize: 10,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openAuthed(BuildContext context, Widget Function() builder) {
    HapticFeedback.selectionClick();
    Navigator.pop(context);
    if (FirebaseAuth.instance.currentUser == null) {
      LoginDialog.show(context);
      return;
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => builder()));
  }

  Widget _themeChip({
    required FolioTokens t,
    required String label,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
          decoration: BoxDecoration(
            color: selected ? t.contrastBlock : t.surfaceElevated,
            borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
            border: Border.all(
              color: selected ? t.signalCoral : t.borderSubtle,
              width: FolioMetrics.hairline,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 13,
                color: selected ? t.signalCoral : t.inkSecondary,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.body(
                    color: selected ? t.contrastInk : t.inkSecondary,
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBentoIdentityHeader(
    BuildContext context,
    AppLocalizations l10n,
    FolioTokens t,
  ) {
    return StreamBuilder<DocumentSnapshot>(
      stream: currentUserId.isEmpty
          ? const Stream.empty()
          : UserSessionStream.instance.streamFor(currentUserId),
      builder: (context, snapshot) {
        String name = 'Codex';
        String profilePic = '';
        int streak = 0;

        if (snapshot.hasData &&
            snapshot.data != null &&
            snapshot.data!.exists &&
            snapshot.data!.data() != null) {
          final data = snapshot.data!.data() as Map<String, dynamic>;
          name = (data['name'] ?? l10n.unknown).toString();
          profilePic = (data['profilePic'] ?? '').toString();
          final streaksMap = data['streaks'] as Map<String, dynamic>?;
          final readingStreakMap = streaksMap?['reading'] as Map<String, dynamic>?;
          final statsMap = data['stats'] as Map<String, dynamic>?;
          streak = ((readingStreakMap?['current'] ??
                  data['readingStreak'] ??
                  statsMap?['streak'] ??
                  data['streak'] ??
                  0) as num)
              .toInt();
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: FolioBentoCard(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(
                    isDarkMode: isDarkMode,
                    toggleTheme: toggleTheme,
                  ),
                ),
              );
            },
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                CodexAvatar(
                  imageUrl: profilePic,
                  name: name,
                  radius: 26,
                  showBorder: true,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.display(
                          color: t.inkPrimary,
                          fontSize: 17,
                          letterSpacing: -0.35,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            l10n.viewProfile,
                            style: FolioTypography.body(
                              color: t.signalCoral,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (streak > 0) ...[
                            const SizedBox(width: 8),
                            FolioMonoBadge(
                              label: l10n.streakDayShort(streak.toString()),
                              icon: Icons.local_fire_department_rounded,
                              textColor: t.signalCoral,
                              fontSize: 9.5,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 1.5,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.close_rounded,
                    color: t.inkSecondary,
                    size: 20,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BentoQuickTile extends StatelessWidget {
  final IconData icon;
  final Color accent;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _BentoQuickTile({
    required this.icon,
    required this.accent,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return FolioBentoCard(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
            ),
            child: Icon(icon, color: accent, size: 17),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FolioTypography.display(
              color: t.inkPrimary,
              fontSize: 13.5,
              letterSpacing: -0.25,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.body(color: t.inkMuted, fontSize: 10.5),
            ),
          ],
        ],
      ),
    );
  }
}

class _DrawerRowTile extends StatelessWidget {
  final IconData icon;
  final Color accent;
  final String title;
  final String? subtitle;
  final bool highlightBorder;
  final int badgeCount;
  final VoidCallback onTap;

  const _DrawerRowTile({
    required this.icon,
    required this.accent,
    required this.title,
    this.subtitle,
    this.highlightBorder = false,
    this.badgeCount = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return FolioBentoCard(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      borderRadius: FolioMetrics.midRadius,
      backgroundColor: highlightBorder
          ? accent.withValues(alpha: 0.08)
          : null,
      borderColor: highlightBorder
          ? accent.withValues(alpha: 0.48)
          : null,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: highlightBorder ? 0.20 : 0.12),
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius),
            ),
            child: Icon(icon, color: accent, size: 17),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.display(
                    color: t.inkPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                  ),
                ),
                if (subtitle != null && subtitle!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.mono(
                      color: accent,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (badgeCount > 0) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
              decoration: BoxDecoration(
                color: t.signalCoral,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                badgeCount > 99 ? '99+' : '$badgeCount',
                style: FolioTypography.mono(
                  color: Colors.white,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Icon(Icons.arrow_forward_rounded, size: 16, color: t.inkMuted),
        ],
      ),
    );
  }
}
