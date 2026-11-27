import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widgets/explore_sidebar.dart';
import 'widgets/explore_grid.dart';
import '../../public_profile_screen.dart';
import '../../../widgets/web/web_ad_banner.dart';
import '../../../utils/web_url_helper.dart';
import '../../../utils/category_helper.dart';

class WebExploreScreen extends StatefulWidget {
  final String? initialQuery;
  final String? initialCategory;

  const WebExploreScreen({super.key, this.initialQuery, this.initialCategory});

  @override
  State<WebExploreScreen> createState() => _WebExploreScreenState();
}

class _WebExploreScreenState extends State<WebExploreScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  // Filter States
  String _selectedCategory = "Tümü"; // Or null
  String _selectedSort = "newest"; // newest, popular, likes
  String _searchQuery = "";

  // Data
  List<DocumentSnapshot> _stories = [];
  List<DocumentSnapshot> _users = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  DocumentSnapshot? _lastStoryDocument;
  bool _hasMoreStories = true;
  Timer? _searchTimer;

  @override
  void initState() {
    super.initState();
    if (widget.initialQuery != null) {
      _searchQuery = widget.initialQuery!;
    }
    if (widget.initialCategory != null && widget.initialCategory!.isNotEmpty) {
      _selectedCategory = widget.initialCategory!;
    }
    _fetchStories(isInitial: true);
  }

  @override
  void didUpdateWidget(WebExploreScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    bool shouldReload = false;
    if (widget.initialQuery != oldWidget.initialQuery) {
      _searchQuery = widget.initialQuery ?? '';
      shouldReload = true;
    }
    if (widget.initialCategory != oldWidget.initialCategory) {
      _selectedCategory = widget.initialCategory ?? 'Tümü';
      shouldReload = true;
    }
    if (shouldReload) {
      _fetchStories(isInitial: true);
    }
  }

  Future<void> _fetchStories({bool isInitial = true}) async {
    if (isInitial) {
      setState(() {
        _isLoading = true;
        _stories = [];
        _lastStoryDocument = null;
        _hasMoreStories = true;
      });
    } else {
      if (!_hasMoreStories || _isLoadingMore) return;
      setState(() => _isLoadingMore = true);
    }
    
    Query query = FirebaseFirestore.instance.collection('stories')
        .where('isPublished', isEqualTo: true);

    // Apply Filters
    if (_selectedCategory != "Tümü") {
      query = query.where('categories', arrayContains: _selectedCategory);
    }

    // Apply Sort
    if (_selectedSort == 'popular') {
      query = query.orderBy('stats.views', descending: true);
    } else if (_selectedSort == 'likes') {
      query = query.orderBy('stats.likes', descending: true);
    } else {
      query = query.orderBy('publishedDate', descending: true);
    }

    // Pagination Logic
    if (_lastStoryDocument != null && !isInitial) {
      query = query.startAfterDocument(_lastStoryDocument!);
    }

    // Limit to 20 for cost optimization
    query = query.limit(20);

    try {
      final snapshot = await query.get();
      List<DocumentSnapshot> newStories = snapshot.docs;
      
      if (newStories.length < 20) {
        _hasMoreStories = false;
      }
      if (newStories.isNotEmpty) {
        _lastStoryDocument = newStories.last;
      }

      List<DocumentSnapshot> users = [];
      
      // Client-side search filtering (only if query exists)
      // Note: For large datasets, this should ideally be server-side or via Algolia.
      // But keeping existing logic for consistency while adding pagination.
      if (isInitial && _searchQuery.isNotEmpty) {
        final q = _searchQuery.toLowerCase().trim();
        
        // Search Users (Dual-Field Search)
        if (q.startsWith('@')) {
          final userSnapshot = await FirebaseFirestore.instance.collection('users')
              .where('username', isGreaterThanOrEqualTo: q)
              .where('username', isLessThanOrEqualTo: '$q\uf8ff')
              .limit(10)
              .get();
          users = userSnapshot.docs;
        } else {
          final nameSnap = FirebaseFirestore.instance.collection('users')
              .where('name_lowercase', isGreaterThanOrEqualTo: q)
              .where('name_lowercase', isLessThanOrEqualTo: '$q\uf8ff')
              .limit(10)
              .get();
          
          final uWithAt = '@$q';
          final usernameSnap = FirebaseFirestore.instance.collection('users')
              .where('username', isGreaterThanOrEqualTo: uWithAt)
              .where('username', isLessThanOrEqualTo: '$uWithAt\uf8ff')
              .limit(10)
              .get();
          
          final snaps = await Future.wait([nameSnap, usernameSnap]);
          final combined = [...snaps[0].docs, ...snaps[1].docs];
          final seen = <String>{};
          users = combined.where((doc) => seen.add(doc.id)).toList();
        }
      }

      setState(() {
        if (isInitial) {
          _stories = newStories;
          _users = users;
        } else {
          _stories.addAll(newStories);
        }
      });

    } catch (e) {
      debugPrint("Error fetching stories: $e");
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isLoadingMore = false;
        });
      }
    }
}

  void _onFilterChanged(String category, String sort) {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _selectedCategory = category;
      _selectedSort = sort;
    });
    if (category != "Tümü") {
      final displayCat = CategoryHelper.getTranslatedCategoryWithL10n(l10n, category);
      WebUrlHelper.setUrl('/explore?category=${Uri.encodeComponent(category)}');
      WebUrlHelper.setTitle('$displayCat - ${l10n.kesfetCodex}');
    } else {
      WebUrlHelper.setUrl('/explore');
      WebUrlHelper.setTitle("${l10n.kesfetCodex}");
    }
    _fetchStories();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1440),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sidebar
              SizedBox(
                width: 300,
                child: ExploreSidebar(
                  selectedCategory: _selectedCategory,
                  selectedSort: _selectedSort,
                  onFilterChanged: _onFilterChanged,
                  onSearch: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                    
                    // Debounce search on Web to prevent excessive hits
                    _searchTimer?.cancel();
                    _searchTimer = Timer(const Duration(milliseconds: 700), () {
                      if (mounted) {
                        if (val.trim().isNotEmpty) {
                          WebUrlHelper.setUrl('/explore?q=${Uri.encodeComponent(val.trim())}');
                          WebUrlHelper.setTitle('${val.trim()} - ${l10n.kesfetCodex}');
                        } else if (_selectedCategory != "Tümü") {
                          WebUrlHelper.setUrl('/explore?category=${Uri.encodeComponent(_selectedCategory)}');
                        } else {
                          WebUrlHelper.setUrl('/explore');
                        }
                        _fetchStories(isInitial: true);
                      }
                    });
                  },
                ),
              ),
              
              // Grid
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header (Optional, maybe breadcrumbs or result count)
                      Builder(
                        builder: (context) {
                          final displayCategory = _selectedCategory == "Tümü"
                              ? l10n.all
                              : CategoryHelper.getTranslatedCategoryWithL10n(l10n, _selectedCategory);
                          return Text(
                            "$displayCategory (${_stories.length} ${l10n.sonuc})",
                            style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      
                      if (_searchQuery.isNotEmpty && _users.isNotEmpty) ...[
                        Text(l10n.users, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 120,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _users.length,
                            itemBuilder: (context, index) {
                              final uData = _users[index].data() as Map<String, dynamic>;
                              return _buildUserResultCard(uData, _users[index].id);
                            },
                          ),
                        ),
                        const SizedBox(height: 32),
                        const Divider(),
                        const SizedBox(height: 32),
                        Text(l10n.writerStories, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                      ],
                      
                      Expanded(
                        child: _isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : SingleChildScrollView(
                                child: Column(
                                  children: [
                                    const WebAdBanner(),
                                    const SizedBox(height: 16),
                                    ExploreGrid(stories: _stories, shrinkWrap: true),
                                    if (_hasMoreStories && _stories.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 32),
                                        child: _isLoadingMore
                                            ? const CircularProgressIndicator()
                                            : ElevatedButton(
                                                onPressed: () => _fetchStories(isInitial: false),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.orange,
                                                  foregroundColor: Colors.white,
                                                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                                ),
                                                child: Text(l10n.dahaFazlaGor, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                                              ),
                                      ),
                                    const SizedBox(height: 100),
                                  ],
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserResultCard(Map<String, dynamic> data, String id) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (c) => PublicProfileScreen(userId: id),
            ),
          );
        },
        child: Column(
          children: [
            CircleAvatar(
              radius: 35,
              backgroundImage: NetworkImage(data['profilePic'] ?? "https://picsum.photos/150"),
            ),
            const SizedBox(height: 8),
            Text(data['name'] ?? l10n.defaultUserName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            Text("${data['username'] ?? ''}", style: const TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
