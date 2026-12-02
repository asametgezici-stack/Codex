import 'dart:io';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import '../../../services/admin_service.dart';
import '../../../services/user_repair_service.dart';
import '../../../services/user_session_stream.dart';
import '../../../theme/app_theme.dart';
import '../../../utils/web_url_helper.dart';
import '../../../widgets/skeleton/skeleton_loaders.dart';
import '../../../widgets/admin/tabs/admin_dashboard_tab.dart';
import '../../../widgets/admin/tabs/admin_sales_tab.dart';
import '../../../widgets/admin/tabs/admin_withdrawals_tab.dart';
import '../../../widgets/admin/tabs/admin_verification_tab.dart';
import '../../../widgets/admin/tabs/admin_subscription_tab.dart';
import '../../../widgets/admin/tabs/admin_store_tab.dart';
import '../../../widgets/admin/tabs/admin_featured_tab.dart';
import '../../../widgets/admin/tabs/admin_editor_picks_tab.dart';
import '../../../widgets/admin/tabs/admin_config_tab.dart';
import '../../../widgets/admin/tabs/admin_feedback_tab.dart';
import '../../../widgets/admin/tabs/admin_stats_tab.dart';
import '../../../widgets/admin/tabs/admin_announcements_tab.dart';
import '../../../widgets/admin/tabs/admin_users_tab.dart';
import '../../../widgets/admin/tabs/admin_daily_quote_tab.dart';
import '../../../widgets/admin/dialogs/multi_language_notification_dialog.dart';

class WebAdminScreen extends StatefulWidget {
  final int initialTabIndex;

  const WebAdminScreen({super.key, this.initialTabIndex = 0});

  @override
  State<WebAdminScreen> createState() => _WebAdminScreenState();
}

class _WebAdminScreenState extends State<WebAdminScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final AdminService _adminService = AdminService();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedTabIndex = 0;
  bool _isFixingData = false;
  bool _isUploadingLogo = false;

  bool get isLocalUser => Localizations.localeOf(context).languageCode == 'tr';
  String get currencySym => isLocalUser ? "₺" : "\$";

  @override
  void initState() {
    super.initState();
    _selectedTabIndex = widget.initialTabIndex;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        WebUrlHelper.setTitle(l10n.yoneticiPaneliCodex);
      }
    });
    WebUrlHelper.setUrl('/admin');
  }

  // --- ACTIONS & DIALOGS ---

  Future<void> _repairSystem() async {
      final l10n = AppLocalizations.of(context)!;
    setState(() => _isFixingData = true);
    try {
      final result = await _adminService.comprehensiveSystemRepair();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.sistemOnarildi("${result['fixedUsers']}")),
          backgroundColor: Colors.green,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isFixingData = false);
    }
  }

  Future<void> _createIndexes() async {
      final l10n = AppLocalizations.of(context)!;
    setState(() => _isFixingData = true);
    try {
      await _adminService.repairAllMissingUserProfiles();
      await _adminService.createJoinIndexes();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.countKullaniciGuncellendiRepaired),
          backgroundColor: Colors.green,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red),
        );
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
          backgroundColor: Colors.green,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Hata: $e"), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isFixingData = false);
    }
  }

  void _showNotificationDialog({String? specificUserId, String? userName}) {
    final l10n = AppLocalizations.of(context)!;
    final titleController = TextEditingController(text: l10n.sistemMesaji);
    final messageController = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          specificUserId == null ? "TOPLU SİSTEM MESAJI" : "$userName İÇİN ÖZEL MESAJ",
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        content: SizedBox(
          width: 500,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: l10n.editorPicksTitleLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: messageController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: l10n.mesajiniz,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.editorPicksCancel),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              final title = titleController.text.trim();
              final message = messageController.text.trim();
              if (message.isEmpty) return;
              Navigator.pop(ctx);
              setState(() => _isFixingData = true);

              try {
                if (specificUserId != null) {
                  await _adminService.sendSystemNotification(
                    targetUserIds: [specificUserId],
                    title: title,
                    message: message,
                  );
                } else {
                  await _adminService.sendSystemNotification(
                    title: title,
                    message: message,
                  );
                }

                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(l10n.countKullaniciyaBildirimGonderildi),
                    backgroundColor: Colors.green,
                  ));
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.redAccent),
                  );
                }
              } finally {
                if (mounted) setState(() => _isFixingData = false);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C5CE7),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            icon: const Icon(Icons.send_rounded, size: 16),
            label: Text(l10n.sendAction),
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

  Future<void> _pickAndUploadLogo() async {
    final l10n = AppLocalizations.of(context)!;
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked == null || !mounted) return;
    setState(() => _isUploadingLogo = true);
    try {
      await _adminService.uploadLogo(kIsWeb ? picked : File(picked.path));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.save), backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.redAccent),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploadingLogo = false);
    }
  }

  void _showPackageDialog({DocumentSnapshot? doc}) {
    final l10n = AppLocalizations.of(context)!;
    final coinController = TextEditingController(text: doc != null ? doc['amount'].toString() : '');
    final priceController = TextEditingController(text: doc != null ? doc['price'].toString() : '');
    final priceUsdController = TextEditingController(
      text: doc != null ? (doc.data() as Map)['priceUSD']?.toString() ?? '' : '',
    );
    final productIdController = TextEditingController(
      text: doc != null ? (doc.data() as Map)['productId']?.toString() ?? '' : '',
    );

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(doc == null ? "YENİ COIN PAKETİ EKLE" : "PAKETİ DÜZENLE", style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: SizedBox(
          width: 480,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: coinController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: l10n.coinMiktari1, border: const OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(labelText: l10n.fiyatCurrencysym1('₺'), border: const OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: priceUsdController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(labelText: l10n.fiyatUsd, border: const OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: productIdController,
                  decoration: InputDecoration(labelText: l10n.magazaUrunIdSku, border: const OutlineInputBorder()),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.editorPicksCancel)),
          ElevatedButton(
            onPressed: () async {
              final int? coins = int.tryParse(coinController.text);
              final double? price = double.tryParse(priceController.text);
              final priceUsd = double.tryParse(priceUsdController.text);
              final productId = productIdController.text.trim().isEmpty ? null : productIdController.text.trim();
              if (coins == null || price == null) return;
              try {
                await _adminService.addOrUpdateCoinPackage(
                  docId: doc?.id,
                  coins: coins,
                  price: price,
                  priceUSD: priceUsd,
                  productId: productId,
                );
                if (ctx.mounted) Navigator.pop(ctx);
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.redAccent),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
            child: Text(l10n.editorPicksSave),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        coinController.dispose();
        priceController.dispose();
        priceUsdController.dispose();
        productIdController.dispose();
      });
    });
  }

  // --- NAVIGATION ITEMS DEFINITION ---
  final List<Map<String, dynamic>> _navCategories = [
    {
      'title': 'GENEL BAKIŞ',
      'items': [
        {'index': 0, 'title': 'Özet & Hızlı Aksiyon', 'icon': Icons.dashboard_rounded},
        {'index': 1, 'title': 'Platform İstatistikleri', 'icon': Icons.analytics_rounded},
        {'index': 12, 'title': 'Kullanıcılar & Öncü Sıralaması', 'icon': Icons.people_alt_rounded},
      ],
    },
    {
      'title': 'FİNANS & MAĞAZA',
      'items': [
        {'index': 2, 'title': 'Satış Raporları', 'icon': Icons.shopping_cart_rounded},
        {'index': 3, 'title': 'Para Çekme Talepleri', 'icon': Icons.payments_rounded},
        {'index': 6, 'title': 'Jeton Paketleri', 'icon': Icons.storefront_rounded},
      ],
    },
    {
      'title': 'MODERASYON & BAŞVURU',
      'items': [
        {'index': 4, 'title': 'Yazar Onayları (Mavi Tik)', 'icon': Icons.verified_user_rounded},
        {'index': 5, 'title': 'Abonelik Başvuruları', 'icon': Icons.workspace_premium_rounded},
        {'index': 9, 'title': 'Geri Bildirimler & İletişim', 'icon': Icons.inbox_rounded},
      ],
    },
    {
      'title': 'VİTRİN & İÇERİK',
      'items': [
        {'index': 7, 'title': 'Ana Sayfa Vitrini', 'icon': Icons.star_rounded},
        {'index': 8, 'title': 'Editörün Seçkileri', 'icon': Icons.auto_awesome_rounded},
        {'index': 13, 'title': 'Günün Alıntısı', 'icon': Icons.format_quote_rounded},
        {'index': 11, 'title': 'Açılış Pop-up Duyuruları', 'icon': Icons.campaign_rounded},
      ],
    },
    {
      'title': 'SİSTEM & YAPILANDIRMA',
      'items': [
        {'index': 10, 'title': 'Sistem & Tema Ayarları', 'icon': Icons.tune_rounded},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_person_rounded, size: 64, color: Colors.orange),
              const SizedBox(height: 16),
              Text(l10n.buPaneleErismekIcin, style: GoogleFonts.outfit(fontSize: 18)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l10n.goBack),
              ),
            ],
          ),
        ),
      );
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: UserSessionStream.instance.streamFor(currentUser.uid),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: CodexTokens.of(context).bgCanvas,
            body: const SingleChildScrollView(child: StoryDetailSkeleton()),
          );
        }

        final tokens = CodexTokens.of(context);
        final userData = snapshot.data!.data() as Map<String, dynamic>? ?? {};
        if (userData['role'] != 'admin') {
          return Scaffold(
            backgroundColor: tokens.bgCanvas,
            body: Center(
              child: Container(
                padding: const EdgeInsets.all(40),
                constraints: const BoxConstraints(maxWidth: 480),
                decoration: BoxDecoration(
                  color: tokens.surfaceCard,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 20),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.gpp_bad_rounded, size: 72, color: Colors.redAccent),
                    const SizedBox(height: 20),
                    Text(l10n.yetkisizErisim, style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(
                      l10n.yoneticiPaneliYalnizcaSistem,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(color: Colors.grey, height: 1.5),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C5CE7),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                      ),
                      child: Text(l10n.anaSayfayaDon),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final isNarrow = MediaQuery.sizeOf(context).width < 920;

        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: tokens.bgCanvas,
          drawer: isNarrow ? Drawer(child: SafeArea(child: _buildSidebar(isDark))) : null,
          body: Column(
            children: [
              // Top Executive Bar
              _buildTopBar(isDark, userData, isNarrow: isNarrow),

              // Main Workspace Split
              Expanded(
                child: Row(
                  children: [
                    // Left Navigation Console
                    if (!isNarrow) _buildSidebar(isDark),

                    // Right Active Management Pane
                    Expanded(
                      child: Container(
                        color: tokens.bgCanvas,
                        child: _buildSelectedTabContent(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTopBar(bool isDark, Map<String, dynamic> userData, {bool isNarrow = false}) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    return Container(
      height: 72,
      padding: EdgeInsets.symmetric(horizontal: isNarrow ? 14 : 28),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        border: Border(
          bottom: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      child: Row(
        children: [
          if (isNarrow) ...[
            IconButton(
              icon: Icon(Icons.menu_rounded, color: tokens.textPrimary),
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            ),
            const SizedBox(width: 6),
          ],
          // Logo & Badge
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFFFF9F43), Color(0xFFFF5252)]),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.admin_panel_settings_rounded, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 14),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "CODEX",
                        style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.2,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.orange.withValues(alpha: 0.4)),
                        ),
                        child: Text(l10n.adminPanel, style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.orange),
                        ),
                      ),
                    ],
                  ),
                  Text(l10n.sistemYonetimDenetlemeIstasyonu, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),

          const Spacer(),

          // Quick Action Tools
          if (_isFixingData) ...[
            const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.orange),
            ),
            const SizedBox(width: 12),
            Text(l10n.islemYapiliyor, style: GoogleFonts.outfit(fontSize: 13, color: Colors.orange)),
            const SizedBox(width: 20),
          ],

          _buildQuickActionBtn(
            icon: Icons.build_circle_outlined,
            label: l10n.sistemiOnar,
            color: Colors.blueAccent,
            onTap: _isFixingData ? null : _repairSystem,
          ),
          const SizedBox(width: 8),

          _buildQuickActionBtn(
            icon: Icons.person_search_rounded,
            label: "Profilleri Onar",
            color: Colors.orangeAccent,
            onTap: _isFixingData ? null : _repairUserProfiles,
          ),
          const SizedBox(width: 8),

          _buildQuickActionBtn(
            icon: Icons.language_rounded,
            label: l10n.dileGoreBildirim,
            color: Colors.amber.shade700,
            onTap: _showLanguageNotificationDialog,
          ),
          const SizedBox(width: 8),

          _buildQuickActionBtn(
            icon: Icons.campaign_rounded,
            label: l10n.topluMesaj,
            color: const Color(0xFF6C5CE7),
            onTap: () => _showNotificationDialog(),
          ),
          const SizedBox(width: 16),

          // Return to Site Button
          OutlinedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.exit_to_app_rounded, size: 16),
            label: Text(l10n.siteyeDon),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionBtn({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback? onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color.withValues(alpha: 0.12),
        foregroundColor: color,
        elevation: 0,
        side: BorderSide(color: color.withValues(alpha: 0.3)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.outfit(fontSize: 12.5, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildSidebar(bool isDark) {
    final tokens = CodexTokens.of(context);
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        border: Border(
          right: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        itemCount: _navCategories.length,
        itemBuilder: (context, catIndex) {
          final cat = _navCategories[catIndex];
          final items = cat['items'] as List<Map<String, dynamic>>;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                child: Text(
                  cat['title'] as String,
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                    color: Colors.grey.shade500,
                  ),
                ),
              ),
              ...items.map((item) {
                final int idx = item['index'] as int;
                final bool isSelected = _selectedTabIndex == idx;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: InkWell(
                    onTap: () => setState(() => _selectedTabIndex = idx),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF6C5CE7).withValues(alpha: 0.15)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: isSelected
                            ? Border.all(color: const Color(0xFF6C5CE7).withValues(alpha: 0.4))
                            : null,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            item['icon'] as IconData,
                            size: 20,
                            color: isSelected
                                ? const Color(0xFF6C5CE7)
                                : (isDark ? Colors.white70 : Colors.black54),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item['title'] as String,
                              style: GoogleFonts.outfit(
                                fontSize: 13.5,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                color: isSelected
                                    ? const Color(0xFF6C5CE7)
                                    : (isDark ? Colors.white : Colors.black87),
                              ),
                            ),
                          ),
                          if (isSelected)
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: Color(0xFF6C5CE7),
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSelectedTabContent() {
      final l10n = AppLocalizations.of(context)!;
    switch (_selectedTabIndex) {
      case 0:
        return AdminDashboardTab(
          isFixingData: _isFixingData,
          onShowNotification: _showNotificationDialog,
          onShowLanguageNotification: _showLanguageNotificationDialog,
          onCreateIndexes: _createIndexes,
          onRepairSystem: _repairSystem,
          onRepairUserProfiles: _repairUserProfiles,
        );
      case 1:
        return const AdminStatsTab();
      case 2:
        return AdminSalesTab(currencySym: currencySym);
      case 3:
        return AdminWithdrawalsTab(
          currencySym: currencySym,
          onApprove: _adminService.approveWithdrawal,
          onReject: _adminService.rejectWithdrawal,
        );
      case 4:
        return AdminVerificationTab(
          onApprove: _adminService.approveVerification,
          onShowNotification: (id, name) =>
              _showNotificationDialog(specificUserId: id, userName: name),
        );
      case 5:
        return AdminSubscriptionTab(
          onApprove: _adminService.approveWriterSubscription,
          onReject: _adminService.rejectWriterSubscription,
          onShowNotification: (id, name) =>
              _showNotificationDialog(specificUserId: id, userName: name),
        );
      case 6:
        return Stack(
          children: [
            AdminStoreTab(
              onShowDialog: (doc) => _showPackageDialog(doc: doc),
              onDelete: _adminService.deleteCoinPackage,
            ),
            Positioned(
              top: 20,
              right: 28,
              child: ElevatedButton.icon(
                onPressed: () => _showPackageDialog(),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(l10n.yeniPaketEkle),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        );
      case 7:
        return AdminFeaturedTab(
          isFixingData: _isFixingData,
          onCleanup: _adminService.cleanupInvalidFeaturedStories,
          onToggle: _adminService.toggleFeaturedStory,
        );
      case 8:
        return const AdminEditorPicksTab();
      case 9:
        return const AdminFeedbackTab();
      case 10:
        return AdminConfigTab(
          isUploadingLogo: _isUploadingLogo,
          onPickLogo: _pickAndUploadLogo,
          onResetLogo: _adminService.resetLogo,
          onUpdateGeneral: _adminService.updateGeneralConfig,
          onUpdateColor: _adminService.updateColorConfig,
        );
      case 11:
        return const AdminAnnouncementsTab();
      case 12:
        return AdminUsersTab(
          onShowNotification: (id, name) =>
              _showNotificationDialog(specificUserId: id, userName: name),
        );
      case 13:
        return const AdminDailyQuoteTab();
      default:
        return Center(child: Text(l10n.sekmeBulunamadi));
    }
  }
}
