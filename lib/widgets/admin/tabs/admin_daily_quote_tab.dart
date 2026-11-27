import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';

class AdminDailyQuoteTab extends StatefulWidget {
  const AdminDailyQuoteTab({super.key});

  @override
  State<AdminDailyQuoteTab> createState() => _AdminDailyQuoteTabState();
}

class _AdminDailyQuoteTabState extends State<AdminDailyQuoteTab> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _isSeeding = false;
  String _selectedLangCode = 'tr';

  static const List<Map<String, String>> _supportedLanguages = [
    {'code': 'tr', 'name': 'Türkçe', 'flag': '🇹🇷'},
    {'code': 'en', 'name': 'English', 'flag': '🇬🇧'},
    {'code': 'de', 'name': 'Deutsch', 'flag': '🇩🇪'},
    {'code': 'es', 'name': 'Español', 'flag': '🇪🇸'},
    {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
    {'code': 'ru', 'name': 'Русский', 'flag': '🇷🇺'},
    {'code': 'ar', 'name': 'العربية', 'flag': '🇸🇦'},
    {'code': 'pt', 'name': 'Português', 'flag': '🇧🇷'},
    {'code': 'it', 'name': 'Italiano', 'flag': '🇮🇹'},
    {'code': 'ja', 'name': '日本語', 'flag': '🇯🇵'},
    {'code': 'all', 'name': 'Tüm Diller', 'flag': '🌐'},
  ];

  String _getLanguageName(String code) {
    for (final l in _supportedLanguages) {
      if (l['code'] == code) return l['name']!;
    }
    return code.toUpperCase();
  }

  String _getLanguageFlag(String code) {
    for (final l in _supportedLanguages) {
      if (l['code'] == code) return l['flag']!;
    }
    return '🌐';
  }

  // --- MULTI-LANGUAGE SEED SAMPLE QUOTES ---
  final List<Map<String, String>> _sampleQuotes = [
    // Türkçe
    {
      'lang': 'tr',
      'quote': 'Kelimeler gökyüzündeki yıldızlar gibidir; tek başlarına parıldarlar ama bir araya geldiklerinde bir evren yaratırlar.',
      'author': 'Sabahattin Ali',
      'storyTitle': 'Kürk Mantolu Madonna',
    },
    {
      'lang': 'tr',
      'quote': 'İnsan sevmeye başladı mı, yaşamaya da başlar.',
      'author': 'Lev Tolstoy',
      'storyTitle': 'Savaş ve Barış',
    },
    {
      'lang': 'tr',
      'quote': 'Hayatta en kıymetli hediye, bir insanın sana ayırdığı zamandır.',
      'author': 'Oğuz Atay',
      'storyTitle': 'Tutunamayanlar',
    },
    {
      'lang': 'tr',
      'quote': 'Zamanın eli her şeyi yumuşatır, ama hatıraların keskin kenarlarını asla yok edemez.',
      'author': 'Ahmet Hamdi Tanpınar',
      'storyTitle': 'Huzur',
    },
    // English
    {
      'lang': 'en',
      'quote': 'Be yourself; everyone else is already taken.',
      'author': 'Oscar Wilde',
      'storyTitle': 'The Picture of Dorian Gray',
    },
    {
      'lang': 'en',
      'quote': 'There is no greater agony than bearing an untold story inside you.',
      'author': 'Maya Angelou',
      'storyTitle': 'I Know Why the Caged Bird Sings',
    },
    {
      'lang': 'en',
      'quote': 'You cannot find peace by avoiding life.',
      'author': 'Virginia Woolf',
      'storyTitle': 'Mrs Dalloway',
    },
    // Deutsch
    {
      'lang': 'de',
      'quote': 'Es hört doch jeder nur, was er versteht.',
      'author': 'Johann Wolfgang von Goethe',
      'storyTitle': 'Faust',
    },
    // Français
    {
      'lang': 'fr',
      'quote': 'On ne voit bien qu’avec le cœur. L’essentiel est invisible pour les yeux.',
      'author': 'Antoine de Saint-Exupéry',
      'storyTitle': 'Le Petit Prince',
    },
    // Español
    {
      'lang': 'es',
      'quote': 'La vida no es la que uno vivió, sino la que uno recuerda y cómo la recuerda para contarla.',
      'author': 'Gabriel García Márquez',
      'storyTitle': 'Vivir para contarla',
    },
  ];

  Future<void> _seedSampleQuotes() async {
    setState(() => _isSeeding = true);
    try {
      final batch = _firestore.batch();
      final currentUid = FirebaseAuth.instance.currentUser?.uid ?? 'admin';
      final Map<String, Map<String, dynamic>> activeLanguages = {};

      for (var i = 0; i < _sampleQuotes.length; i++) {
        final item = _sampleQuotes[i];
        final docRef = _firestore.collection('daily_quotes').doc();
        final lang = item['lang'] ?? 'tr';
        final isFirstOfLang = !activeLanguages.containsKey(lang);

        batch.set(docRef, {
          'id': docRef.id,
          'quote': item['quote'],
          'author': item['author'],
          'storyTitle': item['storyTitle'],
          'language': lang,
          'storyId': null,
          'coverUrl': null,
          'isActive': isFirstOfLang,
          'createdAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
          'addedBy': currentUid,
        });

        if (isFirstOfLang) {
          activeLanguages[lang] = {
            'quoteId': docRef.id,
            'quote': item['quote'],
            'author': item['author'],
            'storyTitle': item['storyTitle'],
            'language': lang,
            'storyId': null,
            'coverUrl': null,
            'isActive': true,
            'updatedAt': FieldValue.serverTimestamp(),
          };
        }
      }

      // Update app_config/daily_quote with multi-language map and root fallback
      final configRef = _firestore.collection('app_config').doc('daily_quote');
      final trQuote = activeLanguages['tr'] ?? activeLanguages.values.first;

      batch.set(configRef, {
        'quoteId': trQuote['quoteId'],
        'quote': trQuote['quote'],
        'author': trQuote['author'],
        'storyTitle': trQuote['storyTitle'],
        'storyId': null,
        'coverUrl': null,
        'isActive': true,
        'languages': activeLanguages,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      await batch.commit();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Çok dilli örnek alıntılar başarıyla yüklendi ve yayınlandı!'),
            backgroundColor: Colors.green,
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
      if (mounted) setState(() => _isSeeding = false);
    }
  }

  // --- PUBLISH QUOTE TO HOMEPAGE FOR A SPECIFIC LANGUAGE ---
  Future<void> _publishQuote(DocumentSnapshot doc) async {
    try {
      final data = doc.data() as Map<String, dynamic>;
      final quoteId = doc.id;
      final quoteLang = (data['language'] as String?)?.toLowerCase() ?? 'tr';

      final langPayload = {
        'quoteId': quoteId,
        'quote': data['quote'] ?? '',
        'author': data['author'] ?? '',
        'storyTitle': data['storyTitle'] ?? '',
        'storyId': data['storyId'],
        'coverUrl': data['coverUrl'],
        'language': quoteLang,
        'isActive': true,
        'updatedAt': FieldValue.serverTimestamp(),
      };

      Map<String, dynamic> updateData = {
        'languages': {
          quoteLang: langPayload,
        },
        'updatedAt': FieldValue.serverTimestamp(),
      };

      // If published in Turkish or if root has no quote, sync to root fallback
      if (quoteLang == 'tr') {
        updateData.addAll({
          'quoteId': quoteId,
          'quote': data['quote'] ?? '',
          'author': data['author'] ?? '',
          'storyTitle': data['storyTitle'] ?? '',
          'storyId': data['storyId'],
          'coverUrl': data['coverUrl'],
          'isActive': true,
        });
      }

      await _firestore.collection('app_config').doc('daily_quote').set(
        updateData,
        SetOptions(merge: true),
      );

      // Mark this quote active in daily_quotes
      await _firestore.collection('daily_quotes').doc(quoteId).update({
        'isActive': true,
        'publishedAt': FieldValue.serverTimestamp(),
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('🌟 Alıntı [${_getLanguageFlag(quoteLang)} ${_getLanguageName(quoteLang)}] dili için ana sayfada yayınlandı!'),
            backgroundColor: const Color(0xFFFF9800),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Yayınlama hatası: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  // --- TOGGLE PUBLISHED STATUS FOR A LANGUAGE ---
  Future<void> _togglePublishStatusForLang(String langCode, bool currentStatus) async {
    try {
      final newStatus = !currentStatus;
      await _firestore.collection('app_config').doc('daily_quote').set({
        'languages': {
          langCode: {
            'isActive': newStatus,
          },
        },
        if (langCode == 'tr') 'isActive': newStatus,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(newStatus
                ? '✅ ${_getLanguageName(langCode)} dili için alıntı ana sayfada aktif edildi.'
                : '⏸️ ${_getLanguageName(langCode)} dili için alıntı pasife alındı.'),
            backgroundColor: newStatus ? Colors.green : Colors.grey.shade800,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Hata: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  // --- DELETE QUOTE ---
  Future<void> _deleteQuote(String quoteId) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Alıntıyı Sil', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: const Text('Bu alıntıyı havuzdan silmek istediğinize emin misiniz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('İptal', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('Sil', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await _firestore.collection('daily_quotes').doc(quoteId).delete();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Alıntı silindi.'), backgroundColor: Colors.orange),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Silinemedi: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  // --- STORY PICKER MODAL ---
  Future<Map<String, dynamic>?> _openStoryPicker() async {
    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        String query = "";
        return StatefulBuilder(
          builder: (context, setPickerState) {
            final isDark = Theme.of(context).brightness == Brightness.dark;
            return Container(
              height: MediaQuery.of(context).size.height * 0.75,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF14131B) : Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  Center(
                    child: Container(
                      margin: const EdgeInsets.only(top: 12, bottom: 8),
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Row(
                      children: [
                        const Icon(Icons.menu_book_rounded, color: Color(0xFFFF9800)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Platformdaki Kitaplardan Seç',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Kitap veya yazar adı ara...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        filled: true,
                        fillColor: isDark
                            ? Colors.white.withValues(alpha: 0.05)
                            : Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (val) {
                        setPickerState(() => query = val.toLowerCase().trim());
                      },
                    ),
                  ),
                  const Divider(height: 20),
                  Expanded(
                    child: StreamBuilder<QuerySnapshot>(
                      stream: _firestore
                          .collection('stories')
                          .where('isPublished', isEqualTo: true)
                          .limit(50)
                          .snapshots(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        final docs = snapshot.data!.docs.where((d) {
                          final data = d.data() as Map<String, dynamic>;
                          final title = (data['title'] ?? '').toString().toLowerCase();
                          final author = (data['authorName'] ?? '').toString().toLowerCase();
                          if (query.isEmpty) return true;
                          return title.contains(query) || author.contains(query);
                        }).toList();

                        if (docs.isEmpty) {
                          return Center(
                            child: Text(
                              'Eşleşen kitap bulunamadı.',
                              style: GoogleFonts.outfit(color: Colors.grey),
                            ),
                          );
                        }

                        return ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          itemCount: docs.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 8),
                          itemBuilder: (context, i) {
                            final doc = docs[i];
                            final data = doc.data() as Map<String, dynamic>;
                            final title = data['title'] ?? 'Başlıksız';
                            final author = data['authorName'] ?? 'Bilinmeyen Yazar';
                            final coverUrl = data['coverUrl'] as String?;

                            return ListTile(
                              tileColor: isDark
                                  ? Colors.white.withValues(alpha: 0.03)
                                  : Colors.grey.shade50,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: coverUrl != null && coverUrl.isNotEmpty
                                    ? CachedNetworkImage(
                                        imageUrl: coverUrl,
                                        width: 44,
                                        height: 56,
                                        fit: BoxFit.cover,
                                        placeholder: (_, __) => Container(
                                          width: 44,
                                          height: 56,
                                          color: Colors.grey.shade800,
                                        ),
                                        errorWidget: (_, __, ___) => Container(
                                          width: 44,
                                          height: 56,
                                          color: Colors.grey.shade800,
                                          child: const Icon(Icons.book, size: 20),
                                        ),
                                      )
                                    : Container(
                                        width: 44,
                                        height: 56,
                                        color: Colors.orange.withValues(alpha: 0.2),
                                        child: const Icon(Icons.book, color: Colors.orange),
                                      ),
                              ),
                              title: Text(
                                title,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.5,
                                ),
                              ),
                              subtitle: Text(
                                author,
                                style: GoogleFonts.outfit(
                                  fontSize: 12.5,
                                  color: Colors.grey,
                                ),
                              ),
                              trailing: const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 14,
                                color: Color(0xFFFF9800),
                              ),
                              onTap: () {
                                Navigator.pop(ctx, {
                                  'storyId': doc.id,
                                  'title': title,
                                  'author': author,
                                  'coverUrl': coverUrl,
                                });
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // --- CREATE / EDIT QUOTE DIALOG ---
  void _showQuoteDialog({DocumentSnapshot? existingDoc}) {
    final existingData = existingDoc?.data() as Map<String, dynamic>?;

    final quoteController = TextEditingController(text: existingData?['quote'] ?? '');
    final authorController = TextEditingController(text: existingData?['author'] ?? '');
    final storyTitleController = TextEditingController(text: existingData?['storyTitle'] ?? '');

    String selectedLang = existingData?['language'] ?? (_selectedLangCode == 'all' ? 'tr' : _selectedLangCode);
    String? selectedStoryId = existingData?['storyId'];
    String? selectedCoverUrl = existingData?['coverUrl'];
    bool publishNow = true;
    bool isSaving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          final isDark = Theme.of(context).brightness == Brightness.dark;

          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
            backgroundColor: isDark ? const Color(0xFF16151F) : Colors.white,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 540),
              padding: const EdgeInsets.all(22),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF9800).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.format_quote_rounded,
                            color: Color(0xFFFF9800),
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            existingDoc == null ? 'YENİ GÜNÜN ALINTISI' : 'ALINTIYI DÜZENLE',
                            style: GoogleFonts.outfit(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Language Selector Dropdown
                    Text(
                      'Alıntı Dili *',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark ? Colors.white24 : Colors.black12,
                        ),
                        color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey.shade50,
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedLang,
                          isExpanded: true,
                          dropdownColor: isDark ? const Color(0xFF1E1C28) : Colors.white,
                          items: _supportedLanguages
                              .where((l) => l['code'] != 'all')
                              .map((l) => DropdownMenuItem<String>(
                                    value: l['code'],
                                    child: Row(
                                      children: [
                                        Text(l['flag']!, style: const TextStyle(fontSize: 18)),
                                        const SizedBox(width: 10),
                                        Text(
                                          '${l['name']} (${l['code']!.toUpperCase()})',
                                          style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                  ))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) setDialogState(() => selectedLang = val);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Story quick picker button
                    InkWell(
                      onTap: () async {
                        final picked = await _openStoryPicker();
                        if (picked != null) {
                          setDialogState(() {
                            selectedStoryId = picked['storyId'];
                            selectedCoverUrl = picked['coverUrl'];
                            storyTitleController.text = picked['title'] ?? '';
                            authorController.text = picked['author'] ?? '';
                          });
                        }
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF9800).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFFF9800).withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.auto_stories_rounded, color: Color(0xFFFF9800), size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                selectedStoryId != null
                                    ? 'Bağlı Kitap: ${storyTitleController.text} (Değiştir)'
                                    : 'Platformdaki Bir Kitaptan Otomatik Seç',
                                style: GoogleFonts.outfit(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFFFF9800),
                                ),
                              ),
                            ),
                            const Icon(Icons.chevron_right_rounded, color: Color(0xFFFF9800)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Quote Text
                    Text(
                      'Alıntı Metni *',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: quoteController,
                      maxLines: 4,
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                      ),
                      decoration: InputDecoration(
                        hintText: '“İnsan sevmeye başladı mı, yaşamaya da başlar...”',
                        hintStyle: GoogleFonts.cormorantGaramond(fontSize: 15, color: Colors.grey),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        contentPadding: const EdgeInsets.all(12),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Author Name
                    Text(
                      'Yazar Adı *',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: authorController,
                      style: GoogleFonts.outfit(fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Örn: Sabahattin Ali',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Story / Book Title
                    Text(
                      'Kitap / Eser Başlığı',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: storyTitleController,
                      style: GoogleFonts.outfit(fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Örn: Kürk Mantolu Madonna',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Publish immediately checkbox
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Bu Dil İçin Hemen Yayınla [${_getLanguageFlag(selectedLang)} ${_getLanguageName(selectedLang)}]',
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13.5),
                      ),
                      subtitle: Text(
                        'İşaretlenirse bu dildeki kullanıcıların ana sayfasındaki Günün Alıntısı anında bu alıntıyı gösterecektir.',
                        style: GoogleFonts.outfit(fontSize: 11.5, color: Colors.grey),
                      ),
                      value: publishNow,
                      activeThumbColor: const Color(0xFFFF9800),
                      onChanged: (v) => setDialogState(() => publishNow = v),
                    ),
                    const SizedBox(height: 18),

                    // Action buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: Text(
                            'İptal',
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.w600,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: isSaving
                              ? null
                              : () async {
                                  final quoteText = quoteController.text.trim();
                                  final authorText = authorController.text.trim();
                                  final storyText = storyTitleController.text.trim();

                                  if (quoteText.isEmpty || authorText.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Lütfen alıntı metni ve yazar adını giriniz.'),
                                        backgroundColor: Colors.orange,
                                      ),
                                    );
                                    return;
                                  }

                                  setDialogState(() => isSaving = true);
                                  final messenger = ScaffoldMessenger.of(context);
                                  try {
                                    final currentUid =
                                        FirebaseAuth.instance.currentUser?.uid ?? 'admin';

                                    String docId = existingDoc?.id ??
                                        _firestore.collection('daily_quotes').doc().id;

                                    final quoteData = {
                                      'id': docId,
                                      'quote': quoteText,
                                      'author': authorText,
                                      'storyTitle': storyText.isEmpty ? 'Codex' : storyText,
                                      'storyId': selectedStoryId,
                                      'coverUrl': selectedCoverUrl,
                                      'language': selectedLang,
                                      'isActive': publishNow,
                                      'updatedAt': FieldValue.serverTimestamp(),
                                    };

                                    if (existingDoc == null) {
                                      quoteData['createdAt'] = FieldValue.serverTimestamp();
                                      quoteData['addedBy'] = currentUid;
                                    }

                                    await _firestore
                                        .collection('daily_quotes')
                                        .doc(docId)
                                        .set(quoteData, SetOptions(merge: true));

                                    // If publishNow is true, set in app_config/daily_quote under languages.<selectedLang>
                                    if (publishNow) {
                                      final langPayload = {
                                        'quoteId': docId,
                                        'quote': quoteText,
                                        'author': authorText,
                                        'storyTitle': storyText.isEmpty ? 'Codex' : storyText,
                                        'storyId': selectedStoryId,
                                        'coverUrl': selectedCoverUrl,
                                        'language': selectedLang,
                                        'isActive': true,
                                        'updatedAt': FieldValue.serverTimestamp(),
                                      };

                                      Map<String, dynamic> configUpdate = {
                                        'languages': {
                                          selectedLang: langPayload,
                                        },
                                        'updatedAt': FieldValue.serverTimestamp(),
                                      };

                                      if (selectedLang == 'tr') {
                                        configUpdate.addAll({
                                          'quoteId': docId,
                                          'quote': quoteText,
                                          'author': authorText,
                                          'storyTitle': storyText.isEmpty ? 'Codex' : storyText,
                                          'storyId': selectedStoryId,
                                          'coverUrl': selectedCoverUrl,
                                          'isActive': true,
                                        });
                                      }

                                      await _firestore
                                          .collection('app_config')
                                          .doc('daily_quote')
                                          .set(configUpdate, SetOptions(merge: true));
                                    }

                                    if (ctx.mounted) Navigator.pop(ctx);
                                    if (mounted) {
                                      messenger.showSnackBar(
                                        SnackBar(
                                          content: Text(publishNow
                                              ? '🌟 Alıntı kaydedildi ve ${_getLanguageName(selectedLang)} için yayınlandı!'
                                              : '✅ Alıntı havuzuna kaydedildi.'),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    if (mounted) {
                                      messenger.showSnackBar(
                                        SnackBar(
                                          content: Text('Hata: $e'),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  } finally {
                                    if (mounted) setDialogState(() => isSaving = false);
                                  }
                                },
                          icon: isSaving
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.check_rounded, size: 18),
                          label: Text(
                            publishNow ? 'KAYDET VE YAYINLA' : 'HAVUZA KAYDET',
                            style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF9800),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --- LANGUAGE SELECTOR BAR ---
  Widget _buildLanguageSelectorBar(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxWidth < 480;
            if (isCompact) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'HEDEF CİHAZ DİLİ FİLTRESİ',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      color: isDark ? Colors.white60 : Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Cihaz dili seçilen dille eşleşen kullanıcılara gösterilir',
                    style: GoogleFonts.outfit(fontSize: 10.5, color: Colors.grey),
                  ),
                ],
              );
            }
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'HEDEF CİHAZ DİLİ FİLTRESİ',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                    color: isDark ? Colors.white60 : Colors.black54,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'Cihaz dili seçilen dille eşleşen kullanıcılara gösterilir',
                    style: GoogleFonts.outfit(fontSize: 10.5, color: Colors.grey),
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _supportedLanguages.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final lang = _supportedLanguages[index];
              final isSelected = _selectedLangCode == lang['code'];

              return InkWell(
                onTap: () {
                  setState(() => _selectedLangCode = lang['code']!);
                },
                borderRadius: BorderRadius.circular(12),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFFF9800)
                        : (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.04)),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFFFF9800)
                          : (isDark ? Colors.white12 : Colors.black12),
                      width: 1.2,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(lang['flag']!, style: const TextStyle(fontSize: 14)),
                      const SizedBox(width: 6),
                      Text(
                        lang['name']!,
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                          color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // --- FIRESTORE ERROR CARD ---
  Widget _buildFirestoreErrorCard(String errorMsg, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.amber.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.withValues(alpha: 0.5), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.security_rounded, color: Colors.amber, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Firestore Güvenlik Kuralı İzni Gerekli (PERMISSION_DENIED)',
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Uygulama yerel firestore.rules dosyası güncellendi fakat Firebase Console veritabanına henüz deploy edilmediği için okuma izni reddedildi. Kuralları Firebase Console > Firestore Database > Rules alanına yapıştırabilirsiniz.',
            style: GoogleFonts.outfit(fontSize: 11.5, color: isDark ? Colors.white70 : Colors.black87, height: 1.3),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  Clipboard.setData(const ClipboardData(
                    text: "match /daily_quotes/{quoteId} {\n  allow read: if true;\n  allow write: if isSignedIn();\n}",
                  ));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Kural panoya kopyalandı! Firebase Console\'a yapıştırabilirsiniz.')),
                  );
                },
                icon: const Icon(Icons.copy_rounded, size: 14),
                label: const Text('Kuralı Kopyala'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.amber,
                  side: const BorderSide(color: Colors.amber),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Language selector bar
          _buildLanguageSelectorBar(isDark),
          const SizedBox(height: 14),

          // 2. Live Preview Hero Card for selected language
          _buildLivePreviewCard(isDark),
          const SizedBox(height: 20),

          // 3. Action Header
          Row(
            children: [
              Expanded(
                child: Text(
                  _selectedLangCode == 'all'
                      ? 'KAYITLI ALINTILAR HAVUZU (TÜM DİLLER)'
                      : 'KAYITLI ALINTILAR (${_getLanguageFlag(_selectedLangCode)} ${_getLanguageName(_selectedLangCode).toUpperCase()})',
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: () => _showQuoteDialog(),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(
                  'YENİ ALINTI',
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF9800),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 4. Quotes Pool Stream
          StreamBuilder<QuerySnapshot>(
            stream: _firestore
                .collection('daily_quotes')
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return _buildFirestoreErrorCard(snapshot.error.toString(), isDark);
              }

              if (!snapshot.hasData) {
                return const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final allDocs = snapshot.data!.docs;
              final docs = _selectedLangCode == 'all'
                  ? allDocs
                  : allDocs.where((d) {
                      final data = d.data() as Map<String, dynamic>;
                      final lang = (data['language'] as String?)?.toLowerCase() ?? 'tr';
                      return lang == _selectedLangCode;
                    }).toList();

              if (docs.isEmpty) {
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF14131B) : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.format_quote_rounded, size: 48, color: Color(0xFFFF9800)),
                      const SizedBox(height: 12),
                      Text(
                        _selectedLangCode == 'all'
                            ? 'Henüz Kayıtlı Alıntı Bulunmuyor'
                            : '${_getLanguageName(_selectedLangCode)} Dilinde Kayıtlı Alıntı Yok',
                        style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Bu dil için hemen yeni bir alıntı oluşturabilir veya çok dilli örnek seçkiyi tek tıkla yükleyebilirsiniz.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _isSeeding ? null : _seedSampleQuotes,
                        icon: _isSeeding
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                              )
                            : const Icon(Icons.download_rounded, size: 18),
                        label: Text(
                          _isSeeding ? 'Yükleniyor...' : 'Çok Dilli Örnek Alıntıları Yükle (6 Dil)',
                          style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: docs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  return _buildQuotePoolCard(doc, isDark);
                },
              );
            },
          ),
        ],
      ),
    );
  }

  // --- LIVE PREVIEW CARD ---
  Widget _buildLivePreviewCard(bool isDark) {
    return StreamBuilder<DocumentSnapshot>(
      stream: _firestore.collection('app_config').doc('daily_quote').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _buildFirestoreErrorCard(snapshot.error.toString(), isDark);
        }

        final rootData = snapshot.data?.data() as Map<String, dynamic>?;
        final languages = rootData?['languages'] as Map<String, dynamic>?;

        final targetLang = _selectedLangCode == 'all' ? 'tr' : _selectedLangCode;
        final Map<String, dynamic>? langData = (languages != null && languages[targetLang] is Map<String, dynamic>)
            ? (languages[targetLang] as Map<String, dynamic>)
            : null;

        final bool hasLangSpecific = langData != null && (langData['quote'] as String?)?.isNotEmpty == true;
        final bool isLive = hasLangSpecific
            ? (langData['isActive'] ?? true)
            : ((rootData?['isActive'] ?? true) && (rootData?['quote'] != null));

        final String quote = hasLangSpecific
            ? (langData['quote'] ?? '')
            : (rootData?['quote'] ??
                '“Kelimeler gökyüzündeki yıldızlar gibidir; tek başlarına parıldarlar ama bir araya geldiklerinde bir evren yaratırlar.”');
        final String author = hasLangSpecific
            ? (langData['author'] ?? 'Bilinmeyen Yazar')
            : (rootData?['author'] ?? 'Codex Edebiyat Kulübü');
        final String storyTitle = hasLangSpecific
            ? (langData['storyTitle'] ?? '')
            : (rootData?['storyTitle'] ?? 'Yıldızların Fısıltısı');
        final String? storyId = hasLangSpecific ? langData['storyId'] : rootData?['storyId'];

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [const Color(0xFF231C28), const Color(0xFF16131C)]
                  : [const Color(0xFFFFF9F2), const Color(0xFFFFF0DC)],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFFFF9800).withValues(alpha: isDark ? 0.35 : 0.45),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.06),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        const Icon(Icons.live_tv_rounded, color: Color(0xFFFF9800), size: 18),
                        const SizedBox(width: 8),
                        Text(
                          _getLanguageFlag(targetLang),
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '[${_getLanguageName(targetLang).toUpperCase()}] ŞU AN YAYINDA',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                              color: const Color(0xFFFF9800),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isLive ? Colors.green.withValues(alpha: 0.15) : Colors.red.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isLive ? Colors.green.withValues(alpha: 0.4) : Colors.red.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: isLive ? Colors.greenAccent : Colors.redAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          isLive ? 'YAYINDA (CANLI)' : 'PASİF / GİZLİ',
                          style: GoogleFonts.outfit(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            color: isLive ? Colors.green : Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              if (!hasLangSpecific && _selectedLangCode != 'all') ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, size: 14, color: Colors.blueAccent),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Bu dil için özel alıntı henüz seçilmedi. Cihaz dili ${_getLanguageName(targetLang)} olan kullanıcılara genel varsayılan gösteriliyor.',
                          style: GoogleFonts.outfit(fontSize: 11, color: Colors.blueAccent),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),

              // Quote Text
              Text(
                quote,
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 17,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                  color: isDark ? Colors.white.withValues(alpha: 0.95) : Colors.black87,
                ),
              ),
              const SizedBox(height: 14),

              // Author & Story Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          author,
                          style: GoogleFonts.outfit(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                storyTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: isDark ? Colors.white60 : Colors.black54,
                                ),
                              ),
                            ),
                            if (storyId != null && storyId.isNotEmpty) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.purple.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Kitaba Bağlı',
                                  style: GoogleFonts.outfit(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.purpleAccent,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _togglePublishStatusForLang(targetLang, isLive),
                    icon: Icon(
                      isLive ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                      size: 15,
                    ),
                    label: Text(
                      isLive ? 'Bu Dilde Kaldır' : 'Bu Dilde Yayına Al',
                      style: GoogleFonts.outfit(fontSize: 11.5, fontWeight: FontWeight.w700),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: isLive ? Colors.redAccent : Colors.green,
                      side: BorderSide(
                        color: isLive
                            ? Colors.redAccent.withValues(alpha: 0.5)
                            : Colors.green.withValues(alpha: 0.5),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // --- QUOTE POOL ITEM CARD ---
  Widget _buildQuotePoolCard(DocumentSnapshot doc, bool isDark) {
    final data = doc.data() as Map<String, dynamic>;
    final String quote = data['quote'] ?? '';
    final String author = data['author'] ?? 'Bilinmeyen Yazar';
    final String storyTitle = data['storyTitle'] ?? '';
    final String quoteLang = (data['language'] as String?)?.toLowerCase() ?? 'tr';
    final String? coverUrl = data['coverUrl'];

    return StreamBuilder<DocumentSnapshot>(
      stream: _firestore.collection('app_config').doc('daily_quote').snapshots(),
      builder: (context, activeSnap) {
        final activeData = activeSnap.data?.data() as Map<String, dynamic>?;
        final languages = activeData?['languages'] as Map<String, dynamic>?;
        final langData = languages != null ? languages[quoteLang] as Map<String, dynamic>? : null;

        final bool isCurrentActive =
            (langData?['quoteId'] == doc.id) ||
            (quoteLang == 'tr' && activeData?['quoteId'] == doc.id) ||
            (langData?['quote'] == quote && langData?['author'] == author);

        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF14131B) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isCurrentActive
                  ? const Color(0xFFFF9800)
                  : (isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.08)),
              width: isCurrentActive ? 1.5 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Status Badge & Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Language Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.blue.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                        ),
                        child: Text(
                          '${_getLanguageFlag(quoteLang)} ${quoteLang.toUpperCase()}',
                          style: GoogleFonts.outfit(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            color: Colors.blueAccent,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (isCurrentActive)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF9800).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '★ YAYINDA',
                            style: GoogleFonts.outfit(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFFFF9800),
                            ),
                          ),
                        ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        visualDensity: VisualDensity.compact,
                        onPressed: () => _showQuoteDialog(existingDoc: doc),
                        tooltip: 'Düzenle',
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Colors.redAccent),
                        visualDensity: VisualDensity.compact,
                        onPressed: () => _deleteQuote(doc.id),
                        tooltip: 'Sil',
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Quote Body
              Text(
                quote,
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 15.5,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w600,
                  height: 1.35,
                  color: isDark ? Colors.white.withValues(alpha: 0.9) : Colors.black87,
                ),
              ),
              const SizedBox(height: 10),

              // Author & Story Row + Publish Action
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        if (coverUrl != null && coverUrl.isNotEmpty) ...[
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: CachedNetworkImage(
                              imageUrl: coverUrl,
                              width: 24,
                              height: 32,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                author,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.5,
                                ),
                              ),
                              Text(
                                storyTitle,
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: isCurrentActive ? null : () => _publishQuote(doc),
                    icon: Icon(
                      isCurrentActive ? Icons.check_circle_rounded : Icons.rocket_launch_rounded,
                      size: 14,
                    ),
                    label: Text(
                      isCurrentActive ? 'Yayında' : 'Bu Dilde Yayınla',
                      style: GoogleFonts.outfit(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isCurrentActive
                          ? Colors.grey.shade700
                          : const Color(0xFFFF9800),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
