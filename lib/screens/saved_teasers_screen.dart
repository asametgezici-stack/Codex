import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/widgets/common/codex_cached_image.dart';
import 'package:codex_app/widgets/skeleton/skeleton_loaders.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/story_teaser.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import 'teaser_detail_screen.dart';

class SavedTeasersScreen extends StatefulWidget {
  const SavedTeasersScreen({super.key});

  @override
  State<SavedTeasersScreen> createState() => _SavedTeasersScreenState();
}

class _SavedTeasersScreenState extends State<SavedTeasersScreen> {
  final ScrollController _scrollController = ScrollController();
  List<StoryTeaser> _teasers = [];
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  DocumentSnapshot? _lastDoc;
  final String _currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  void initState() {
    super.initState();
    _fetchSavedTeasers();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _fetchSavedTeasers(isInitial: false);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchSavedTeasers({bool isInitial = true}) async {
    if (_currentUserId.isEmpty) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isLoadingMore = false;
        });
      }
      return;
    }
    if (!isInitial && (!_hasMore || _isLoadingMore)) return;
    if (isInitial) {
      _lastDoc = null;
      _hasMore = true;
      _isLoadingMore = false;
    } else {
      setState(() => _isLoadingMore = true);
    }

    Query q = FirebaseFirestore.instance
        .collection('users')
        .doc(_currentUserId)
        .collection('saved_teasers')
        .orderBy('savedAt', descending: true)
        .limit(12);

    if (_lastDoc != null && !isInitial) {
      q = q.startAfterDocument(_lastDoc!);
    }

    try {
      final snapshot = await q.get();
      if (snapshot.docs.isNotEmpty) _lastDoc = snapshot.docs.last;
      if (snapshot.docs.length < 12) _hasMore = false;

      final newTeasers =
          snapshot.docs.map((doc) => StoryTeaser.fromFirestore(doc)).toList();

      if (mounted) {
        setState(() {
          if (isInitial) {
            final seen = <String>{};
            _teasers = newTeasers.where((x) => seen.add(x.id)).toList();
          } else {
            final seen = _teasers.map((x) => x.id).toSet();
            _teasers.addAll(newTeasers.where((x) => seen.add(x.id)));
          }
          _isLoading = false;
          _isLoadingMore = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching saved teasers: $e');
      if (mounted) {
        setState(() {
          if (isInitial) _isLoading = false;
          _isLoadingMore = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    if (_isLoading) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: const SearchResultSkeleton(),
      );
    }

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        elevation: 0,
        leading: FolioIconButton(
          icon: Icons.arrow_back_rounded,
          size: 38,
          borderRadius: 10,
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Text(
              l10n.saved,
              style: FolioTypography.display(
                color: t.inkPrimary,
                fontSize: 21,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(width: 8),
            FolioMonoBadge(
              label: '${_teasers.length}',
              backgroundColor: t.contrastBlock,
              textColor: t.contrastInk,
              borderColor: Colors.transparent,
              fontSize: 9.5,
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(color: t.borderSubtle, height: 1),
        ),
      ),
      body: _teasers.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: FolioBentoCard(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.bookmarks_outlined,
                        color: t.signalCoral,
                        size: 40,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        l10n.noSavedTeasers,
                        textAlign: TextAlign.center,
                        style: FolioTypography.display(
                          color: t.inkSecondary,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          : RefreshIndicator(
              color: t.signalCoral,
              onRefresh: () => _fetchSavedTeasers(isInitial: true),
              child: GridView.builder(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.65,
                ),
                itemCount: _teasers.length + (_isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= _teasers.length) {
                    return Center(
                      child: SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: t.signalCoral,
                        ),
                      ),
                    );
                  }
                  return _buildGridItem(
                    context,
                    _teasers[index],
                    _teasers,
                    index,
                    l10n,
                    t,
                  );
                },
              ),
            ),
    );
  }

  Widget _buildGridItem(
    BuildContext context,
    StoryTeaser teaser,
    List<StoryTeaser> allTeasers,
    int index,
    AppLocalizations l10n,
    FolioTokens t,
  ) {
    Color hexToColor(String hexString) {
      if (hexString.isEmpty) return t.contrastBlock;
      final buffer = StringBuffer();
      if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
      buffer.write(hexString.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    }

    final colors = teaser.gradientColors.map((c) => hexToColor(c)).toList();
    if (colors.length < 2) {
      colors.add(colors.isEmpty ? t.surfaceElevated : colors.first);
    }

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) => TeaserDetailScreen(
              initialTeasers: allTeasers,
              initialIndex: index,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (teaser.backgroundImageUrl != null &&
                  teaser.backgroundImageUrl!.isNotEmpty)
                CodexCachedImage(
                  imageUrl: teaser.backgroundImageUrl!,
                  fit: BoxFit.cover,
                )
              else
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: colors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.15),
                      Colors.black.withValues(alpha: 0.45),
                      Colors.black.withValues(alpha: 0.85),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Icon(
                    Icons.style_rounded,
                    color: t.signalCoral,
                    size: 13,
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: Text(
                    teaser.teaserText,
                    textAlign: TextAlign.center,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.merriweather(
                      color: Colors.white,
                      fontSize: 9,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 6,
                left: 6,
                right: 6,
                child: Row(
                  children: [
                    CodexAvatar(
                      imageUrl: teaser.authorPic,
                      name: teaser.authorName ?? l10n.unknown,
                      radius: 7,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        teaser.authorName ?? l10n.unknown,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FolioTypography.display(
                          color: Colors.white,
                          fontSize: 9.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
