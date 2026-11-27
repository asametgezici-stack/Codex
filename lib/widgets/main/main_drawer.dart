import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:ui';
import '../../widgets/auth/login_dialog.dart';
import '../../screens/library_screen.dart';
import '../../screens/leaderboard_screen.dart';
import '../../screens/coin_store_screen.dart';
import '../../screens/reading_history_screen.dart';
import '../../screens/help_support_screen.dart';
import '../../screens/premium_screen.dart';
import '../../screens/profile_screen.dart';
import '../../screens/saved_teasers_screen.dart';

class MainDrawer extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.8,
      backgroundColor: Colors.transparent,
      child: Stack(
        children: [
          // Glass Effect Background
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                decoration: BoxDecoration(
                  color: isDarkMode
                      ? Theme.of(context).scaffoldBackgroundColor.withOpacity(0.85)
                      : Colors.white.withOpacity(0.85),
                  border: Border(
                    right: BorderSide(
                      color: isDarkMode ? Colors.white10 : Colors.black12,
                    ),
                  ),
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Cinematic Header
                _buildCinematicHeader(context, l10n),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Column(
                      children: [
                        _buildDrawerItem(
                          context,
                          index: 0,
                          icon: Icons.auto_stories_rounded,
                          iconColor: Colors.orange,
                          title: l10n.library,
                          subtitle: l10n.readingList,
                          onTap: () {
                            Navigator.pop(context);
                            if (FirebaseAuth.instance.currentUser == null) {
                              LoginDialog.show(context);
                              return;
                            }
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (c) => const LibraryScreen()));
                          },
                        ),
                        _buildDrawerItem(
                          context,
                          index: 1,
                          icon: Icons.workspace_premium_rounded,
                          iconColor: Colors.amber,
                          title: l10n.premiumMembership,
                          subtitle: l10n.premiumBenefit,
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (c) => const PremiumScreen()));
                          },
                        ),
                        _buildDrawerItem(
                          context,
                          index: 2,
                          icon: Icons.history_rounded,
                          iconColor: Colors.blue,
                          title: l10n.readingHistory,
                          onTap: () {
                            Navigator.pop(context);
                            if (FirebaseAuth.instance.currentUser == null) {
                              LoginDialog.show(context);
                              return;
                            }
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (c) =>
                                        const ReadingHistoryScreen()));
                          },
                        ),
                        _buildDrawerItem(
                          context,
                          index: 3,
                          icon: Icons.bookmarks_rounded,
                          iconColor: Colors.teal,
                          title: l10n.saved,
                          subtitle: l10n.savedTeasersSubtitle,
                          onTap: () {
                            Navigator.pop(context);
                            if (FirebaseAuth.instance.currentUser == null) {
                              LoginDialog.show(context);
                              return;
                            }
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (c) =>
                                        const SavedTeasersScreen()));
                          },
                        ),
                        _buildDrawerItem(
                          context,
                          index: 4,
                          icon: Icons.emoji_events_rounded,
                          iconColor: Colors.purple,
                          title: l10n.leaderboard,
                          onTap: () {
                            Navigator.pop(context);
                            if (FirebaseAuth.instance.currentUser == null) {
                              LoginDialog.show(context);
                              return;
                            }
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (c) => const LeaderboardScreen()));
                          },
                        ),
                        _buildDrawerItem(
                          context,
                          index: 5,
                          icon: Icons.diamond_rounded,
                          iconColor: Colors.cyan,
                          title: l10n.coinStore,
                          onTap: () {
                            Navigator.pop(context);
                            if (FirebaseAuth.instance.currentUser == null) {
                              LoginDialog.show(context);
                              return;
                            }
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (c) => const CoinStoreScreen()));
                          },
                        ),
                        const Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                          child: Divider(color: Colors.white12),
                        ),
                        _buildDrawerItem(
                          context,
                          index: 6,
                          icon: isDarkMode ? Icons.light_mode : Icons.dark_mode,
                          iconColor: isDarkMode ? Colors.yellow : Colors.indigo,
                          title: isDarkMode ? l10n.dayMode : l10n.nightMode,
                          trailing: Switch(
                            value: isDarkMode,
                            activeColor: Colors.orange,
                            onChanged: (val) => toggleTheme(),
                          ),
                          onTap: toggleTheme,
                        ),
                        _buildDrawerItem(
                          context,
                          index: 7,
                          icon: Icons.help_outline_rounded,
                          iconColor: Colors.grey,
                          title: l10n.helpSupport,
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (c) => const HelpSupportScreen()));
                          },
                        ),
                        _buildDrawerItem(
                          context,
                          index: 8,
                          icon: Icons.share_rounded,
                          iconColor: Colors.green,
                          title: l10n.shareApp,
                          onTap: () {
                            Navigator.pop(context);
                            Share.share(l10n.shareAppText);
                          },
                        ),
                      ],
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

  Widget _buildCinematicHeader(BuildContext context, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<DocumentSnapshot>(
      stream: currentUserId.isEmpty
          ? const Stream.empty()
          : FirebaseFirestore.instance
              .collection('users')
              .doc(currentUserId)
              .snapshots(),
      builder: (context, snapshot) {
        String name = "Menu";
        String? profilePic;

        if (snapshot.hasData && snapshot.data != null && snapshot.data!.exists) {
            final l10n = AppLocalizations.of(context)!;
          final data = snapshot.data!.data() as Map<String, dynamic>;
          name = data['name'] ?? l10n.unknown;
          profilePic = data['profilePic'];
        }

        return InkWell(
          onTap: () {
            Navigator.pop(context); // Close drawer
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (c) => ProfileScreen(
                  isDarkMode: isDarkMode,
                  toggleTheme: toggleTheme,
                ),
              ),
            );
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.orange.withOpacity(0.8),
                  Colors.deepOrange.withOpacity(0.9),
                ],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.white24,
                        backgroundImage: profilePic != null
                            ? NetworkImage(profilePic)
                            : null,
                        child: profilePic == null
                            ? const Icon(Icons.person,
                                color: Colors.white, size: 40)
                            : null,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  name,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                      l10n.viewProfile,
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    required Color iconColor,
    required VoidCallback onTap,
    required int index,
    Widget? trailing,
  }) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 600 + (index * 100)),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutBack,
      builder: (context, double value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(30 * (1 - value), 0),
            child: child,
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? Colors.white.withOpacity(0.04)
                  : Colors.black.withOpacity(0.03),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: iconColor, size: 22),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: isDarkMode ? Colors.white : Colors.black87,
                        ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle,
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            color: isDarkMode ? Colors.white54 : Colors.black54,
                          ),
                        ),
                    ],
                  ),
                ),
                if (trailing != null)
                  trailing
                else
                  Icon(Icons.chevron_right_rounded,
                      size: 20,
                      color: isDarkMode ? Colors.white24 : Colors.black26),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
