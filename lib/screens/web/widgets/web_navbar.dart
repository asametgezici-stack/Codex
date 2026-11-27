import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../story_detail/web_story_detail_screen.dart';
import '../../public_profile_screen.dart';

class WebNavbar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;
  final VoidCallback onLoginTap;
  final bool isLoggedIn;
  final String? userProfilePic;
  final VoidCallback onProfileTap;
  final Function(String)? onSearch;

  const WebNavbar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.onLoginTap,
    required this.isLoggedIn,
    this.userProfilePic,
    required this.onProfileTap,
    this.onSearch,
  });

  @override
  State<WebNavbar> createState() => _WebNavbarState();
}

class _WebNavbarState extends State<WebNavbar> {
  final LayerLink _searchLink = LayerLink();
  OverlayEntry? _overlayEntry;
  Timer? _debounce;
  List<DocumentSnapshot> _searchResults = [];
  bool _isSearching = false;
  final FocusNode _searchFocusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchFocusNode.addListener(() {
      if (!_searchFocusNode.hasFocus) {
        // Delay hiding so that onTap on the overlay can fire first
        Future.delayed(const Duration(milliseconds: 200), () {
          if (mounted && !_searchFocusNode.hasFocus) {
            _hideOverlay();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _hideOverlay();
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (query.trim().isEmpty) {
        setState(() {
          _searchResults = [];
          _isSearching = false;
        });
        _hideOverlay();
        return;
      }
      _performLiveSearch(query.trim());
    });
  }

  Future<void> _performLiveSearch(String query) async {
    setState(() => _isSearching = true);
    try {
      final q = query.toLowerCase();
      
      // 1. Story Search
      final storyQuery = FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .where('title_lowercase', isGreaterThanOrEqualTo: q)
          .where('title_lowercase', isLessThanOrEqualTo: '$q\uf8ff')
          .limit(4)
          .get();

      // 2. User Search - Name Prefix
      final userNameQuery = FirebaseFirestore.instance
          .collection('users')
          .where('name_lowercase', isGreaterThanOrEqualTo: q)
          .where('name_lowercase', isLessThanOrEqualTo: '$q\uf8ff')
          .limit(4)
          .get();

      // 3. User Search - Username Prefix
      final qWithAt = q.startsWith('@') ? q : '@$q';
      final usernameQuery = FirebaseFirestore.instance
          .collection('users')
          .where('username', isGreaterThanOrEqualTo: qWithAt)
          .where('username', isLessThanOrEqualTo: '$qWithAt\uf8ff')
          .limit(4)
          .get();

      // 4. User Search - Keywords (for surname/exact word match)
      final userKeywordQuery = FirebaseFirestore.instance
          .collection('users')
          .where('keywords', arrayContains: q)
          .limit(4)
          .get();

      final results = await Future.wait([storyQuery, userNameQuery, usernameQuery, userKeywordQuery]);
      
      final stories = results[0].docs;
      
      // Combine and deduplicate users
      final combinedUsers = [...results[1].docs, ...results[2].docs, ...results[3].docs];
      final seenUserIds = <String>{};
      final uniqueUsers = combinedUsers.where((doc) => seenUserIds.add(doc.id)).take(4).toList();

      if (mounted) {
        setState(() {
          _searchResults = [...stories, ...uniqueUsers];
          _isSearching = false;
        });
        _showOverlay();
      }
    } catch (e) {
      debugPrint("Live search error: $e");
      if (mounted) setState(() => _isSearching = false);
    }
  }

  void _showOverlay() {
    _hideOverlay();
    if (_searchResults.isEmpty) return;
    
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _hideOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) => Positioned(
        width: 300,
        child: CompositedTransformFollower(
          link: _searchLink,
          showWhenUnlinked: false,
          offset: const Offset(0, 45),
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(12),
            color: Theme.of(context).cardColor,
            child: Container(
              constraints: const BoxConstraints(maxHeight: 500),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
              ),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: _searchResults.length,
                itemBuilder: (context, index) {
                  final doc = _searchResults[index];
                  final data = doc.data() as Map<String, dynamic>;
                  final isUser = doc.reference.path.startsWith('users');
                  
                  return ListTile(
                    dense: true,
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(isUser ? 20 : 4),
                      child: Image.network(
                        isUser ? (data['profilePic'] ?? '') : (data['coverUrl'] ?? ''),
                        width: 32,
                        height: 32,
                        fit: BoxFit.cover,
                        errorBuilder: (c, o, s) => Container(
                          color: Colors.grey[800], 
                          width: 32, 
                          height: 32,
                          child: Icon(isUser ? Icons.person : Icons.book, size: 16, color: Colors.white54),
                        ),
                      ),
                    ),
                    title: Text(
                      data['title'] ?? data['name'] ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      isUser ? (data['username'] ?? '') : (data['authorName'] ?? ''),
                      style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                    ),
                    trailing: Icon(
                      isUser ? Icons.chevron_right : Icons.menu_book_rounded, 
                      size: 14, 
                      color: Colors.grey.withValues(alpha: 0.5),
                    ),
                    onTap: () {
                      _hideOverlay();
                      _searchController.clear();
                      _searchFocusNode.unfocus();
                      
                      if (isUser) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (c) => PublicProfileScreen(userId: doc.id)),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (c) => WebStoryDetailScreen(
                              storyId: doc.id,
                              storyTitle: data['title'] ?? '',
                              imageUrl: data['coverUrl'] ?? data['img'] ?? '',
                            ),
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Basic l10n callback for now, can be expanded
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;

    return Container(
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.95),
        border: Border(bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.1))),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1440),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              children: [
                // Logo
                Image.asset('assets/images/logo.png', height: 110),
                const SizedBox(width: 100),

                // Navigation Links
                Row(
                  children: [
                    _NavButton(
                      title: l10n.home,
                      isSelected: widget.selectedIndex == 0,
                      onTap: () => widget.onItemSelected(0),
                    ),
                    const SizedBox(width: 30),
                    _NavButton(
                      title: l10n.explore,
                      isSelected: widget.selectedIndex == 1,
                      onTap: () => widget.onItemSelected(1),
                    ),
                    const SizedBox(width: 30),
                    _NavButton(
                      title: l10n.write,
                      isSelected: widget.selectedIndex == 2,
                      onTap: () => widget.onItemSelected(2),
                    ),
                    const SizedBox(width: 30),
                    _NavButton(
                      title: l10n.kutuphane,
                      isSelected: widget.selectedIndex == 3,
                      onTap: () => widget.onItemSelected(3),
                    ),
                  ],
                ),

                const Spacer(),

                // Search Bar
                CompositedTransformTarget(
                  link: _searchLink,
                  child: Container(
                    width: 300,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                      decoration: InputDecoration(
                        hintText: l10n.searchHint,
                        prefixIcon: Icon(Icons.search, color: textColor.withValues(alpha: 0.5), size: 20),
                        suffixIcon: _isSearching 
                          ? const Padding(
                              padding: EdgeInsets.all(10.0),
                              child: SizedBox(width: 10, height: 10, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.orange)),
                            )
                          : Padding(
                              padding: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.06),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.08),
                                  ),
                                ),
                                child: Text(
                                  'Ctrl K',
                                  style: GoogleFonts.outfit(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? Colors.white54 : Colors.black45,
                                  ),
                                ),
                              ),
                            ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 8), 
                      ),
                      onChanged: _onSearchChanged,
                      onSubmitted: (value) {
                        _hideOverlay();
                        if (widget.onSearch != null && value.trim().isNotEmpty) {
                          widget.onSearch!(value.trim());
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                // Auth / Profile
                if (widget.isLoggedIn)
                  InkWell(
                    onTap: widget.onProfileTap,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.orange.withValues(alpha: 0.5), width: 1.5),
                        shape: BoxShape.circle,
                      ),
                      child: CircleAvatar(
                        radius: 16,
                        backgroundImage: widget.userProfilePic != null && widget.userProfilePic!.isNotEmpty
                            ? NetworkImage(widget.userProfilePic!)
                            : null,
                        child: (widget.userProfilePic == null || widget.userProfilePic!.isEmpty)
                            ? const Icon(Icons.person, size: 20)
                            : null,
                      ),
                    ),
                  )
                else
                  ElevatedButton(
                    onPressed: widget.onLoginTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    ),
                    child: Text(l10n.login, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavButton({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    
    return InkWell(
      onTap: onTap,
      hoverColor: Colors.transparent,
      splashColor: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.orange : textColor?.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: isSelected ? 20 : 0,
            height: 3,
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}
