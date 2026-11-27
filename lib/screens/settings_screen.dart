import 'dart:ui';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../providers/theme_mode_provider.dart';

import 'web/profile/web_settings_screen.dart';

import 'wallet_screen.dart';
import 'admin_screen.dart';
import 'auth_screen.dart';
import 'blocked_users_screen.dart';
import 'legal_disclosure_screen.dart';
import '../services/settings_service.dart';
import '../widgets/settings/settings_header.dart';
import '../widgets/settings/application_dialogs.dart';
import '../widgets/settings/manage_subscription_dialog.dart';
import '../widgets/profile/change_password_dialog.dart';
import 'subscribers_screen.dart';
import 'my_subscriptions_screen.dart';
import 'codex_wrapped_screen.dart';
import 'reading_challenges_screen.dart';
import 'writing_streak_screen.dart';
import 'book_club_screen.dart';
import 'writing_marathon_screen.dart';
import 'story_pricing_settings_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _service = SettingsService();

  void _showTextDialog(BuildContext context, String title, String content) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (ctx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(
              color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.05),
            ),
          ),
          backgroundColor: isDark ? const Color(0xFF161522) : Colors.white,
          title: Text(
            title,
            style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 18),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Text(
                content,
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  height: 1.6,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                AppLocalizations.of(context)!.close.toUpperCase(),
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w700,
                  color: Colors.orange,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _logout(BuildContext context) async {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => AuthScreen(
          isDarkMode: Theme.of(context).brightness == Brightness.dark,
          toggleTheme: () {},
        ),
      ),
      (route) => false,
    );
    Future.delayed(const Duration(milliseconds: 150), () => _service.logout());
  }

  void _startDeleteProcess(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isTr = l10n.localeName == 'tr';
    showDialog(
      context: context,
      builder: (ctx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(
              color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.05),
            ),
          ),
          backgroundColor: isDark ? const Color(0xFF161522) : Colors.white,
          title: Text(
            l10n.deleteAccount,
            style: GoogleFonts.outfit(color: Colors.redAccent, fontWeight: FontWeight.w700, fontSize: 18),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.deleteAccountWarning,
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  height: 1.5,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                isTr
                    ? 'Not: Aktif App Store veya Google Play aboneliğiniz varsa hesap silme işlemi aboneliği otomatik iptal etmez; mağaza abonelik ayarlarından ayrıca iptal edilmelidir.'
                    : 'Note: If you have an active App Store or Google Play subscription, deleting your account does not automatically cancel it. Please cancel it separately in your store subscription settings.',
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  height: 1.4,
                  color: Colors.orangeAccent,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                l10n.cancel.toUpperCase(),
                style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                final currentUser = FirebaseAuth.instance.currentUser;
                final providers =
                    currentUser?.providerData.map((p) => p.providerId).toSet() ?? {};
                final hasPasswordProvider = providers.contains('password') &&
                    !providers.contains('apple.com') &&
                    !providers.contains('google.com');
                if (hasPasswordProvider) {
                  _showPasswordConfirmation(context);
                } else {
                  _showSocialDeleteConfirmation(context, providers);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                l10n.continueBtn,
                style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSocialDeleteConfirmation(BuildContext context, Set<String> providers) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isTr = l10n.localeName == 'tr';
    final isApple = providers.contains('apple.com');
    bool isLoading = false;
    String? errorMessage;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(
                color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.05),
              ),
            ),
            backgroundColor: isDark ? const Color(0xFF161522) : Colors.white,
            title: Text(
              l10n.securityCheck,
              style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isTr
                      ? (isApple
                          ? 'Hesabınızı kalıcı olarak silmek için Apple kimliğinizi doğrulayın.'
                          : 'Hesabınızı kalıcı olarak silmek için Google hesabınızı doğrulayın.')
                      : (isApple
                          ? 'Verify with Sign in with Apple to permanently delete your account.'
                          : 'Verify with your Google account to permanently delete your account.'),
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
                if (errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    errorMessage!,
                    style: GoogleFonts.outfit(fontSize: 13, color: Colors.redAccent),
                  ),
                ],
                if (isLoading)
                  const Padding(
                    padding: EdgeInsets.only(top: 16),
                    child: Center(child: CircularProgressIndicator(color: Colors.redAccent)),
                  ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: isLoading ? null : () => Navigator.pop(ctx),
                child: Text(
                  l10n.cancel.toUpperCase(),
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.grey),
                ),
              ),
              ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        setState(() {
                          isLoading = true;
                          errorMessage = null;
                        });
                        final nav = Navigator.of(context);
                        try {
                          await _service.deleteAccount();
                          if (ctx.mounted) {
                            Navigator.pop(ctx);
                          }
                          if (!mounted) return;
                          nav.popUntil((route) => route.isFirst);
                        } catch (e) {
                          setState(() {
                            isLoading = false;
                            errorMessage = isTr
                                ? 'Doğrulama veya silme başarısız: $e'
                                : 'Verification or deletion failed: $e';
                          });
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  l10n.delete.toUpperCase(),
                  style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPasswordConfirmation(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final passwordController = TextEditingController();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    bool isLoading = false;
    String? errorMessage;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(
                color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.05),
              ),
            ),
            backgroundColor: isDark ? const Color(0xFF161522) : Colors.white,
            title: Text(
              l10n.securityCheck,
              style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.enterPasswordConfirm,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  style: GoogleFonts.outfit(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: l10n.password,
                    labelStyle: GoogleFonts.outfit(fontSize: 13),
                    errorText: errorMessage,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                if (isLoading)
                  const Padding(
                    padding: EdgeInsets.only(top: 16),
                    child: CircularProgressIndicator(color: Colors.redAccent),
                  ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: isLoading ? null : () => Navigator.pop(ctx),
                child: Text(
                  l10n.cancel.toUpperCase(),
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.grey),
                ),
              ),
              ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        setState(() {
                          isLoading = true;
                          errorMessage = null;
                        });
                        final nav = Navigator.of(context);
                        try {
                          await _service.deleteAccount(passwordController.text);
                          if (ctx.mounted) {
                            Navigator.pop(ctx);
                          }
                          if (!mounted) return;
                          nav.popUntil((route) => route.isFirst);
                        } on FirebaseAuthException catch (_) {
                          setState(() {
                            isLoading = false;
                            errorMessage = l10n.passwordWrong;
                          });
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  l10n.delete.toUpperCase(),
                  style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (kIsWeb) {
      return const WebSettingsScreen();
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0C13) : const Color(0xFFF7F7FA),
      appBar: AppBar(
        title: Text(
          l10n.settings,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w800,
            fontSize: 22,
            letterSpacing: -0.4,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('users').doc(user.uid).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final userData = snapshot.data!.data() as Map<String, dynamic>?;
          final bool isAdmin = userData?['role'] == 'admin';
          final bool isVerified = userData?['isVerified'] ?? false;
          final bool isVerRequested = userData?['verificationRequested'] ?? false;
          final bool isSubscribed = userData?['isSubscribedAuthor'] ?? false;
          final bool isSubRequested = userData?['subscriptionRequested'] ?? false;

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            physics: const BouncingScrollPhysics(),
            children: [
              SettingsHeader(userData: userData),
              if (isAdmin) _buildAdminPanel(l10n),
              _buildSectionTitle(l10n.incomeSection, isDark),
              _buildSettingCard([
                _buildSettingTile(
                  icon: Icons.stars_rounded,
                  iconColor: isSubscribed ? Colors.amber : (isSubRequested ? Colors.orange : Colors.grey),
                  title: isSubscribed ? l10n.manageSubscription : (isSubRequested ? l10n.subscriptionPending : l10n.subscriptionApply),
                  subtitle: isSubscribed ? l10n.subscriptionRevenue : null,
                  isDark: isDark,
                  onTap: () {
                    if (isSubscribed) {
                      showDialog(
                        context: context,
                        builder: (ctx) => ManageSubscriptionDialog(userData: userData ?? {}, userId: user.uid),
                      );
                    } else if (!isSubRequested) {
                      showDialog(
                        context: context,
                        builder: (ctx) => SubscriptionDialog(userData: userData, userId: user.uid),
                      );
                    }
                  },
                ),
                if (isSubscribed)
                  _buildSettingTile(
                    icon: Icons.people_alt_rounded,
                    iconColor: Colors.deepOrangeAccent,
                    title: l10n.mySubscribers,
                    subtitle: l10n.mySubscribersDesc,
                    isDark: isDark,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SubscribersScreen(writerId: user.uid)),
                    ),
                  ),
                _buildSettingTile(
                  icon: Icons.verified_rounded,
                  iconColor: isVerified ? Colors.blue : (isVerRequested ? Colors.orange : Colors.grey),
                  title: isVerified ? l10n.verificationActive : (isVerRequested ? l10n.verificationPending : l10n.verificationApply),
                  trailing: isVerified ? const Icon(Icons.check_circle_rounded, color: Colors.blue, size: 20) : null,
                  isDark: isDark,
                  onTap: (isVerified || isVerRequested)
                      ? null
                      : () => showDialog(
                            context: context,
                            builder: (ctx) => VerificationDialog(userData: userData, userId: user.uid),
                          ),
                ),
                _buildSettingTile(
                  icon: Icons.price_change_rounded,
                  iconColor: Colors.teal,
                  title: l10n.storyPricingSettings,
                  subtitle: l10n.premiumBolumlerUcretDuzenle,
                  isDark: isDark,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const StoryPricingSettingsScreen()),
                  ),
                ),
                _buildSettingTile(
                  icon: Icons.account_balance_wallet_rounded,
                  iconColor: Colors.orange,
                  title: l10n.writerWallet,
                  isDark: isDark,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WalletScreen()),
                  ),
                ),
              ], isDark),
              _buildSectionTitle(l10n.appearance, isDark),
              _buildSettingCard([
                _buildThemeModeTile(l10n, isDark),
              ], isDark),
              _buildSectionTitle(l10n.legalSection, isDark),
              _buildSettingCard([
                _buildSettingTile(
                  icon: Icons.gavel_rounded,
                  iconColor: Colors.deepOrange,
                  title: l10n.legalAndDisclaimer,
                  subtitle: l10n.paraKazanmaSatinAlmaVeSorumluluklar,
                  isDark: isDark,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LegalDisclosureScreen()),
                  ),
                ),
                _buildSettingTile(
                  icon: Icons.privacy_tip_outlined,
                  iconColor: Colors.blueGrey,
                  title: l10n.privacyPolicyTitle,
                  isDark: isDark,
                  onTap: () => _showTextDialog(context, l10n.privacyPolicyTitle, l10n.privacyPolicyContent),
                ),
                _buildSettingTile(
                  icon: Icons.article_outlined,
                  iconColor: Colors.blueGrey,
                  title: l10n.termsOfUseTitle,
                  isDark: isDark,
                  onTap: () => _showTextDialog(context, l10n.termsOfUseTitle, l10n.termsOfUseContent),
                ),
              ], isDark),
              _buildSectionTitle(l10n.account, isDark),
              _buildSettingCard([
                _buildSettingTile(
                  icon: Icons.subscriptions_rounded,
                  iconColor: Colors.amber,
                  title: l10n.mySubscriptionsTitle,
                  isDark: isDark,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MySubscriptionsScreen(currentUserId: user.uid)),
                  ),
                ),
                _buildSettingTile(
                  icon: Icons.lock_reset_rounded,
                  iconColor: Colors.blueAccent,
                  title: l10n.changePassword,
                  isDark: isDark,
                  onTap: () => showDialog(
                    context: context,
                    builder: (context) => const ChangePasswordDialog(),
                  ),
                ),
                _buildSettingTile(
                  icon: Icons.block_rounded,
                  iconColor: Colors.redAccent,
                  title: l10n.blockUser,
                  isDark: isDark,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BlockedUsersScreen()),
                  ),
                ),
                _buildSettingTile(
                  icon: Icons.logout_rounded,
                  iconColor: Colors.orange,
                  title: l10n.logout,
                  trailing: const SizedBox.shrink(),
                  isDark: isDark,
                  onTap: () => _logout(context),
                ),
                _buildSettingTile(
                  icon: Icons.delete_forever_rounded,
                  iconColor: Colors.red,
                  title: l10n.deleteAccount,
                  isDestructive: true,
                  trailing: const SizedBox.shrink(),
                  isDark: isDark,
                  onTap: () => _startDeleteProcess(context),
                ),
              ], isDark),
              _buildSectionTitle(l10n.featuresSection, isDark),
              _buildSettingCard([
                _buildSettingTile(
                  icon: Icons.auto_awesome_rounded,
                  iconColor: Colors.orangeAccent,
                  title: l10n.codexWrapped1,
                  subtitle: l10n.codexWrappedDesc,
                  isDark: isDark,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CodexWrappedScreen())),
                ),
                _buildSettingTile(
                  icon: Icons.emoji_events_rounded,
                  iconColor: Colors.amber,
                  title: l10n.readingChallenges,
                  subtitle: l10n.readingChallengesDesc,
                  isDark: isDark,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReadingChallengesScreen())),
                ),
                _buildSettingTile(
                  icon: Icons.local_fire_department_rounded,
                  iconColor: Colors.deepOrange,
                  title: l10n.writingStreak,
                  subtitle: l10n.writingStreakDesc,
                  isDark: isDark,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WritingStreakScreen())),
                ),
                _buildSettingTile(
                  icon: Icons.groups_rounded,
                  iconColor: Colors.teal,
                  title: l10n.bookClubs,
                  subtitle: l10n.bookClubsDesc,
                  isDark: isDark,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BookClubScreen())),
                ),
                _buildSettingTile(
                  icon: Icons.edit_note_rounded,
                  iconColor: Colors.indigoAccent,
                  title: l10n.writingMarathon,
                  subtitle: l10n.writingMarathonDesc,
                  isDark: isDark,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WritingMarathonScreen())),
                ),
              ], isDark),
              const SizedBox(height: 40),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAdminPanel(AppLocalizations l10n) => Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1F1D2B), Color(0xFF14131C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: Colors.orange.withValues(alpha: 0.35),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withValues(alpha: 0.12),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AdminScreen()),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.admin_panel_settings_rounded, color: Colors.orange, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.adminPanel,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.adminPanelSubtitle,
                          style: GoogleFonts.outfit(
                            color: Colors.white60,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.white38),
                ],
              ),
            ),
          ),
        ),
      );

  Widget _buildSectionTitle(String title, bool isDark) => Padding(
        padding: const EdgeInsets.only(left: 6, bottom: 8, top: 6),
        child: Row(
          children: [
            Container(
              width: 3.5,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              title.toUpperCase(),
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w800,
                color: isDark ? Colors.white60 : Colors.grey.shade600,
                fontSize: 11,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      );

  Widget _buildSettingCard(List<Widget> children, bool isDark) => Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF161522).withValues(alpha: 0.85)
              : Colors.white.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.07) : Colors.black.withValues(alpha: 0.05),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Column(children: children),
        ),
      );

  Widget _buildThemeModeTile(AppLocalizations l10n, bool isDark) {
    final mode = ref.watch(themeModeProvider);
    final (label, icon, color) = switch (mode) {
      ThemeMode.light => (l10n.themeLight, Icons.light_mode_rounded, Colors.amber),
      ThemeMode.dark => (l10n.themeDark, Icons.dark_mode_rounded, Colors.indigoAccent),
      ThemeMode.system => (l10n.themeSystem, Icons.brightness_auto_rounded, Colors.teal),
    };
    return _buildSettingTile(
      icon: icon,
      iconColor: color,
      title: l10n.themeTitle,
      subtitle: label,
      isDark: isDark,
      onTap: () => _showThemeModeDialog(l10n),
    );
  }

  void _showThemeModeDialog(AppLocalizations l10n) {
    final current = ref.read(themeModeProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (ctx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(
              color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.05),
            ),
          ),
          backgroundColor: isDark ? const Color(0xFF161522) : Colors.white,
          title: Text(
            l10n.chooseTheme,
            style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 18),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _themeOption(
                ctx,
                ThemeMode.system,
                current,
                l10n.themeSystem,
                l10n.followDeviceSetting,
                Icons.brightness_auto_rounded,
                Colors.teal,
              ),
              _themeOption(
                ctx,
                ThemeMode.light,
                current,
                l10n.themeLight,
                l10n.brightTheme,
                Icons.light_mode_rounded,
                Colors.amber,
              ),
              _themeOption(
                ctx,
                ThemeMode.dark,
                current,
                l10n.themeDark,
                l10n.darkThemeDesc,
                Icons.dark_mode_rounded,
                Colors.indigoAccent,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                l10n.cancel.toUpperCase(),
                style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _themeOption(
    BuildContext ctx,
    ThemeMode mode,
    ThemeMode current,
    String label,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    final isSelected = mode == current;
    final isDark = Theme.of(ctx).brightness == Brightness.dark;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 2),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(
        label,
        style: GoogleFonts.outfit(
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          color: isSelected ? Colors.orange : (isDark ? Colors.white : Colors.black87),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
      ),
      trailing: isSelected
          ? const Icon(Icons.check_circle_rounded, color: Colors.orange, size: 20)
          : null,
      onTap: () {
        ref.read(themeModeProvider.notifier).setMode(mode);
        Navigator.pop(ctx);
      },
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    bool isDestructive = false,
    required bool isDark,
  }) =>
      Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: iconColor.withValues(alpha: 0.2),
                      width: 0.8,
                    ),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.5,
                          color: isDestructive
                              ? Colors.redAccent
                              : (isDark ? Colors.white : const Color(0xFF1D1C2B)),
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: isDark ? Colors.white54 : Colors.grey.shade600,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                trailing ??
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 13,
                      color: isDark ? Colors.white24 : Colors.grey.shade400,
                    ),
              ],
            ),
          ),
        ),
      );
}
