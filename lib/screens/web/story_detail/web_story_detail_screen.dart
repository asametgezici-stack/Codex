import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../../../utils/category_helper.dart';
import '../../../../utils/web_url_helper.dart';
import '../../../../providers/locale_provider.dart';
import '../../../../providers/theme_mode_provider.dart';

import '../leaderboard/web_leaderboard_screen.dart';
import '../notification/web_notification_screen.dart';
import '../profile/web_public_profile_screen.dart';
import '../web_main_screen.dart';
import 'web_reading_screen.dart';
import '../../../../widgets/auth/login_dialog.dart';

class WebStoryDetailScreen extends ConsumerStatefulWidget {
  final String storyTitle;
  final String imageUrl;
  final String storyId;

  const WebStoryDetailScreen({
    super.key,
    this.storyTitle = '',
    this.imageUrl = '',
    required this.storyId,
  });

  @override
  ConsumerState<WebStoryDetailScreen> createState() => _WebStoryDetailScreenState();
}

class _WebStoryDetailScreenState extends ConsumerState<WebStoryDetailScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? "";
  bool _isInLibrary = false;
  bool _isLiked = false;
  Map<String, dynamic> _unlockedChapters = {};
  final TextEditingController _searchController = TextEditingController();

  static const _accent = Colors.orange;
  static const _maxW = 1440.0;

  @override
  void initState() {
    super.initState();
    _checkInteractions();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onNavigateTab(int index, {String? query}) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(query != null ? {'tab': index, 'query': query} : index);
    } else {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (c) => WebMainScreen(
            isDarkMode: isDark,
            toggleTheme: _toggleTheme,
            initialTabIndex: index,
          ),
        ),
      );
    }
  }

  void _toggleTheme() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    ref.read(themeModeProvider.notifier).setMode(
      isDark ? ThemeMode.light : ThemeMode.dark,
    );
  }

  PreferredSizeWidget _buildTopAppBar(BuildContext context, bool isDark, AppLocalizations l10n) {
    final iconColor = isDark ? Colors.white : Colors.black87;
    final activeLocale = ref.watch(localeProvider) ?? Localizations.localeOf(context);
    final currentLangCode = activeLocale.languageCode.toLowerCase();

    return PreferredSize(
      preferredSize: const Size.fromHeight(88.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.1))),
        ),
        child: Row(
          children: [
            InkWell(
              onTap: () => _onNavigateTab(0),
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/images/logo.png', height: 72, fit: BoxFit.contain),
            ),
            const SizedBox(width: 16),
            IconButton(
              icon: Icon(Icons.arrow_back_rounded, color: iconColor),
              tooltip: l10n.localeName == 'tr' ? 'Geri' : 'Back',
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  _onNavigateTab(0);
                }
              },
            ),
            const SizedBox(width: 8),
            // Search Bar
            Expanded(
              child: Container(
                height: 44,
                margin: const EdgeInsets.only(right: 24),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
                ),
                child: TextField(
                  controller: _searchController,
                  onSubmitted: (val) {
                    if (val.trim().isNotEmpty) {
                      _onNavigateTab(1, query: val.trim());
                    }
                  },
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  ),
                ),
              ),
            ),
            const Spacer(),
            StreamBuilder<DocumentSnapshot>(
              stream: _uid.isEmpty
                  ? null
                  : FirebaseFirestore.instance.collection('users').doc(_uid).snapshots(),
              builder: (context, userSnap) {
                final curUserData = userSnap.data?.data() as Map<String, dynamic>?;
                final int coins = curUserData?['codexCoins'] ?? 0;

                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_uid.isEmpty)
                      Padding(
                        padding: const EdgeInsets.only(right: 15),
                        child: ElevatedButton.icon(
                          onPressed: () => LoginDialog.show(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            elevation: 1,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          icon: const Icon(Icons.login_rounded, size: 16),
                          label: Text(l10n.login, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        ),
                      )
                    else
                      Container(
                        margin: const EdgeInsets.only(right: 15),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.orange.withValues(alpha: 0.4)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.diamond, size: 16, color: Colors.orange),
                            const SizedBox(width: 6),
                            Text("$coins", style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    IconButton(
                      icon: Icon(Icons.emoji_events_outlined, color: iconColor),
                      tooltip: l10n.leaderboard,
                      onPressed: () {
                        WebUrlHelper.setUrl('/leaderboard');
                        WebUrlHelper.setTitle('${l10n.leaderboard} - Codex');
                        Navigator.push(context, MaterialPageRoute(builder: (c) => const WebLeaderboardScreen())).then((_) {
                          WebUrlHelper.replaceUrl('/story?id=${widget.storyId}');
                          WebUrlHelper.setTitle('${widget.storyTitle} - Codex');
                        });
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.notifications_outlined, color: iconColor),
                      tooltip: l10n.notifications,
                      onPressed: () {
                        WebUrlHelper.setUrl('/notifications');
                        WebUrlHelper.setTitle('${l10n.notifications} - Codex');
                        Navigator.push(context, MaterialPageRoute(builder: (c) => const WebNotificationScreen())).then((_) {
                          WebUrlHelper.replaceUrl('/story?id=${widget.storyId}');
                          WebUrlHelper.setTitle('${widget.storyTitle} - Codex');
                        });
                      },
                    ),
                    const SizedBox(width: 6),
                    PopupMenuButton<String>(
                      tooltip: l10n.dilLanguage,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.language, color: iconColor, size: 18),
                            const SizedBox(width: 6),
                            Text(
                              currentLangCode.toUpperCase(),
                              style: TextStyle(color: iconColor, fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.arrow_drop_down, color: iconColor, size: 18),
                          ],
                        ),
                      ),
                      onSelected: (String code) {
                        ref.read(localeProvider.notifier).setLocale(code);
                      },
                      itemBuilder: (context) => kSupportedLanguageCodes.map((code) {
                        final name = kLanguageNames[code] ?? code.toUpperCase();
                        final isSelected = code == currentLangCode;
                        return PopupMenuItem<String>(
                          value: code,
                          child: Row(
                            children: [
                              Text(
                                name,
                                style: TextStyle(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color: isSelected ? Colors.orange : null,
                                ),
                              ),
                              if (isSelected) ...[
                                const Spacer(),
                                const Icon(Icons.check, size: 18, color: Colors.orange),
                              ],
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuestBanner(BuildContext context, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.orange.shade800,
            Colors.deepOrange.shade600,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.lock_outline_rounded, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.webGuestBannerText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: () => LoginDialog.show(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepOrange.shade700,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  l10n.login,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Firestore Interactions ───────────────────────────────
  Future<void> _checkInteractions() async {
    if (_uid.isEmpty || widget.storyId.isEmpty) return;
    try {
      final results = await Future.wait([
        FirebaseFirestore.instance.collection('users').doc(_uid).collection('library').doc(widget.storyId).get(),
        FirebaseFirestore.instance.collection('stories').doc(widget.storyId).collection('likes').doc(_uid).get(),
      ]);
      if (mounted) setState(() { _isInLibrary = results[0].exists; _isLiked = results[1].exists; });
    } catch (_) {}
  }

  Future<void> _toggleLibrary() async {
    if (_uid.isEmpty || widget.storyId.isEmpty) {
      if (_uid.isEmpty) LoginDialog.show(context);
      return;
    }
    final ref = FirebaseFirestore.instance.collection('users').doc(_uid).collection('library').doc(widget.storyId);
    try {
      if (_isInLibrary) { await ref.delete(); } else {
        await ref.set({'addedAt': FieldValue.serverTimestamp(), 'storyId': widget.storyId});
      }
      if (mounted) setState(() => _isInLibrary = !_isInLibrary);
    } catch (_) {}
  }

  Future<void> _toggleLike() async {
    if (_uid.isEmpty || widget.storyId.isEmpty) {
      if (_uid.isEmpty) LoginDialog.show(context);
      return;
    }
    final likeRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId).collection('likes').doc(_uid);
    final statsRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
    try {
      if (_isLiked) {
        await likeRef.delete();
        await statsRef.update({'stats.likes': FieldValue.increment(-1)});
      } else {
        await likeRef.set({'likedAt': FieldValue.serverTimestamp()});
        await statsRef.update({'stats.likes': FieldValue.increment(1)});
      }
      if (mounted) setState(() => _isLiked = !_isLiked);
    } catch (_) {}
  }

  void _startReading(Map<String, dynamic> data) async {
    if (_uid.isEmpty || widget.storyId.isEmpty) {
      if (_uid.isEmpty) LoginDialog.show(context);
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    if (_uid.isNotEmpty) {
      FirebaseFirestore.instance.collection('users').doc(_uid).update({'currentBookId': widget.storyId});
    }
    try {
      String? lastChapterId;
      if (_uid.isNotEmpty) {
        final libDoc = await FirebaseFirestore.instance.collection('users').doc(_uid).collection('library').doc(widget.storyId).get();
        lastChapterId = libDoc.data()?['lastChapterId'];
      }
      final chapSnap = await FirebaseFirestore.instance.collection('stories').doc(widget.storyId).collection('chapters').orderBy('publishedDate').get();
      if (chapSnap.docs.isEmpty) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.noChapters))); return; }

      int idx = lastChapterId != null ? chapSnap.docs.indexWhere((d) => d.id == lastChapterId) : 0;
      if (idx == -1) idx = 0;
      final doc = chapSnap.docs[idx];
      final d = doc.data();
      final chapTitle = d['title'] ?? "";
      if (mounted) {
        WebUrlHelper.setUrl('/read?storyId=${widget.storyId}&chapterId=${doc.id}');
        WebUrlHelper.setTitle('$chapTitle - ${widget.storyTitle} - Codex');
        Navigator.push(context, MaterialPageRoute(builder: (_) => WebReadingScreen(
          storyTitle: widget.storyTitle, chapterTitle: chapTitle, chapterContent: d['content'] ?? "",
          storyId: widget.storyId, chapterId: doc.id, imageUrl: widget.imageUrl,
          chapterIndex: idx, authorId: data['authorId'] ?? "", authorName: data['authorName'] ?? "",
        ))).then((_) {
          WebUrlHelper.replaceUrl('/story?id=${widget.storyId}');
          WebUrlHelper.setTitle('${widget.storyTitle} - Codex');
        });
      }
    } catch (e) { debugPrint("Start reading error: $e"); }
  }

  void _openChapter(int i, Map<String, dynamic> d, String cid, String aid, String aname) {
    if (_uid.isEmpty || widget.storyId.isEmpty) {
      if (_uid.isEmpty) LoginDialog.show(context);
      return;
    }
    final chapTitle = d['title'] ?? "";
    WebUrlHelper.setUrl('/read?storyId=${widget.storyId}&chapterId=$cid');
    WebUrlHelper.setTitle('$chapTitle - ${widget.storyTitle} - Codex');
    Navigator.push(context, MaterialPageRoute(builder: (_) => WebReadingScreen(
      storyTitle: widget.storyTitle, chapterTitle: chapTitle, chapterContent: d['content'] ?? "",
      storyId: widget.storyId, chapterId: cid, imageUrl: widget.imageUrl,
      chapterIndex: i, authorId: aid, authorName: aname,
    ))).then((_) {
      WebUrlHelper.replaceUrl('/story?id=${widget.storyId}');
      WebUrlHelper.setTitle('${widget.storyTitle} - Codex');
    });
  }

  String _fmt(int n) { if (n >= 1000000) return "${(n/1000000).toStringAsFixed(1)}M"; if (n >= 1000) return "${(n/1000).toStringAsFixed(1)}K"; return n.toString(); }
  String _readTime(int w, AppLocalizations l10n) {
    final m = (w / 200).ceil();
    if (m >= 60) {
      return "${m ~/ 60}${l10n.saatSuffix} ${m % 60}${l10n.dakikaSuffix}";
    }
    return "$m ${l10n.dakikaSuffix}";
  }
  String _timeAgo(dynamic ts, BuildContext context) {
    if (ts == null) return "";
    DateTime d;
    if (ts is Timestamp) {
      d = ts.toDate();
    } else {
      return "";
    }
    try {
      final locale = Localizations.localeOf(context).languageCode;
      return timeago.format(d, locale: locale);
    } catch (_) {
      return timeago.format(d, locale: 'en');
    }
  }

  // ─── BUILD ────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final bg = isDark ? const Color(0xFF0A0A0F) : const Color(0xFFF5F6FA);

    if (widget.storyId.isEmpty) {
      return Scaffold(
        backgroundColor: bg,
        appBar: _buildTopAppBar(context, isDark, l10n),
        body: Center(
          child: Text(
            l10n.hikayeBulunamadi,
            style: GoogleFonts.outfit(color: isDark ? Colors.white70 : Colors.black87, fontSize: 16),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: bg,
      appBar: _buildTopAppBar(context, isDark, l10n),
      body: Column(
        children: [
          if (_uid.isEmpty) _buildGuestBanner(context, l10n),
          Expanded(
            child: Row(
              children: [
                // 1. SOL MENÜ (NavigationRail)
                NavigationRail(
                  selectedIndex: null,
                  onDestinationSelected: _onNavigateTab,
                  labelType: NavigationRailLabelType.all,
                  minWidth: 100,
                  destinations: [
                    NavigationRailDestination(
                      icon: const Icon(Icons.home_outlined),
                      selectedIcon: const Icon(Icons.home),
                      label: Text(l10n.homeTab),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.explore_outlined),
                      selectedIcon: const Icon(Icons.explore),
                      label: Text(l10n.explore),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.forum_outlined),
                      selectedIcon: const Icon(Icons.forum),
                      label: Text(l10n.discussionTitle),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.mark_chat_unread_outlined),
                      selectedIcon: const Icon(Icons.mark_chat_unread),
                      label: Text(l10n.messagesTab),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.edit_note_outlined),
                      selectedIcon: const Icon(Icons.edit_note),
                      label: Text(l10n.writeTab),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.book_outlined),
                      selectedIcon: const Icon(Icons.book),
                      label: Text(l10n.library),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.person_outline),
                      selectedIcon: const Icon(Icons.person),
                      label: Text(l10n.profile),
                    ),
                  ],
                ),
                const VerticalDivider(thickness: 1, width: 1),
                // 2. MAIN STORY DETAIL CONTENT
                Expanded(
                  child: StreamBuilder<DocumentSnapshot>(
                    stream: FirebaseFirestore.instance.collection('stories').doc(widget.storyId).snapshots(),
                    builder: (context, snap) {
                      if (!snap.hasData || !snap.data!.exists) return const Center(child: CircularProgressIndicator());
                      final data = snap.data!.data() as Map<String, dynamic>;
                      final stats = data['stats'] as Map<String, dynamic>? ?? {};
                      final rawCover = (data['coverUrl'] ?? data['img'] ?? widget.imageUrl) as String?;
                      final coverUrl = (rawCover != null && rawCover.isNotEmpty && rawCover.startsWith('http'))
                          ? rawCover
                          : 'https://picsum.photos/400/600';
                      final title = data['title'] ?? widget.storyTitle;
                      final authorName = data['authorName'] ?? "Bilinmeyen Yazar";
                      final authorId = data['authorId'] ?? "";
                      final summary = data['summary'] ?? data['blurb'] ?? "";
                      final category = data['category'] ?? "";
                      final tags = (data['tags'] as List? ?? []);
                      final totalWords = (stats['totalWords'] ?? 0) as int;
                      final views = (stats['views'] ?? 0) as int;
                      final likes = (stats['likes'] ?? 0) as int;
                      final totalComments = (stats['totalComments'] ?? stats['comments'] ?? 0) as int;
                      final chapterCount = (stats['chapters'] ?? data['chapterCount'] ?? 0) as int;
                      final isCompleted = data['isCompleted'] == true;
                      final createdAt = data['createdAt'];
                      final characters = (data['mainCharacters'] as List? ?? []);
                      final language = data['language'] ?? 'tr';
                      final isMature = data['isMature'] == true;

                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        WebUrlHelper.setStorySeo(
                          title: title,
                          description: summary.isNotEmpty ? summary : "$title - $authorName tarafından yazılan eser Codex'te.",
                          author: authorName,
                          genre: category,
                          coverUrl: coverUrl,
                          storyId: widget.storyId,
                          langCode: language,
                          rating: (stats['rating'] is num) ? stats['rating'] as num : 5.0,
                          readCount: views,
                        );
                      });

                      return CustomScrollView(
                        slivers: [
                          // ═══ HERO ═══
                          SliverToBoxAdapter(child: _buildHero(coverUrl, title, authorName, authorId, category, isCompleted, isDark, l10n, data)),

                          // ═══ BODY ═══
                          SliverToBoxAdapter(
                            child: Center(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: _maxW),
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(48, 48, 48, 80),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // LEFT (main)
                                      Expanded(flex: 7, child: _buildLeft(data, stats, summary, authorId, authorName, totalWords, isDark, l10n)),
                                      const SizedBox(width: 48),
                                      // RIGHT (sidebar)
                                      SizedBox(width: 360, child: _buildRight(data, stats, views, likes, totalComments, totalWords, chapterCount, tags, characters, authorName, authorId, language, isMature, createdAt, isDark, l10n)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════
  // HERO
  // ═══════════════════════════════════════════════════════════
  Widget _buildHero(String coverUrl, String title, String authorName, String authorId, String category, bool isCompleted, bool isDark, AppLocalizations l10n, Map<String, dynamic> data) {
    final bg = isDark ? const Color(0xFF0A0A0F) : const Color(0xFFF5F6FA);
    return SizedBox(
      height: 480,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // BG Image
          Positioned.fill(
            child: Image.network(coverUrl, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [_accent.shade900, Colors.black])))),
          ),
          // Gradient overlay
          Positioned.fill(
            child: DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
              begin: Alignment.topCenter, end: Alignment.bottomCenter,
              stops: const [0.0, 0.3, 0.7, 1.0],
              colors: [Colors.black.withValues(alpha: 0.6), Colors.black.withValues(alpha: 0.3), Colors.black.withValues(alpha: 0.5), bg],
            ))),
          ),

          // Top bar
          Positioned(top: 0, left: 0, right: 0, child: SafeArea(
            child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: _maxW), child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 64, vertical: 16),
              child: Row(children: [
                const Spacer(),
                _glassBtn(Icons.share_rounded, l10n.share, () {
                  final url = "${Uri.base.origin}/story?id=${widget.storyId}";
                  Clipboard.setData(ClipboardData(text: url));
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.linkCopied)));
                }),
                const SizedBox(width: 12),
                _glassBtn(_isInLibrary ? Icons.bookmark_rounded : Icons.bookmark_add_outlined, _isInLibrary ? l10n.kitaplikta : l10n.library, _toggleLibrary),
              ]),
            ))),
          )),

          // Content
          Positioned(bottom: 0, left: 0, right: 0, child: Center(
            child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: _maxW), child: Padding(
              padding: const EdgeInsets.fromLTRB(64, 0, 64, 0),
              child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                // Cover poster
                Hero(
                  tag: "story_cover_${widget.storyId}",
                  child: Container(
                    width: 200, height: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.5), blurRadius: 40, offset: const Offset(0, 20))],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            coverUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: Colors.grey[900],
                              child: const Center(child: Icon(Icons.broken_image_rounded, color: Colors.white24, size: 40)),
                            ),
                          ),
                        if (isCompleted)
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green.withValues(alpha: 0.9),
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(16),
                                  bottomLeft: Radius.circular(16),
                                ),
                              ),
                              child: Text(l10n.completed, style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                          ),
                        // Top-Left Badges Stack on Poster
                        Positioned(
                          top: 8,
                          left: 8,
                          child: Row(
                            children: [
                              if (data['isOriginal'] == true || authorId == "codex_library_official")
                                Container(
                                  margin: const EdgeInsets.only(right: 4),
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.7),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.amber.withValues(alpha: 0.85),
                                      width: 1.2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(color: Colors.amber.withValues(alpha: 0.25), blurRadius: 6),
                                    ],
                                  ),
                                  child: Image.asset(
                                    'assets/images/logo1.png',
                                    height: 13,
                                    width: 13,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              if (data['coAuthorIds'] != null && (data['coAuthorIds'] as List).isNotEmpty)
                                Container(
                                  margin: const EdgeInsets.only(right: 4),
                                  padding: const EdgeInsets.all(2),
                                  width: 23,
                                  height: 23,
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.7),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.orangeAccent.withValues(alpha: 0.85),
                                      width: 1.2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(color: Colors.orangeAccent.withValues(alpha: 0.3), blurRadius: 6),
                                    ],
                                  ),
                                  child: ClipOval(
                                    child: Image.asset(
                                      'assets/images/duet_badge_new.png',
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => const Icon(
                                        Icons.people_alt_rounded,
                                        size: 13,
                                        color: Colors.orangeAccent,
                                      ),
                                    ),
                                  ),
                                ),
                              if (data['storyFormat'] == 'interactive')
                                Container(
                                  margin: const EdgeInsets.only(right: 4),
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.7),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.orangeAccent.withValues(alpha: 0.85),
                                      width: 1.2,
                                    ),
                                  ),
                                  child: const Icon(Icons.account_tree_rounded, color: Colors.white, size: 12),
                                ),
                              if (data['hasAudio'] == true || data['isAudio'] == true || data['audioUrl'] != null)
                                Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.7),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.tealAccent.withValues(alpha: 0.85),
                                      width: 1.2,
                                    ),
                                  ),
                                  child: const Icon(Icons.headphones, color: Colors.tealAccent, size: 12),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ),
                const SizedBox(width: 40),
                // Info
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (category.isNotEmpty) _badge(CategoryHelper.getTranslatedCategoryWithL10n(l10n, category), _accent),
                      if (data['isOriginal'] == true || authorId == "codex_library_official")
                        _badge(l10n.codexOriginals, Colors.amber),
                      if (data['coAuthorIds'] != null && (data['coAuthorIds'] as List).isNotEmpty)
                        _badge(l10n.duetBadge, Colors.orangeAccent),
                      if (data['storyFormat'] == 'interactive')
                        _badge(l10n.interaktifUpper, Colors.orangeAccent),
                      if (data['hasAudio'] == true || data['isAudio'] == true || data['audioUrl'] != null)
                        _badge(l10n.sesli, Colors.tealAccent),
                      _badge(isCompleted ? l10n.completed : l10n.ongoing, isCompleted ? Colors.green : Colors.orange),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(title, maxLines: 3, overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.merriweather(fontSize: 42, fontWeight: FontWeight.w900, color: Colors.white, height: 1.2, letterSpacing: -0.5,
                      shadows: [Shadow(color: Colors.black.withValues(alpha: 0.5), blurRadius: 20)])),
                  const SizedBox(height: 16),
                  _authorChip(authorName, authorId),
                  const SizedBox(height: 24),
                ])),
              ]),
            )),
          )),
        ],
      ),
    );
  }

  Widget _glassBtn(IconData icon, String label, VoidCallback onTap) => InkWell(
    onTap: onTap, borderRadius: BorderRadius.circular(100),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(100), border: Border.all(color: Colors.white.withValues(alpha: 0.12))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: Colors.white, size: 17), const SizedBox(width: 8),
        Text(label, style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
      ]),
    ),
  );

  Widget _badge(String text, Color c) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(color: c.withValues(alpha: 0.85), borderRadius: BorderRadius.circular(8)),
    child: Text(text, style: GoogleFonts.outfit(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
  );

  Widget _authorChip(String name, String id) => FutureBuilder<DocumentSnapshot>(
    future: id.isNotEmpty ? FirebaseFirestore.instance.collection('users').doc(id).get() : null,
    builder: (ctx, snap) {
      String? photo;
      if (snap.hasData && snap.data!.exists) { final u = snap.data!.data() as Map<String, dynamic>; photo = u['profileImageUrl'] ?? u['photoURL']; }
      return InkWell(
        onTap: id.isNotEmpty ? () {
          WebUrlHelper.setUrl('/user?id=$id');
          WebUrlHelper.setTitle('$name - Codex');
          Navigator.push(context, MaterialPageRoute(builder: (_) => WebPublicProfileScreen(userId: id))).then((_) {
            WebUrlHelper.replaceUrl('/story?id=${widget.storyId}');
            WebUrlHelper.setTitle('${widget.storyTitle} - Codex');
          });
        } : null,
        child: Row(children: [
          CircleAvatar(radius: 16, backgroundColor: _accent, backgroundImage: (photo != null && photo.isNotEmpty && photo.startsWith('http')) ? NetworkImage(photo) : null,
            child: (photo == null || photo.isEmpty || !photo.startsWith('http')) ? const Icon(Icons.person, size: 16, color: Colors.white) : null),
          const SizedBox(width: 12),
          Text(name, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white.withValues(alpha: 0.9))),
        ]),
      );
    },
  );

  // ═══════════════════════════════════════════════════════════
  // ═══════════════════════════════════════════════════════════
  // LEFT COLUMN
  // ═══════════════════════════════════════════════════════════
  Widget _buildLeft(Map<String, dynamic> data, Map<String, dynamic> stats, String summary, String authorId, String authorName, int totalWords, bool isDark, AppLocalizations l10n) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Action row
      Row(children: [
        Expanded(child: ElevatedButton.icon(
          onPressed: () => _startReading(data),
          icon: const Icon(Icons.auto_stories_rounded, size: 22),
          label: Text(l10n.startReading, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w800)),
          style: ElevatedButton.styleFrom(backgroundColor: _accent, foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), elevation: 0),
        )),
        const SizedBox(width: 14),
        _actionBtn(_isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded, _isLiked ? Colors.red : (isDark ? Colors.white60 : Colors.black45), _toggleLike, isDark),
        const SizedBox(width: 10),
        _actionBtn(_isInLibrary ? Icons.bookmark_rounded : Icons.bookmark_add_outlined, _isInLibrary ? _accent : (isDark ? Colors.white60 : Colors.black45), _toggleLibrary, isDark),
      ]),
      const SizedBox(height: 48),

      // Quick stats row (horizontal)
      _quickStats(stats, totalWords, isDark, l10n),
      const SizedBox(height: 48),

      // Summary
      if (summary.isNotEmpty) ...[
        _sectionLabel(l10n.hikayeOzeti),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.05)),
          ),
          child: Text(summary, style: GoogleFonts.merriweather(fontSize: 15, height: 2.0, color: isDark ? Colors.white.withValues(alpha: 0.8) : Colors.black87)),
        ),
        const SizedBox(height: 48),
      ],

      // Chapters
      _sectionLabel(l10n.bolumlerUpper),
      const SizedBox(height: 20),
      _chaptersList(
        authorId,
        authorName,
        isDark,
        l10n,
        isOriginal: data['isOriginal'] == true,
        freeChapters: (data['freeChapters'] as num?)?.toInt() ?? 3,
        chapterPrice: (data['customChapterPrice'] as num?)?.toInt() ?? 5,
      ),
    ]);
  }

  Widget _actionBtn(IconData icon, Color c, VoidCallback onTap, bool isDark) => InkWell(
    onTap: onTap, borderRadius: BorderRadius.circular(14),
    child: Container(padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.black.withValues(alpha: 0.03), borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.05))),
      child: Icon(icon, color: c, size: 22)),
  );

  Widget _quickStats(Map<String, dynamic> stats, int totalWords, bool isDark, AppLocalizations l10n) {
    final items = [
      _QS(Icons.remove_red_eye_outlined, l10n.goruntulenmeStat, _fmt((stats['views'] ?? 0) as int), Colors.cyan),
      _QS(Icons.favorite_outline_rounded, l10n.begeniStat, _fmt((stats['likes'] ?? 0) as int), Colors.red),
      _QS(Icons.chat_bubble_outline_rounded, l10n.yorumStat, _fmt((stats['totalComments'] ?? stats['comments'] ?? 0) as int), Colors.teal),
      _QS(Icons.text_fields_rounded, l10n.kelimeStat, _fmt(totalWords), Colors.orange),
      _QS(Icons.timer_outlined, l10n.okumaStat, _readTime(totalWords, l10n), Colors.blue),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.04)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: items.map((q) => Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(q.icon, size: 20, color: q.color),
          const SizedBox(height: 8),
          Text(q.value, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(q.label, style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey)),
        ])).toList(),
      ),
    );
  }

  Widget _sectionLabel(String t) => Text(t, style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 2));

  // ═══════════════════════════════════════════════════════════
  // RIGHT SIDEBAR
  // ═══════════════════════════════════════════════════════════
  Widget _buildRight(Map<String, dynamic> data, Map<String, dynamic> stats, int views, int likes, int totalComments, int totalWords, int chapterCount, List tags, List characters, String authorName, String authorId, String language, bool isMature, dynamic createdAt, bool isDark, AppLocalizations l10n) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Author
      _authorCard(authorName, authorId, isDark, l10n),
      const SizedBox(height: 20),

      // Tags
      if (tags.isNotEmpty) ...[
        _card(l10n.etiketler, Wrap(spacing: 8, runSpacing: 8, children: tags.map((t) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(color: _accent.withValues(alpha: isDark ? 0.12 : 0.06), borderRadius: BorderRadius.circular(8)),
          child: Text("#$t", style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w700, color: _accent)),
        )).toList()), isDark),
        const SizedBox(height: 20),
      ],

      // Characters
      if (characters.isNotEmpty) ...[
        _card(l10n.anaKarakterler, Wrap(spacing: 8, runSpacing: 8, children: characters.map((c) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(color: Colors.teal.withValues(alpha: isDark ? 0.12 : 0.06), borderRadius: BorderRadius.circular(8)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.person_outline_rounded, size: 14, color: Colors.teal),
            const SizedBox(width: 6),
            Text("$c", style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.teal)),
          ]),
        )).toList()), isDark),
        const SizedBox(height: 20),
      ],

      // Info
      _card(l10n.bilgiler, Column(children: [
        _infoRow(l10n.yayinTarihiLabel, createdAt != null ? _timeAgo(createdAt, context) : "—"),
        _infoRow(l10n.durumLabel, data['isCompleted'] == true ? l10n.completed : l10n.ongoing),
        _infoRow(l10n.dilLabel, _langName(language)),
        _infoRow(l10n.telifLabel, data['copyright'] ?? l10n.allRightsReserved),
        _infoRow(l10n.hedefKitleLabel, data['targetAudience'] ?? l10n.general),
        if (isMature) _infoRow(l10n.yasSiniri, "+18"),
        _infoRow(l10n.bolumSayisi, "$chapterCount"),
      ]), isDark),
      const SizedBox(height: 20),

      // Comments
      _commentsCard(isDark, l10n),
    ]);
  }

  Widget _authorCard(String authorName, String authorId, bool isDark, AppLocalizations l10n) => FutureBuilder<DocumentSnapshot>(
    future: authorId.isNotEmpty ? FirebaseFirestore.instance.collection('users').doc(authorId).get() : null,
    builder: (ctx, snap) {
      String? photo, bio;
      int followers = 0;
      if (snap.hasData && snap.data!.exists) {
        final u = snap.data!.data() as Map<String, dynamic>;
        photo = u['profileImageUrl'] ?? u['photoURL'];
        bio = u['bio'];
        followers = (u['followersCount'] ?? (u['followers'] as List?)?.length ?? 0) as int;
      }
      return _card(l10n.authorLabel, Column(children: [
        InkWell(
          onTap: authorId.isNotEmpty ? () {
            WebUrlHelper.setUrl('/user?id=$authorId');
            WebUrlHelper.setTitle('$authorName - Codex');
            Navigator.push(context, MaterialPageRoute(builder: (_) => WebPublicProfileScreen(userId: authorId))).then((_) {
              WebUrlHelper.replaceUrl('/story?id=${widget.storyId}');
              WebUrlHelper.setTitle('${widget.storyTitle} - Codex');
            });
          } : null,
          child: Row(children: [
            CircleAvatar(radius: 24, backgroundColor: _accent, backgroundImage: (photo != null && photo.isNotEmpty && photo.startsWith('http')) ? NetworkImage(photo) : null,
              child: (photo == null || photo.isEmpty || !photo.startsWith('http')) ? const Icon(Icons.person, size: 24, color: Colors.white) : null),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(authorName, style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16)),
              const SizedBox(height: 2),
              Text("$followers ${l10n.followers}", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
            ])),
          ]),
        ),
        if (bio != null && bio.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text(bio, style: GoogleFonts.outfit(fontSize: 13, color: isDark ? Colors.white60 : Colors.black54, height: 1.5), maxLines: 3, overflow: TextOverflow.ellipsis),
        ],
      ]), isDark);
    },
  );

  Widget _card(String title, Widget child, bool isDark) => Container(
    width: double.infinity, padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.04)),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _sectionLabel(title),
      const SizedBox(height: 16),
      child,
    ]),
  );

  Widget _infoRow(String k, String v) => Padding(padding: const EdgeInsets.symmetric(vertical: 7), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    Text(k, style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey)),
    Text(v, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600)),
  ]));

  Widget _commentsCard(bool isDark, AppLocalizations l10n) => StreamBuilder<QuerySnapshot>(
    stream: FirebaseFirestore.instance.collection('stories').doc(widget.storyId).collection('comments').orderBy('createdAt', descending: true).limit(5).snapshots(),
    builder: (ctx, snap) {
      final docs = snap.data?.docs ?? [];
      if (docs.isEmpty) return _card(l10n.yorumlarUpper, Text(l10n.noCommentsYet, style: GoogleFonts.outfit(color: Colors.grey, fontSize: 13)), isDark);
      return _card(l10n.yorumlarUpper, Column(children: [
        ...docs.map((d) {
          final c = d.data() as Map<String, dynamic>;
          final pic = c['userPic'];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              CircleAvatar(radius: 14, backgroundColor: _accent, backgroundImage: (pic != null && pic.toString().isNotEmpty && pic.toString().startsWith('http')) ? NetworkImage(pic) : null,
                child: (pic == null || pic.toString().isEmpty || !pic.toString().startsWith('http')) ? const Icon(Icons.person, size: 14, color: Colors.white) : null),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(c['userName'] ?? l10n.anonim, style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 12)),
                const SizedBox(height: 3),
                Text(c['text'] ?? "", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
              ])),
            ]),
          ); }),
      ]), isDark);
    },
  );

  // ═══════════════════════════════════════════════════════════
  // CHAPTERS LIST
  // ═══════════════════════════════════════════════════════════
  Widget _chaptersList(
    String authorId,
    String authorName,
    bool isDark,
    AppLocalizations l10n, {
    bool isOriginal = false,
    int freeChapters = 3,
    int chapterPrice = 5,
  }) => StreamBuilder<QuerySnapshot>(
    stream: FirebaseFirestore.instance.collection('stories').doc(widget.storyId).collection('chapters').orderBy('publishedDate').snapshots(),
    builder: (context, snap) {
      if (!snap.hasData) return const Center(child: Padding(padding: EdgeInsets.all(40), child: CircularProgressIndicator()));
      final docs = snap.data!.docs;
      if (docs.isEmpty) return Container(
        padding: const EdgeInsets.all(48), decoration: BoxDecoration(color: isDark ? Colors.white.withValues(alpha: 0.02) : Colors.grey.shade50, borderRadius: BorderRadius.circular(16)),
        child: Center(child: Text(l10n.henuzBolumEklenmemis, style: GoogleFonts.outfit(color: Colors.grey, fontSize: 15))),
      );

      final isAuthor = authorId.isNotEmpty && authorId == _uid;

      return Column(children: docs.asMap().entries.map((e) {
        final i = e.key; final doc = e.value; final d = doc.data() as Map<String, dynamic>;
        final wc = (d['wordCount'] ?? 0) as int; final pub = d['publishedDate'];
        final unlockKey = "${widget.storyId}_${doc.id}";
        final bool isUnlocked = _unlockedChapters.containsKey(unlockKey);
        final bool isLocked = isOriginal && i >= freeChapters && !isAuthor && !isUnlocked;

        return Padding(padding: const EdgeInsets.only(bottom: 10), child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _openChapter(i, d, doc.id, authorId, authorName),
            borderRadius: BorderRadius.circular(16),
            hoverColor: isLocked ? Colors.amber.withValues(alpha: 0.05) : _accent.withValues(alpha: 0.03),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isLocked
                    ? (isDark ? Colors.amber.withValues(alpha: 0.03) : Colors.amber.withValues(alpha: 0.02))
                    : (isDark ? Colors.white.withValues(alpha: 0.03) : Colors.white),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isLocked
                      ? Colors.amber.withValues(alpha: 0.25)
                      : (isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.05)),
                ),
              ),
              child: Row(children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isLocked
                          ? [Colors.amber.withValues(alpha: 0.25), Colors.orange.withValues(alpha: 0.1)]
                          : [_accent.withValues(alpha: 0.15), _accent.withValues(alpha: 0.05)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: isLocked
                      ? const Icon(Icons.lock_rounded, color: Colors.orange, size: 20)
                      : Text(
                          "${i+1 < 10 ? '0' : ''}${i+1}",
                          style: GoogleFonts.outfit(color: _accent, fontWeight: FontWeight.w900, fontSize: 16),
                        ),
                ),
                const SizedBox(width: 20),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          d['title'] ?? l10n.bolumParam(i + 1),
                          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 15),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isLocked) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.amber.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.monetization_on_rounded, size: 12, color: Colors.amber),
                              const SizedBox(width: 4),
                              Text(
                                "$chapterPrice Coin",
                                style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.amber.shade700),
                              ),
                            ],
                          ),
                        ),
                      ] else if (isOriginal && i >= freeChapters && (isUnlocked || isAuthor)) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            l10n.localeName == 'tr' ? "Açıldı" : "Unlocked",
                            style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w800, color: Colors.green),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(children: [
                    if (wc > 0) ...[_chapMeta(Icons.text_fields_rounded, "$wc ${l10n.kelimeSuffix}"), const SizedBox(width: 16), _chapMeta(Icons.timer_outlined, _readTime(wc, l10n))],
                    if (pub != null) ...[if (wc > 0) const SizedBox(width: 16), _chapMeta(Icons.calendar_today_rounded, _timeAgo(pub, context))],
                  ]),
                ])),
                Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: _accent.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.play_arrow_rounded, color: _accent, size: 20)),
              ]),
            ),
          ),
        ));
      }).toList());
    },
  );

  Widget _chapMeta(IconData icon, String label) => Row(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, size: 12, color: Colors.grey), const SizedBox(width: 5),
    Text(label, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600)),
  ]);

  String _langName(String code) {
    const m = {'tr':'Türkçe','en':'English','hi':'हिन्दी','ja':'日本語','ko':'한국어','pt':'Português','zh':'中文','ar':'العربية','ru':'Русский','de':'Deutsch','fr':'Français','es':'Español','it':'Italiano'};
    return m[code] ?? code.toUpperCase();
  }
}

class _QS { final IconData icon; final String label; final String value; final Color color; const _QS(this.icon, this.label, this.value, this.color); }
