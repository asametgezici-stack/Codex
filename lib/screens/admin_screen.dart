import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/admin_service.dart';
import '../services/user_repair_service.dart';
import 'web/admin/web_admin_screen.dart';

import '../widgets/admin/tabs/admin_dashboard_tab.dart';
import '../widgets/admin/tabs/admin_sales_tab.dart';
import '../widgets/admin/tabs/admin_withdrawals_tab.dart';
import '../widgets/admin/tabs/admin_verification_tab.dart';
import '../widgets/admin/tabs/admin_subscription_tab.dart';
import '../widgets/admin/tabs/admin_store_tab.dart';
import '../widgets/admin/tabs/admin_featured_tab.dart';
import '../widgets/admin/tabs/admin_editor_picks_tab.dart';
import '../widgets/admin/tabs/admin_config_tab.dart';
import '../widgets/admin/tabs/admin_feedback_tab.dart';
import '../widgets/admin/tabs/admin_stats_tab.dart';
import '../widgets/admin/tabs/admin_announcements_tab.dart';
import '../widgets/admin/tabs/admin_users_tab.dart';
import '../widgets/admin/tabs/admin_daily_quote_tab.dart';
import '../widgets/admin/dialogs/multi_language_notification_dialog.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen>
    with SingleTickerProviderStateMixin {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  late TabController _tabController;
  final AdminService _adminService = AdminService();
  final bool _isUploadingLogo = false;
  bool _isFixingData = false;

  bool get isLocalUser => Localizations.localeOf(context).languageCode == 'tr';
  String get currencySym => isLocalUser ? "₺" : "\$";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 14, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // --- ACTIONS ---
  Future<void> _repairSystem() async {
    setState(() => _isFixingData = true);
    try {
      final result = await _adminService.comprehensiveSystemRepair();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(
                "✅ Sistem Onarıldı: ${result['fixedUsers']} kullanıcı düzeltildi."),
            backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.hataE), backgroundColor: Colors.red));
      }
    } finally {
      if (mounted) setState(() => _isFixingData = false);
    }
  }

  Future<void> _createIndexes() async {
    setState(() => _isFixingData = true);
    try {
      await _adminService.repairAllMissingUserProfiles();
      await _adminService.createJoinIndexes();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.countKullaniciGuncellendiRepaired),
            backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.hataE), backgroundColor: Colors.red));
      }
    } finally {
      if (mounted) setState(() => _isFixingData = false);
    }
  }

  Future<void> _repairUserProfiles() async {
    setState(() => _isFixingData = true);
    try {
      final repaired = await UserRepairService.instance.repairAllUserProfiles(
        onProgress: (current, total) {
          debugPrint('🔧 Profil onarımı: $current / $total');
        },
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("✅ $repaired kullanıcı profili onarıldı (Firebase Auth senkronizasyonu)"),
            backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Hata: $e"), backgroundColor: Colors.red));
      }
    } finally {
      if (mounted) setState(() => _isFixingData = false);
    }
  }

  void _showNotificationDialog({String? specificUserId, String? userName}) {
    final titleController = TextEditingController(text: l10n.sistemMesaji);
    final messageController = TextEditingController();
    showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
              title: Text(specificUserId == null
                  ? "TOPLU SİSTEM MESAJI"
                  : "$userName İÇİN ÖZEL MESAJ"),
              content: Column(mainAxisSize: MainAxisSize.min, children: [
                TextField(
                    controller: titleController,
                    decoration: InputDecoration(labelText: l10n.editorPicksTitleLabel, border: OutlineInputBorder())),
                const SizedBox(height: 10),
                TextField(
                    controller: messageController,
                    maxLines: 4,
                    decoration: InputDecoration(labelText: l10n.mesajiniz,
                        border: OutlineInputBorder())),
              ]),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text(l10n.editorPicksCancel)),
                ElevatedButton.icon(
                    onPressed: () async {
                      if (messageController.text.trim().isEmpty) return;
                      Navigator.pop(ctx);
                      setState(() => _isFixingData = true);
                      await _adminService.sendSystemNotification(
                          targetUserIds:
                              specificUserId != null ? [specificUserId] : null,
                          title: titleController.text,
                          message: messageController.text);
                      if (mounted) setState(() => _isFixingData = false);
                    },
                    icon: const Icon(Icons.send),
                    label: Text(l10n.sendAction))
              ],
            ));
  }

  void _showLanguageNotificationDialog() {
    MultiLanguageNotificationDialog.show(
      context,
      adminService: _adminService,
      onLoadingStateChanged: (isFixing) {
        if (mounted) setState(() => _isFixingData = isFixing);
      },
    );
  }



  void _showPackageDialog({DocumentSnapshot? doc}) {
    final coinController = TextEditingController(
        text: doc != null ? doc['amount'].toString() : '');
    final priceController =
        TextEditingController(text: doc != null ? doc['price'].toString() : '');
    final priceUsdController = TextEditingController(
        text: doc != null
            ? (doc.data() as Map)['priceUSD']?.toString() ?? ''
            : '');
    final productIdController = TextEditingController(
        text: doc != null
            ? (doc.data() as Map)['productId']?.toString() ?? ''
            : '');

    showDialog(
      context: context,
      builder: (ctx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          title: Text(
            doc == null ? "YENİ PAKET EKLE" : "PAKETİ DÜZENLE",
            style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 18),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: coinController,
                  keyboardType: TextInputType.number,
                  style: GoogleFonts.outfit(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: l10n.coinMiktari,
                    labelStyle: GoogleFonts.outfit(fontSize: 13),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: GoogleFonts.outfit(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: l10n.fiyatCurrencysym,
                    labelStyle: GoogleFonts.outfit(fontSize: 13),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceUsdController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: GoogleFonts.outfit(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: l10n.fiyat,
                    labelStyle: GoogleFonts.outfit(fontSize: 13),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: productIdController,
                  style: GoogleFonts.outfit(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: l10n.magazaUrunId,
                    labelStyle: GoogleFonts.outfit(fontSize: 13),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                l10n.editorPicksCancel,
                style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                final int? coins = int.tryParse(coinController.text);
                final double? price = double.tryParse(priceController.text);
                if (coins == null || price == null) return;
                await _adminService.addOrUpdateCoinPackage(
                    docId: doc?.id,
                    coins: coins,
                    price: price,
                    priceUSD: double.tryParse(priceUsdController.text),
                    productId: productIdController.text.trim());
                if (ctx.mounted) Navigator.pop(ctx);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                doc == null ? l10n.add.toUpperCase() : l10n.update.toUpperCase(),
                style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return const WebAdminScreen();
    }

    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return Scaffold(body: Center(child: Text(l10n.girisYapmalisiniz)));
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }
        final userData = snapshot.data!.data() as Map<String, dynamic>? ?? {};
        if (userData['role'] != 'admin') {
          return Scaffold(body: Center(child: Text(l10n.yetkisizErisim)));
        }

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.admin_panel_settings_rounded, color: Colors.orange, size: 20),
                ),
                const SizedBox(width: 10),
                Text(
                  l10n.adminPanel,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            backgroundColor: const Color(0xFF0F0E17),
            foregroundColor: Colors.white,
            elevation: 0,
            bottom: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicator: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.withValues(alpha: 0.5), width: 1),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              labelColor: Colors.orange,
              unselectedLabelColor: Colors.white60,
              labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 12),
              unselectedLabelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w500, fontSize: 12),
              tabs: [
                Tab(text: l10n.ozet, icon: const Icon(Icons.dashboard_rounded, size: 18)),
                const Tab(text: "İSTATİSTİK", icon: Icon(Icons.analytics_rounded, size: 18)),
                const Tab(text: "KULLANICILAR", icon: Icon(Icons.people_alt_rounded, size: 18)),
                Tab(text: l10n.satislar, icon: const Icon(Icons.shopping_cart_rounded, size: 18)),
                Tab(text: l10n.odemeler, icon: const Icon(Icons.payments_rounded, size: 18)),
                const Tab(text: "ONAYLAR", icon: Icon(Icons.verified_user_rounded, size: 18)),
                const Tab(text: "ABONELİK", icon: Icon(Icons.workspace_premium_rounded, size: 18)),
                Tab(text: l10n.magaza, icon: const Icon(Icons.store_rounded, size: 18)),
                const Tab(text: "VİTRİN", icon: Icon(Icons.star_rounded, size: 18)),
                Tab(text: l10n.secki, icon: const Icon(Icons.auto_awesome_rounded, size: 18)),
                const Tab(text: "GÜNÜN ALINTISI", icon: Icon(Icons.format_quote_rounded, size: 18)),
                const Tab(text: "DUYURULAR", icon: Icon(Icons.campaign_rounded, size: 18)),
                const Tab(text: "MESAJLAR", icon: Icon(Icons.inbox_rounded, size: 18)),
                const Tab(text: "AYARLAR", icon: Icon(Icons.settings_suggest_rounded, size: 18)),
              ],
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              AdminDashboardTab(
                  isFixingData: _isFixingData,
                  onShowNotification: _showNotificationDialog,
                  onShowLanguageNotification: _showLanguageNotificationDialog,
                  onCreateIndexes: _createIndexes,
                  onRepairSystem: _repairSystem,
                  onRepairUserProfiles: _repairUserProfiles),
              const AdminStatsTab(),
              AdminUsersTab(
                  onShowNotification: (id, name) =>
                      _showNotificationDialog(specificUserId: id, userName: name)),
              AdminSalesTab(currencySym: currencySym),
              AdminWithdrawalsTab(
                  currencySym: currencySym,
                  onApprove: _adminService.approveWithdrawal,
                  onReject: _adminService.rejectWithdrawal),
              AdminVerificationTab(
                  onApprove: _adminService.approveVerification,
                  onShowNotification: (id, name) => _showNotificationDialog(
                      specificUserId: id, userName: name)),
              AdminSubscriptionTab(
                  onApprove: _adminService.approveWriterSubscription,
                  onReject: _adminService.rejectWriterSubscription,
                  onShowNotification: (id, name) => _showNotificationDialog(
                      specificUserId: id, userName: name)),
              AdminStoreTab(
                  onShowDialog: (doc) => _showPackageDialog(doc: doc),
                  onDelete: _adminService.deleteCoinPackage),
              AdminFeaturedTab(
                  isFixingData: _isFixingData,
                  onCleanup: _adminService.cleanupInvalidFeaturedStories,
                  onToggle: _adminService.toggleFeaturedStory),
              const AdminEditorPicksTab(),
              const AdminDailyQuoteTab(),
              const AdminAnnouncementsTab(),
              const AdminFeedbackTab(),
              AdminConfigTab(
                  isUploadingLogo: _isUploadingLogo,
                  onPickLogo: () {},
                  onResetLogo: _adminService.resetLogo,
                  onUpdateGeneral: _adminService.updateGeneralConfig,
                  onUpdateColor: _adminService.updateColorConfig),
            ],
          ),
          floatingActionButton: _tabController.index == 4
              ? FloatingActionButton(
                  onPressed: () => _showPackageDialog(),
                  backgroundColor: Colors.orange,
                  child: const Icon(Icons.add, color: Colors.white))
              : null,
        );
      },
    );
  }
}
