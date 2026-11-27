import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../services/admin_service.dart';
import '../../../services/user_repair_service.dart';
import '../../../widgets/author_avatar.dart';
import '../../../widgets/user_badge_widget.dart';
import '../../../screens/public_profile_screen.dart';
import '../../../screens/web/profile/web_public_profile_screen.dart';

class AdminUsersTab extends StatefulWidget {
  final Function(String userId, String userName)? onShowNotification;

  const AdminUsersTab({
    super.key,
    this.onShowNotification,
  });

  @override
  State<AdminUsersTab> createState() => _AdminUsersTabState();
}

class _AdminUsersTabState extends State<AdminUsersTab> {
  final AdminService _adminService = AdminService();
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = false;
  String _selectedFilter = 'all'; // all, pioneers, regular, admins, pinned
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _navigateToUserProfile(String userId) {
    if (userId.isEmpty) return;
    if (kIsWeb) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => WebPublicProfileScreen(userId: userId),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PublicProfileScreen(userId: userId),
        ),
      );
    }
  }

  Future<void> _editUserRank(DocumentSnapshot doc) async {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final currentJoinIndex = data['joinIndex'];
    final bool isPinned = data['joinIndexPinned'] == true;
    final userName = data['name'] ?? data['username'] ?? 'Kullanıcı';

    final rankController = TextEditingController(
      text: currentJoinIndex != null ? currentJoinIndex.toString() : '',
    );
    bool shouldPin = isPinned;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.stars_rounded, color: Colors.amber, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Öncü Sırası Düzenle',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    Text(
                      userName,
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Kayıt Sırası (joinIndex):',
                style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 13),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: rankController,
                keyboardType: TextInputType.number,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Örn: 3',
                  prefixIcon: const Icon(Icons.numbers_rounded, color: Colors.orange),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  helperText: 'İlk 1000 sıradaki kullanıcılara "Öncü" rozeti verilir.',
                ),
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                value: shouldPin,
                title: const Text('Bu Sırayı Sabitle / Kilitle (Pin)', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                subtitle: const Text(
                  'Toplu sıralama yeniden hesaplandığında bu kullanıcının sırası değişmez.',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                activeColor: Colors.orange,
                onChanged: (val) {
                  setDialogState(() => shouldPin = val ?? true);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('İptal'),
            ),
            ElevatedButton(
              onPressed: () async {
                final int? newRank = int.tryParse(rankController.text.trim());
                if (newRank == null || newRank < 1) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Geçerli bir pozitif sayı giriniz.')),
                  );
                  return;
                }
                Navigator.pop(ctx);
                setState(() => _isLoading = true);
                final messenger = ScaffoldMessenger.of(context);
                try {
                  await _adminService.updateUserJoinIndex(
                    doc.id,
                    newRank,
                    isPinned: shouldPin,
                  );
                  if (mounted) {
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text('✅ $userName için Öncü sırası #$newRank olarak güncellendi.'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    messenger.showSnackBar(
                      SnackBar(content: Text('Hata: $e'), backgroundColor: Colors.red),
                    );
                  }
                } finally {
                  if (mounted) setState(() => _isLoading = false);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Kaydet & Uygula'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _runSmartChronologicalRanking() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: const [
            Icon(Icons.auto_awesome, color: Colors.amber),
            SizedBox(width: 8),
            Text('Akıllı Kronolojik Sıralama'),
          ],
        ),
        content: const Text(
          'Bu işlem tüm kullanıcıların en eski kayıt tarihlerini (createdAt, joinedAt, en eski hikaye tarihleri) tarar ve en eskiden en yeniye doğru 1-1000 arası Öncü rozetlerini ve tüm kayıt sıralarını kesin kronolojik olarak günceller.\n\nSabitlenmiş (pinned) kullanıcıların sıraları korunur.\n\nDevam etmek istiyor musunuz?',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('İptal')),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
            child: const Text('Sıralamayı Başlat'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isLoading = true);
    try {
      final totalRanked = await _adminService.createJoinIndexes();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ $totalRanked kullanıcı başarıyla kronolojik olarak sıralandı.'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Sıralama hatası: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _runFullProfileRepair() async {
    setState(() => _isLoading = true);
    try {
      final repairedCount = await UserRepairService.instance.repairAllUserProfiles(
        onProgress: (cur, tot) {
          debugPrint('🔧 Profil Onarımı: $cur / $tot');
        },
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ $repairedCount kullanıcı profili ve kayıt sıraları onarıldı.'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Onarım hatası: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _runDeleteTestAccounts() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: const [
            Icon(Icons.delete_sweep_rounded, color: Colors.redAccent),
            SizedBox(width: 8),
            Text('Test Hesaplarını Temizle'),
          ],
        ),
        content: const Text(
          '2025 öncesi eklenmiş yapay test hesapları ve bot verileri veritabanından kalıcı olarak silinecektir.\n\n'
          '✅ Yönetici (Admin) hesapları\n'
          '✅ Sırası sabitlenmiş hesaplar\n'
          '✅ Aktif hikayesi olan yazarlar\n'
          'KORUNUR ve asla silinmez.\n\n'
          'İşlem bittikten sonra tüm gerçek kullanıcılarınız #1, #2, #3... şeklinde kronolojik olarak baştan sıralanacaktır.\n\n'
          'Devam etmek istiyor musunuz?',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('İptal')),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
            child: const Text('Test Hesaplarını Sil ve Sırala'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isLoading = true);
    try {
      final res = await _adminService.deleteTestAccounts();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ ${res['deleted']} test hesabı silindi. ${res['remaining']} gerçek kullanıcı #1\'den başlayarak sıralandı.'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Hata: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _deleteSingleUser(DocumentSnapshot doc) async {
    final data = doc.data() as Map<String, dynamic>;
    final name = (data['name'] as String?)?.trim() ?? 'Kullanıcı';
    final role = data['role'] as String?;
    if (role == 'admin') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Yönetici hesapları silinemez.'), backgroundColor: Colors.red),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Kullanıcıyı Sil'),
        content: Text('$name adlı hesabı veritabanından tamamen silmek istediğinize emin misiniz?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('İptal')),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
            child: const Text('Evet, Sil'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isLoading = true);
    try {
      await _adminService.deleteUser(doc.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('✅ $name hesabı silindi.'), backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Silme hatası: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator(color: Colors.orange));
        }

        final docs = snapshot.data!.docs;
        final totalCount = docs.length;

        int pioneersCount = 0;
        int pinnedCount = 0;
        int adminsCount = 0;

        for (var doc in docs) {
          final data = doc.data() as Map<String, dynamic>;
          final jIndex = data['joinIndex'];
          if (jIndex is int && jIndex > 0 && jIndex <= 1000) pioneersCount++;
          if (data['joinIndexPinned'] == true) pinnedCount++;
          if (data['role'] == 'admin') adminsCount++;
        }

        // Filtreleme ve Arama
        final filteredDocs = docs.where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final name = (data['name'] ?? '').toString().toLowerCase();
          final username = (data['username'] ?? '').toString().toLowerCase();
          final email = (data['email'] ?? '').toString().toLowerCase();
          final uid = doc.id.toLowerCase();
          final joinIndex = data['joinIndex']?.toString() ?? '';
          final isPinned = data['joinIndexPinned'] == true;
          final role = data['role'] ?? 'user';
          final int? jIndexNum = data['joinIndex'] is int ? data['joinIndex'] : int.tryParse(joinIndex);

          // Filtre kontrolü
          if (_selectedFilter == 'pioneers' && (jIndexNum == null || jIndexNum < 1 || jIndexNum > 1000)) {
            return false;
          }
          if (_selectedFilter == 'regular' && (jIndexNum != null && jIndexNum <= 1000)) {
            return false;
          }
          if (_selectedFilter == 'admins' && role != 'admin') {
            return false;
          }
          if (_selectedFilter == 'pinned' && !isPinned) {
            return false;
          }

          // Arama kontrolü
          if (_searchQuery.isNotEmpty) {
            final q = _searchQuery.toLowerCase();
            final matchesRank = q.startsWith('#')
                ? joinIndex == q.replaceAll('#', '')
                : joinIndex == q;
            return name.contains(q) ||
                username.contains(q) ||
                email.contains(q) ||
                uid.contains(q) ||
                matchesRank;
          }

          return true;
        }).toList();

        // Sıralama: joinIndex varsa küçükten büyüğe
        filteredDocs.sort((a, b) {
          final dataA = a.data() as Map<String, dynamic>;
          final dataB = b.data() as Map<String, dynamic>;
          final jA = (dataA['joinIndex'] as num?)?.toInt() ?? 999999;
          final jB = (dataB['joinIndex'] as num?)?.toInt() ?? 999999;
          return jA.compareTo(jB);
        });

        return Stack(
          children: [
            Column(
              children: [
                // 1. ÜST BAŞLIK & İSTATİSTİK KARTLARI
                _buildHeader(isDark, totalCount, pioneersCount, pinnedCount, adminsCount),

                // 2. ARAMA VE FİLTRELEME ÇUBUĞU
                _buildSearchAndFilters(isDark),

                // 3. KULLANICI LİSTESİ
                Expanded(
                  child: filteredDocs.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.person_search_rounded, size: 64, color: isDark ? Colors.white24 : Colors.black26),
                              const SizedBox(height: 12),
                              Text(
                                'Aramanıza uygun kullanıcı bulunamadı.',
                                style: GoogleFonts.outfit(color: isDark ? Colors.white54 : Colors.black54),
                              ),
                            ],
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          itemCount: filteredDocs.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            return _buildUserTile(filteredDocs[index], isDark);
                          },
                        ),
                ),
              ],
            ),
            if (_isLoading)
              Container(
                color: Colors.black.withValues(alpha: 0.5),
                child: const Center(
                  child: Card(
                    color: Color(0xFF1B1B26),
                    child: Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(color: Colors.orange),
                          SizedBox(height: 16),
                          Text(
                            'Kullanıcılar & Öncü Sıralamaları Hesaplanıyor...',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildHeader(bool isDark, int total, int pioneers, int pinned, int admins) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        border: Border(bottom: BorderSide(color: isDark ? Colors.white10 : Colors.black12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.people_alt_rounded, color: Colors.orange, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'KULLANICILAR & ÖNCÜ ROZETİ',
                  style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 0.8),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Kayıt sırası (joinIndex), Öncü rozeti (1-1000) ve kullanıcı profillerini canlı yönetin.',
            style: TextStyle(fontSize: 12, color: isDark ? Colors.white54 : Colors.black54),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _runSmartChronologicalRanking,
                icon: const Icon(Icons.auto_awesome, size: 16),
                label: const Text('Akıllı Kronolojik Sıralama'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  textStyle: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _runDeleteTestAccounts,
                icon: const Icon(Icons.delete_sweep_rounded, size: 16),
                label: const Text('Test Hesaplarını Temizle'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent.shade400,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  textStyle: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _runFullProfileRepair,
                icon: const Icon(Icons.build_rounded, size: 16),
                label: const Text('Tüm Profilleri Onar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  textStyle: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // KPI Mini Cards (Scrollable horizontally to prevent overflow)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildMiniKpi('TOPLAM ÜYE', '$total', Icons.groups_rounded, Colors.blue, isDark),
                const SizedBox(width: 8),
                _buildMiniKpi('ÖNCÜ (#1 - #1000)', '$pioneers', Icons.stars_rounded, Colors.amber, isDark),
                const SizedBox(width: 8),
                _buildMiniKpi('SABİTLENMİŞ SIRA', '$pinned', Icons.push_pin_rounded, Colors.purpleAccent, isDark),
                const SizedBox(width: 8),
                _buildMiniKpi('YÖNETİCİ', '$admins', Icons.admin_panel_settings_rounded, Colors.redAccent, isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniKpi(String label, String value, IconData icon, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1B1B26) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isDark ? Colors.white54 : Colors.black54)),
              Text(value, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w800, color: color)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: isDark ? const Color(0xFF0F1018) : const Color(0xFFF0F2F7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _searchController,
            onChanged: (v) => setState(() => _searchQuery = v.trim()),
            decoration: InputDecoration(
              hintText: 'İsim, @kullanıcıAdı, e-posta veya kayıt sırası ara (örn: #3, ahmet)...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
              filled: true,
              fillColor: isDark ? const Color(0xFF171824) : Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.black12),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.black12),
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Filter Chips (Scrollable horizontally)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip('Tümü', 'all', isDark),
                const SizedBox(width: 6),
                _buildFilterChip('🌟 Öncüler (1-1000)', 'pioneers', isDark),
                const SizedBox(width: 6),
                _buildFilterChip('Normal (1001+)', 'regular', isDark),
                const SizedBox(width: 6),
                _buildFilterChip('👑 Yöneticiler', 'admins', isDark),
                const SizedBox(width: 6),
                _buildFilterChip('📌 Sabitlenmişler', 'pinned', isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value, bool isDark) {
    final isSelected = _selectedFilter == value;
    return ChoiceChip(
      label: Text(label, style: TextStyle(fontSize: 12, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      selected: isSelected,
      selectedColor: Colors.orange.withValues(alpha: 0.2),
      side: BorderSide(color: isSelected ? Colors.orange : (isDark ? Colors.white12 : Colors.black12)),
      onSelected: (selected) {
        if (selected) setState(() => _selectedFilter = value);
      },
    );
  }

  Widget _buildUserTile(DocumentSnapshot doc, bool isDark) {
    final data = doc.data() as Map<String, dynamic>;
    final name = (data['name'] as String?)?.trim() ?? 'Okur';
    final username = (data['username'] as String?)?.trim() ?? '';
    final email = (data['email'] as String?)?.trim() ?? '';
    final profilePic = (data['profilePic'] as String?)?.trim() ?? '';
    final role = (data['role'] as String?) ?? 'user';
    final isPinned = data['joinIndexPinned'] == true;

    final dynamic rawJoinIndex = data['joinIndex'];
    int? joinIndex;
    if (rawJoinIndex is int) {
      joinIndex = rawJoinIndex;
    } else if (rawJoinIndex is num) {
      joinIndex = rawJoinIndex.toInt();
    } else if (rawJoinIndex is String) {
      joinIndex = int.tryParse(rawJoinIndex);
    }

    final bool isPioneer = joinIndex != null && joinIndex > 0 && joinIndex <= 1000;

    // Tarih
    String dateStr = '-';
    final rawDate = data['createdAt'] ?? data['joinedAt'];
    if (rawDate is Timestamp) {
      dateStr = DateFormat('dd.MM.yyyy HH:mm').format(rawDate.toDate());
    } else if (rawDate is int) {
      dateStr = DateFormat('dd.MM.yyyy HH:mm').format(DateTime.fromMillisecondsSinceEpoch(rawDate > 1000000000000 ? rawDate : rawDate * 1000));
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF141522) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isPinned
              ? Colors.purpleAccent.withValues(alpha: 0.4)
              : (isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // 1. Sıralama Rozeti / Rank Badge
              Container(
                width: 64,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                decoration: BoxDecoration(
                  color: isPioneer
                      ? Colors.amber.withValues(alpha: 0.15)
                      : (isDark ? Colors.white10 : Colors.black12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isPioneer ? Colors.amber.withValues(alpha: 0.5) : Colors.transparent,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (isPioneer) const Icon(Icons.stars_rounded, color: Colors.amber, size: 13),
                        const SizedBox(width: 2),
                        Text(
                          joinIndex != null ? '#$joinIndex' : '-',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w800,
                            fontSize: 12.5,
                            color: isPioneer ? Colors.amber.shade700 : (isDark ? Colors.white70 : Colors.black87),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      isPioneer ? 'Öncü' : (joinIndex != null ? 'Normal' : 'Sırasız'),
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: isPioneer ? Colors.amber.shade700 : (isDark ? Colors.white38 : Colors.black45),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),

              // 2. Avatar
              AuthorAvatar(name: name, imageUrl: profilePic, radius: 18, showName: false),
              const SizedBox(width: 10),

              // 3. Kullanıcı Bilgisi
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13.5),
                          ),
                        ),
                        const SizedBox(width: 4),
                        UserBadgeWidget(userData: data, iconSize: 14),
                        if (role == 'admin') ...[
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.redAccent.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text('ADMIN', style: TextStyle(fontSize: 8.5, fontWeight: FontWeight.w900, color: Colors.redAccent)),
                          ),
                        ],
                        if (isPinned) ...[
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.purpleAccent.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.push_pin_rounded, size: 9, color: Colors.purpleAccent),
                                SizedBox(width: 2),
                                Text('SABİT', style: TextStyle(fontSize: 8.5, fontWeight: FontWeight.bold, color: Colors.purpleAccent)),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        if (username.isNotEmpty) ...[
                          Text(
                            username.startsWith('@') ? username : '@$username',
                            style: TextStyle(fontSize: 11.5, color: isDark ? Colors.white70 : Colors.black87),
                          ),
                          Text(
                            ' • ',
                            style: TextStyle(fontSize: 11.5, color: isDark ? Colors.white38 : Colors.black38),
                          ),
                        ],
                        Expanded(
                          child: Text(
                            email.isNotEmpty ? email : 'E-posta Yok (${doc.id.length > 8 ? '${doc.id.substring(0, 8)}...' : doc.id})',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 11, color: isDark ? Colors.white38 : Colors.black45),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(height: 1, color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.06)),
          const SizedBox(height: 6),
          // Alt Satır: Tarih & İşlemler
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 4. Kayıt Tarihi
              Row(
                children: [
                  Icon(Icons.calendar_today_rounded, size: 12, color: isDark ? Colors.white38 : Colors.black38),
                  const SizedBox(width: 4),
                  Text(
                    dateStr,
                    style: GoogleFonts.outfit(fontSize: 11, color: isDark ? Colors.white60 : Colors.black54),
                  ),
                ],
              ),
              // 5. İşlem Butonları
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _editUserRank(doc),
                    icon: const Icon(Icons.edit_rounded, size: 12),
                    label: const Text('Sıra Düzenle'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.orange,
                      side: const BorderSide(color: Colors.orange),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      visualDensity: VisualDensity.compact,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      textStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    icon: const Icon(Icons.open_in_new_rounded, size: 16),
                    visualDensity: VisualDensity.compact,
                    tooltip: 'Profili Görüntüle',
                    onPressed: () => _navigateToUserProfile(doc.id),
                  ),
                  if (widget.onShowNotification != null)
                    IconButton(
                      icon: const Icon(Icons.send_rounded, size: 16),
                      visualDensity: VisualDensity.compact,
                      tooltip: 'Özel Bildirim Gönder',
                      onPressed: () => widget.onShowNotification!(doc.id, name),
                    ),
                  if (role != 'admin' && !isPinned)
                    IconButton(
                      icon: const Icon(Icons.delete_outline_rounded, size: 16, color: Colors.redAccent),
                      visualDensity: VisualDensity.compact,
                      tooltip: 'Kullanıcıyı Sil',
                      onPressed: () => _deleteSingleUser(doc),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
