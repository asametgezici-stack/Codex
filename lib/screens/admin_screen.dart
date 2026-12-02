import 'dart:io';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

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
  bool _isUploadingLogo = false;
  bool _isFixingData = false;

  Future<void> _pickAndUploadLogo() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 90,
        maxWidth: 1024,
      );
      if (picked == null) return;
      if (mounted) setState(() => _isUploadingLogo = true);
      await _adminService.uploadLogo(kIsWeb ? picked : File(picked.path));
      messenger.showSnackBar(
        const SnackBar(
          content: Text('✅ Uygulama logosu güncellendi.'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text('Logo yükleme hatası: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isUploadingLogo = false);
    }
  }

  Future<void> _rebuildDiscoveryFeeds() async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _isFixingData = true);
    try {
      final result = await FirebaseFunctions.instance
          .httpsCallable('rebuildDiscoveryFeedsNow')
          .call();
      final data = result.data as Map?;
      final stories = (data?['totalPublished'] as num?)?.toInt() ?? 0;
      final langs = (data?['languagesBuilt'] as num?)?.toInt() ?? 0;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            '✅ Akıllı keşfet akışı yenilendi ($stories hikaye, $langs dil).',
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text('Keşfet akışı güncellenemedi: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isFixingData = false);
    }
  }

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
            SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red));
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
            SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red));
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
    final t = context.folio;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Text(
          specificUserId == null
              ? "TOPLU SİSTEM MESAJI"
              : "$userName İÇİN ÖZEL MESAJ",
          style: FolioTypography.display(color: t.inkPrimary, fontSize: 17),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
              decoration: InputDecoration(
                labelText: l10n.editorPicksTitleLabel,
                labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: messageController,
              maxLines: 4,
              style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
              decoration: InputDecoration(
                labelText: l10n.mesajiniz,
                labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.editorPicksCancel,
              style: FolioTypography.body(color: t.inkSecondary),
            ),
          ),
          FolioTactileButton(
            label: l10n.sendAction,
            leadingIcon: Icons.send_rounded,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            onPressed: () async {
              final title = titleController.text.trim();
              final message = messageController.text.trim();
              if (message.isEmpty) return;
              final messenger = ScaffoldMessenger.of(context);
              Navigator.pop(ctx);
              if (mounted) setState(() => _isFixingData = true);
              try {
                final sentCount = await _adminService.sendSystemNotification(
                  targetUserIds: specificUserId != null ? [specificUserId] : null,
                  title: title.isNotEmpty ? title : l10n.sistemMesaji,
                  message: message,
                );
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      '✅ $sentCount kullanıcıya bildirim gönderildi.',
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              } catch (e) {
                messenger.showSnackBar(
                  SnackBar(
                    content: Text('Bildirim hatası: $e'),
                    backgroundColor: Colors.red,
                  ),
                );
              } finally {
                if (mounted) setState(() => _isFixingData = false);
              }
            },
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleController.dispose();
        messageController.dispose();
      });
    });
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
      builder: (ctx) {
        final t = ctx.folio;
        return AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Text(
            doc == null ? "YENİ PAKET EKLE" : "PAKETİ DÜZENLE",
            style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: coinController,
                  keyboardType: TextInputType.number,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: l10n.coinMiktari,
                    labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: "${l10n.fiyat} (₺ / TRY)",
                    labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceUsdController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: "${l10n.fiyat} (\$ / USD)",
                    labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: productIdController,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: l10n.magazaUrunId,
                    labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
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
                style: FolioTypography.body(color: t.inkSecondary, fontWeight: FontWeight.w600),
              ),
            ),
            FolioTactileButton(
              label: doc == null ? l10n.add.toUpperCase() : l10n.update.toUpperCase(),
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 16),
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
            ),
          ],
        );
      },
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        coinController.dispose();
        priceController.dispose();
        priceUsdController.dispose();
        productIdController.dispose();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return const WebAdminScreen();
    }

    final t = context.folio;
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: Center(
          child: Text(
            l10n.girisYapmalisiniz,
            style: FolioTypography.body(color: t.inkSecondary),
          ),
        ),
      );
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: t.bgCanvas,
            body: const SingleChildScrollView(child: SearchResultSkeleton(count: 6)),
          );
        }
        final userData = snapshot.data!.data() as Map<String, dynamic>? ?? {};
        if (userData['role'] != 'admin') {
          return Scaffold(
            backgroundColor: t.bgCanvas,
            body: Center(
              child: Text(
                l10n.yetkisizErisim,
                style: FolioTypography.body(color: t.statusDanger),
              ),
            ),
          );
        }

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
                    label: folioUpper(context, l10n.adminPanel),
                    backgroundColor: t.contrastBlock,
                    textColor: t.contrastInk,
                    borderColor: t.contrastBlock,
                    fontSize: 12.5,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                  ),
                ),
              ],
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(54),
              child: Container(
                margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: t.surfaceCard,
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  border: Border.all(
                    color: t.borderSubtle,
                    width: FolioMetrics.hairline,
                  ),
                ),
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  indicator: BoxDecoration(
                    color: t.contrastBlock,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  labelColor: t.contrastInk,
                  unselectedLabelColor: t.inkSecondary,
                  labelStyle: FolioTypography.mono(
                    color: t.contrastInk,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                  unselectedLabelStyle: FolioTypography.mono(
                    color: t.inkSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: [
                    Tab(text: l10n.ozet, icon: const Icon(Icons.dashboard_rounded, size: 16)),
                    const Tab(text: "İSTATİSTİK", icon: Icon(Icons.analytics_rounded, size: 16)),
                    const Tab(text: "KULLANICILAR", icon: Icon(Icons.people_alt_rounded, size: 16)),
                    Tab(text: l10n.satislar, icon: const Icon(Icons.shopping_cart_rounded, size: 16)),
                    Tab(text: l10n.odemeler, icon: const Icon(Icons.payments_rounded, size: 16)),
                    const Tab(text: "ONAYLAR", icon: Icon(Icons.verified_user_rounded, size: 16)),
                    const Tab(text: "ABONELİK", icon: Icon(Icons.workspace_premium_rounded, size: 16)),
                    Tab(text: l10n.magaza, icon: const Icon(Icons.store_rounded, size: 16)),
                    const Tab(text: "VİTRİN", icon: Icon(Icons.star_rounded, size: 16)),
                    Tab(text: l10n.secki, icon: const Icon(Icons.auto_awesome_rounded, size: 16)),
                    const Tab(text: "GÜNÜN ALINTISI", icon: Icon(Icons.format_quote_rounded, size: 16)),
                    const Tab(text: "DUYURULAR", icon: Icon(Icons.campaign_rounded, size: 16)),
                    const Tab(text: "MESAJLAR", icon: Icon(Icons.inbox_rounded, size: 16)),
                    const Tab(text: "AYARLAR", icon: Icon(Icons.settings_suggest_rounded, size: 16)),
                  ],
                ),
              ),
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
                  onRepairUserProfiles: _repairUserProfiles,
                  onRebuildDiscoveryFeeds: _rebuildDiscoveryFeeds,
                  onJumpToTab: (idx) => _tabController.animateTo(idx)),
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
                  onPickLogo: _pickAndUploadLogo,
                  onResetLogo: _adminService.resetLogo,
                  onUpdateGeneral: _adminService.updateGeneralConfig,
                  onUpdateColor: _adminService.updateColorConfig),
            ],
          ),
          floatingActionButton: _tabController.index == 7
              ? GestureDetector(
                  onTap: () => _showPackageDialog(),
                  child: Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: t.signalCoral,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: t.contrastBlock, width: 1.5),
                    ),
                    child: const Icon(Icons.add_rounded, color: Colors.white, size: 26),
                  ),
                )
              : null,
        );
      },
    );
  }
}
