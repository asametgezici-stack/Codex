import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../providers/theme_mode_provider.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

import 'wallet_screen.dart';
import 'admin_screen.dart';
import 'blocked_users_screen.dart';
import '../utils/codex_links.dart';
import '../widgets/common/app_version_badge.dart';
import 'legal_disclosure_screen.dart';
import '../services/settings_service.dart';
import '../services/user_session_stream.dart';
import '../widgets/settings/settings_header.dart';
import '../widgets/settings/application_dialogs.dart';
import '../widgets/settings/manage_subscription_dialog.dart';
import '../widgets/profile/change_password_dialog.dart';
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

  void _showTextDialog(
    BuildContext context,
    String title,
    String content, {
    String? webUrl,
  }) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        backgroundColor: t.surfaceCard,
        title: Text(
          title,
          style: FolioTypography.display(
            fontWeight: FontWeight.w800,
            fontSize: 18,
            color: t.inkPrimary,
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Text(
              content,
              style: FolioTypography.body(
                fontSize: 14,
                height: 1.6,
                color: t.inkSecondary,
              ),
            ),
          ),
        ),
        actions: [
          if (webUrl != null)
            TextButton.icon(
              onPressed: () => CodexLinks.openExternal(webUrl),
              icon: Icon(Icons.open_in_new_rounded, size: 15, color: t.signalCoral),
              label: Text(
                l10n.openOnWebBtn,
                style: FolioTypography.body(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: t.signalCoral,
                ),
              ),
            ),
          FolioTactileButton(
            label: l10n.close.toUpperCase(),
            height: 38,
            variant: FolioButtonVariant.tonalSurface,
            onPressed: () => Navigator.pop(ctx),
          ),
        ],
      ),
    );
  }

  Future<void> _logout(BuildContext context) async {
    final navigator = Navigator.of(context);
    await _service.logout();
    if (navigator.mounted) {
      navigator.popUntil((route) => route.isFirst);
    }
  }

  void _startDeleteProcess(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        backgroundColor: t.surfaceCard,
        title: Text(
          l10n.deleteAccount,
          style: FolioTypography.display(
            color: t.statusDanger,
            fontWeight: FontWeight.w800,
            fontSize: 18,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.deleteAccountWarning,
              style: FolioTypography.body(
                fontSize: 14,
                height: 1.5,
                color: t.inkSecondary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.settingsDeleteStoreNote,
              style: FolioTypography.body(
                fontSize: 12,
                height: 1.45,
                color: t.signalCoral,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.cancel.toUpperCase(),
              style: FolioTypography.body(
                fontWeight: FontWeight.w600,
                color: t.inkMuted,
              ),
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
              backgroundColor: t.statusDanger,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              ),
            ),
            child: Text(
              l10n.continueBtn,
              style: FolioTypography.display(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSocialDeleteConfirmation(BuildContext context, Set<String> providers) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isApple = providers.contains('apple.com');
    bool isLoading = false;
    String? errorMessage;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          backgroundColor: t.surfaceCard,
          title: Text(
            l10n.securityCheck,
            style: FolioTypography.display(
              fontWeight: FontWeight.w800,
              fontSize: 18,
              color: t.inkPrimary,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isApple
                    ? l10n.settingsDeleteReauthApple
                    : l10n.settingsDeleteReauthGoogle,
                style: FolioTypography.body(
                  fontSize: 14,
                  color: t.inkSecondary,
                ),
              ),
              if (errorMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  errorMessage!,
                  style: FolioTypography.body(fontSize: 13, color: t.statusDanger),
                ),
              ],
              if (isLoading)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Center(
                    child: CircularProgressIndicator(color: t.statusDanger),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: isLoading ? null : () => Navigator.pop(ctx),
              child: Text(
                l10n.cancel.toUpperCase(),
                style: FolioTypography.body(
                  fontWeight: FontWeight.w600,
                  color: t.inkMuted,
                ),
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
                          errorMessage = l10n.settingsVerificationDeleteFailed(e.toString());
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: t.statusDanger,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
              ),
              child: Text(
                l10n.delete.toUpperCase(),
                style: FolioTypography.display(
                  color: Colors.white,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPasswordConfirmation(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final passwordController = TextEditingController();
    final t = context.folio;
    bool isLoading = false;
    String? errorMessage;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          backgroundColor: t.surfaceCard,
          title: Text(
            l10n.securityCheck,
            style: FolioTypography.display(
              fontWeight: FontWeight.w800,
              fontSize: 18,
              color: t.inkPrimary,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.enterPasswordConfirm,
                style: FolioTypography.body(
                  fontSize: 14,
                  color: t.inkSecondary,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                obscureText: true,
                style: FolioTypography.body(fontSize: 14, color: t.inkPrimary),
                decoration: InputDecoration(
                  labelText: l10n.password,
                  labelStyle: FolioTypography.body(fontSize: 13, color: t.inkMuted),
                  errorText: errorMessage,
                  filled: true,
                  fillColor: t.surfaceElevated,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    borderSide: BorderSide(color: t.borderSubtle),
                  ),
                ),
              ),
              if (isLoading)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Center(
                    child: CircularProgressIndicator(color: t.statusDanger),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: isLoading ? null : () => Navigator.pop(ctx),
              child: Text(
                l10n.cancel.toUpperCase(),
                style: FolioTypography.body(
                  fontWeight: FontWeight.w600,
                  color: t.inkMuted,
                ),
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
                backgroundColor: t.statusDanger,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
              ),
              child: Text(
                l10n.delete.toUpperCase(),
                style: FolioTypography.display(
                  color: Colors.white,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        passwordController.dispose();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final user = FirebaseAuth.instance.currentUser;
    final t = context.folio;
    if (user == null) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: Center(
          child: CircularProgressIndicator(color: t.signalCoral),
        ),
      );
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: Navigator.canPop(context) ? 58 : 0,
        leading: Navigator.canPop(context)
            ? Padding(
                padding: const EdgeInsets.only(left: 14, top: 8, bottom: 8),
                child: FolioIconButton(
                  icon: Icons.arrow_back_rounded,
                  size: 40,
                  onPressed: () => Navigator.pop(context),
                ),
              )
            : null,
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.settings),
                backgroundColor: t.surfaceElevated,
                textColor: t.inkPrimary,
                borderColor: t.borderSubtle,
                fontSize: 12.5,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: UserSessionStream.instance.streamFor(user.uid),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const SingleChildScrollView(child: SearchResultSkeleton(count: 6));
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
                      MaterialPageRoute(
                        builder: (context) => MySubscriptionsScreen(
                          currentUserId: user.uid,
                          initialTabIndex: 1,
                        ),
                      ),
                    ),
                  ),
                _buildSettingTile(
                  icon: Icons.verified_rounded,
                  iconColor: isVerified ? const Color(0xFFE84A27) : (isVerRequested ? Colors.orange : Colors.grey),
                  title: isVerified ? l10n.verificationActive : (isVerRequested ? l10n.verificationPending : l10n.verificationApply),
                  trailing: isVerified ? const Icon(Icons.verified_rounded, color: Color(0xFFE84A27), size: 20) : null,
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
                  subtitle: CodexLinks.privacyUrl,
                  isDark: isDark,
                  onTap: () => _showTextDialog(
                    context,
                    l10n.privacyPolicyTitle,
                    l10n.privacyPolicyContent,
                    webUrl: CodexLinks.privacyUrl,
                  ),
                ),
                _buildSettingTile(
                  icon: Icons.article_outlined,
                  iconColor: Colors.blueGrey,
                  title: l10n.termsOfUseTitle,
                  subtitle: CodexLinks.termsUrl,
                  isDark: isDark,
                  onTap: () => _showTextDialog(
                    context,
                    l10n.termsOfUseTitle,
                    l10n.termsOfUseContent,
                    webUrl: CodexLinks.termsUrl,
                  ),
                ),
                _buildSettingTile(
                  icon: Icons.rule_rounded,
                  iconColor: Colors.teal,
                  title: l10n.webRules,
                  subtitle: CodexLinks.rulesUrl,
                  isDark: isDark,
                  onTap: () => CodexLinks.openExternal(CodexLinks.rulesUrl),
                ),
                _buildSettingTile(
                  icon: Icons.language_rounded,
                  iconColor: Colors.deepOrange,
                  title: l10n.codexWebPromoTitle,
                  subtitle: l10n.codexWebPromoDesc,
                  isDark: isDark,
                  onTap: () => CodexLinks.openExternal(CodexLinks.baseUrl),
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
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => CodexLinks.openExternal(CodexLinks.baseUrl),
                    child: Text(
                      CodexLinks.domain,
                      style: FolioTypography.mono(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: context.folio.inkMuted.withValues(alpha: 0.78),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      '·',
                      style: TextStyle(
                        color: context.folio.inkMuted.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                  const AppVersionBadge(
                    showBuildByDefault: false,
                    alignment: Alignment.center,
                    padding: EdgeInsets.zero,
                    fontSize: 11,
                  ),
                ],
              ),
              const SizedBox(height: 36),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAdminPanel(AppLocalizations l10n) {
    final t = context.folio;
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: t.contrastBlock,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: t.signalCoral.withValues(alpha: 0.45),
          width: 1.2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AdminScreen()),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: t.signalCoral.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    border: Border.all(
                      color: t.signalCoral.withValues(alpha: 0.35),
                      width: FolioMetrics.hairline,
                    ),
                  ),
                  child: Icon(
                    Icons.admin_panel_settings_rounded,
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
                        l10n.adminPanel,
                        style: FolioTypography.display(
                          color: t.contrastInk,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.adminPanelSubtitle,
                        style: FolioTypography.body(
                          color: t.contrastInk.withValues(alpha: 0.72),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 15,
                  color: t.contrastInk.withValues(alpha: 0.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) => Padding(
        padding: const EdgeInsets.only(left: 2, bottom: 8, top: 6),
        child: FolioSectionHeader(
          title: title,
          padding: EdgeInsets.zero,
        ),
      );

  Widget _buildSettingCard(List<Widget> children, bool isDark) {
    final t = context.folio;
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(
          color: t.borderSubtle,
          width: FolioMetrics.hairline,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _buildThemeModeTile(AppLocalizations l10n, bool isDark) {
    final mode = ref.watch(themeModeProvider);
    final t = context.folio;
    final options = [
      (ThemeMode.system, l10n.themeSystem, Icons.brightness_auto_rounded),
      (ThemeMode.light, l10n.themeLight, Icons.light_mode_rounded),
      (ThemeMode.dark, l10n.themeDark, Icons.dark_mode_rounded),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.palette_outlined, size: 19, color: t.signalCoral),
              const SizedBox(width: 10),
              Text(
                l10n.themeTitle,
                style: FolioTypography.display(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: t.inkPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: t.surfaceElevated,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            child: Row(
              children: options.map((opt) {
                final (optMode, optLabel, optIcon) = opt;
                final selected = mode == optMode;
                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => ref.read(themeModeProvider.notifier).setMode(optMode),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: selected ? t.contrastBlock : Colors.transparent,
                        borderRadius: BorderRadius.circular(
                          FolioMetrics.midRadius - 4,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            optIcon,
                            size: 15,
                            color: selected ? t.contrastInk : t.inkSecondary,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              optLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FolioTypography.mono(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: selected ? t.contrastInk : t.inkSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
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
  }) {
    final t = context.folio;
    final effectiveColor = isDestructive ? t.statusDanger : iconColor;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: effectiveColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
                  border: Border.all(
                    color: effectiveColor.withValues(alpha: 0.24),
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: Icon(icon, color: effectiveColor, size: 19),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: FolioTypography.display(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                        color: isDestructive ? t.statusDanger : t.inkPrimary,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: FolioTypography.body(
                          fontSize: 12,
                          color: t.inkMuted,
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
                    color: t.inkMuted,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
