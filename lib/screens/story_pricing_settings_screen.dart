import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class StoryPricingSettingsScreen extends StatefulWidget {
  const StoryPricingSettingsScreen({super.key});

  @override
  State<StoryPricingSettingsScreen> createState() => _StoryPricingSettingsScreenState();
}

class _StoryPricingSettingsScreenState extends State<StoryPricingSettingsScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isTurkish = Localizations.localeOf(context).languageCode == 'tr';

    if (user == null) {
      return Scaffold(
        body: Center(child: Text(l10n.pleaseLogin)),
      );
    }

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          l10n.storyPricingSettings,
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore
            .collection('stories')
            .where('authorId', isEqualTo: user.uid)
            .where('isOriginal', isEqualTo: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.orange));
          }

          if (snapshot.hasError) {
            return Center(child: Text(l10n.error(snapshot.error.toString())));
          }

          final docs = snapshot.data?.docs ?? [];

          if (docs.isEmpty) {
            return _buildEmptyState(isDark, isTurkish);
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            physics: const BouncingScrollPhysics(),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;
              final String storyId = doc.id;
              final String title = data['title'] ?? 'Untitled';
              final String? coverUrl = data['coverUrl'];
              final int chapterPrice = data['customChapterPrice'] ?? 5;
              final int discount = data['buyAllDiscount'] ?? 20;

              return _buildStoryPricingCard(
                storyId: storyId,
                title: title,
                coverUrl: coverUrl,
                chapterPrice: chapterPrice,
                discount: discount,
                isDark: isDark,
                isTurkish: isTurkish,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(bool isDark, bool isTurkish) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.teal.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.price_change_rounded,
                size: 64,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              isTurkish ? 'Premium Eseriniz Bulunmuyor' : 'No Premium Stories Yet',
              style: GoogleFonts.outfit(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              isTurkish
                  ? 'Fiyatlandırma ayarlarını düzenlemek için öncelikle yazar portalından ücretli bir orijinal eser yayınlamış olmalısınız.'
                  : 'To configure custom pricing, you must first publish a paid original story from the writer portal.',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: isDark ? Colors.white60 : Colors.black54,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoryPricingCard({
    required String storyId,
    required String title,
    required String? coverUrl,
    required int chapterPrice,
    required int discount,
    required bool isDark,
    required bool isTurkish,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: () => _showEditPricingSheet(
            storyId: storyId,
            title: title,
            currentPrice: chapterPrice,
            currentDiscount: discount,
            isDark: isDark,
            isTurkish: isTurkish,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Cover Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: coverUrl != null
                      ? CachedNetworkImage(
                          imageUrl: coverUrl,
                          width: 60,
                          height: 80,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          width: 60,
                          height: 80,
                          color: Colors.teal.withValues(alpha: 0.1),
                          child: const Icon(Icons.book_rounded, color: Colors.teal),
                        ),
                ),
                const SizedBox(width: 16),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          _buildMiniBadge(
                            icon: Icons.offline_bolt_rounded,
                            label: isTurkish ? '$chapterPrice Coin / Bölüm' : '$chapterPrice Coins / Chapter',
                            color: Colors.amber,
                            isDark: isDark,
                          ),
                          _buildMiniBadge(
                            icon: Icons.percent_rounded,
                            label: isTurkish ? '%$discount Toplu İndirim' : '%$discount Bulk Discount',
                            color: Colors.teal,
                            isDark: isDark,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Edit Icon
                Icon(
                  Icons.edit_note_rounded,
                  color: isDark ? Colors.white60 : Colors.black45,
                  size: 28,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMiniBadge({
    required IconData icon,
    required String label,
    required Color color,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  void _showEditPricingSheet({
    required String storyId,
    required String title,
    required int currentPrice,
    required int currentDiscount,
    required bool isDark,
    required bool isTurkish,
  }) {
    int localPrice = currentPrice;
    int localDiscount = currentDiscount;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (sheetCtx, setSheetState) {
          final int calculatedPricePerChapterWithDiscount = (localPrice * (1.0 - (localDiscount / 100.0))).round();

          return Container(
            padding: EdgeInsets.fromLTRB(24, 16, 24, MediaQuery.of(sheetCtx).viewInsets.bottom + 24),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF14142B) : Colors.white,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Handle
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Header
                Text(
                  isTurkish ? 'Eser Ücretlendirmesi' : 'Story Pricing',
                  style: GoogleFonts.outfit(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: Colors.orangeAccent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 24),

                // Chapter Price Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isTurkish ? 'Bölüm Başına Ücret' : 'Price per Chapter',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white70 : Colors.black87,
                      ),
                    ),
                    Text(
                      isTurkish ? '$localPrice Coin' : '$localPrice Coins',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: Colors.amber,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Chapter Price Slider
                SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: Colors.amber,
                    inactiveTrackColor: isDark ? Colors.white12 : Colors.grey.shade200,
                    thumbColor: Colors.amber,
                    overlayColor: Colors.amber.withValues(alpha: 0.12),
                  ),
                  child: Slider(
                    min: 1,
                    max: 50,
                    divisions: 49,
                    value: localPrice.toDouble(),
                    onChanged: (val) {
                      setSheetState(() {
                        localPrice = val.round();
                      });
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // Bulk/Buy-All Discount Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isTurkish ? 'Toplu Alım İndirimi (Tüm Kitap)' : 'Bulk Discount (Full Book)',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white70 : Colors.black87,
                      ),
                    ),
                    Text(
                      '%$localDiscount',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Bulk/Buy-All Discount Slider
                SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: Colors.teal,
                    inactiveTrackColor: isDark ? Colors.white12 : Colors.grey.shade200,
                    thumbColor: Colors.teal,
                    overlayColor: Colors.teal.withValues(alpha: 0.12),
                  ),
                  child: Slider(
                    min: 0,
                    max: 50,
                    divisions: 10,
                    value: localDiscount.toDouble(),
                    onChanged: (val) {
                      setSheetState(() {
                        localDiscount = val.round();
                      });
                    },
                  ),
                ),
                const SizedBox(height: 24),

                // Pricing Summary Box (Immersive visual card)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.04),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isTurkish ? 'Normal Bölüm Ücreti' : 'Chapter Price',
                            style: GoogleFonts.outfit(fontSize: 13, color: isDark ? Colors.white60 : Colors.black54),
                          ),
                          Text(
                            isTurkish ? '$localPrice Coin' : '$localPrice Coins',
                            style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isTurkish ? 'Toplu Alımda Bölüm Ücreti' : 'Effective Price with Discount',
                            style: GoogleFonts.outfit(fontSize: 13, color: isDark ? Colors.white60 : Colors.black54),
                          ),
                          Text(
                            isTurkish ? '~$calculatedPricePerChapterWithDiscount Coin' : '~$calculatedPricePerChapterWithDiscount Coins',
                            style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.teal),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // Save Button (Scale pulse transition)
                ElevatedButton(
                  onPressed: () async {
                    Navigator.pop(ctx);
                    _showSavingProgress();
                    try {
                      await _firestore.collection('stories').doc(storyId).update({
                        'customChapterPrice': localPrice,
                        'buyAllDiscount': localDiscount,
                      });
                      if (mounted) {
                        final l10n = AppLocalizations.of(context)!;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.fiyatlandirmaGuncellendi),
                            backgroundColor: Colors.teal,
                          ),
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                          final l10n = AppLocalizations.of(context)!;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.hataE)),
                        );
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    minimumSize: const Size(double.infinity, 54),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                  ),
                  child: Text(
                    isTurkish ? 'KAYDET VE UYGULA' : 'SAVE AND APPLY',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showSavingProgress() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const Center(
        child: CircularProgressIndicator(color: Colors.orange),
      ),
    );
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) Navigator.pop(context);
    });
  }
}
