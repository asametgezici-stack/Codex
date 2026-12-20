import 'package:codex_app/screens/chat/channels/channel_chat_screen.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/theme/mobile_folio_theme.dart';
import 'package:codex_app/widgets/common/codex_cached_image.dart';
import 'package:codex_app/widgets/mobile/folio_bento.dart';
import 'package:codex_app/widgets/mobile/folio_buttons.dart';
import 'package:codex_app/widgets/skeleton/skeleton_loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ChannelsTab extends StatefulWidget {
  final Function(int) onUnreadCountChanged;
  const ChannelsTab({super.key, required this.onUnreadCountChanged});

  @override
  State<ChannelsTab> createState() => _ChannelsTabState();
}

class _ChannelsTabState extends State<ChannelsTab> {
  final ChannelService _channelService = ChannelService();
  final TextEditingController _searchController = TextEditingController();

  bool _isSearchVisible = false;
  String _searchQuery = '';
  bool _onlyJoined = false;
  String _selectedCategory = 'all';

  List<QueryDocumentSnapshot<Map<String, dynamic>>> _clubs = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _hasMore = false;
  bool _loading = true;
  bool _loadingMore = false;
  Set<String> _myClubIds = <String>{};
  final Set<String> _togglingIds = <String>{};

  static const List<String> _categoryIds = [
    'all',
    'general',
    'fantasy',
    'romance',
    'scifi',
    'mystery',
    'writers',
  ];

  @override
  void initState() {
    super.initState();
    _loadInitial();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadInitial({bool forceRefresh = false}) async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final results = await Future.wait([
        _channelService.fetchClubsPage(forceRefresh: forceRefresh),
        _channelService.fetchMyClubIds(forceRefresh: forceRefresh),
      ]);
      if (!mounted) return;
      final page = results[0] as CachedClubsPage;
      final myIds = results[1] as Set<String>;
      setState(() {
        _clubs = page.docs;
        _lastDoc = page.lastDoc;
        _hasMore = page.hasMore;
        _myClubIds = myIds;
        _loading = false;
      });
    } catch (e) {
      debugPrint('Book clubs load error: $e');
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _loadMore() async {
    if (_loadingMore || !_hasMore || _lastDoc == null) return;
    setState(() => _loadingMore = true);
    try {
      final page = await _channelService.fetchMoreClubs(_lastDoc!);
      if (!mounted) return;
      setState(() {
        _clubs = page.docs;
        _lastDoc = page.lastDoc;
        _hasMore = page.hasMore;
        _loadingMore = false;
      });
    } catch (e) {
      debugPrint('Load more book clubs error: $e');
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  Future<void> _toggleJoin(String clubId) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || _togglingIds.contains(clubId)) return;
    HapticFeedback.lightImpact();
    final isJoined = _myClubIds.contains(clubId);
    setState(() {
      _togglingIds.add(clubId);
      if (isJoined) {
        _myClubIds.remove(clubId);
      } else {
        _myClubIds.add(clubId);
      }
    });
    try {
      if (isJoined) {
        await _channelService.leaveChannel(clubId);
      } else {
        await _channelService.joinChannel(clubId);
      }
    } catch (e) {
      debugPrint('Toggle club join error: $e');
      if (mounted) {
        setState(() {
          if (isJoined) {
            _myClubIds.add(clubId);
          } else {
            _myClubIds.remove(clubId);
          }
        });
      }
    } finally {
      if (mounted) setState(() => _togglingIds.remove(clubId));
    }
  }

  String _categoryLabel(AppLocalizations l10n, String id) {
    switch (id) {
      case 'fantasy':
        return l10n.clubV2CatFantasy;
      case 'romance':
        return l10n.clubV2CatRomance;
      case 'scifi':
        return l10n.clubV2CatSciFi;
      case 'mystery':
        return l10n.clubV2CatMystery;
      case 'writers':
        return l10n.clubV2CatWriters;
      case 'general':
        return l10n.clubV2CatGeneral;
      default:
        return l10n.clubV2CatAll;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';

    final filteredDocs = _clubs.where((doc) {
      final data = doc.data();
      if (_onlyJoined &&
          !_myClubIds.contains(doc.id) &&
          data['ownerId'] != uid) {
        return false;
      }
      if (_selectedCategory != 'all') {
        final cat = (data['category'] ?? 'general').toString().toLowerCase();
        if (cat != _selectedCategory) return false;
      }
      if (_searchQuery.isEmpty) return true;
      final name = (data['name'] ?? '').toString().toLowerCase();
      final desc = (data['description'] ?? '').toString().toLowerCase();
      final book = (data['featuredStoryTitle'] ?? '').toString().toLowerCase();
      return name.contains(_searchQuery) ||
          desc.contains(_searchQuery) ||
          book.contains(_searchQuery) ||
          doc.id.toLowerCase().contains(_searchQuery);
    }).toList();

    return Container(
      color: Colors.transparent,
      child: Column(
        children: [
          // Compact Nocturnal Header: Discover / Joined toggle + Search + Refresh
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
            child: Row(
              children: [
                _buildSegmentPill(
                  t: t,
                  label: l10n.clubV2Discover,
                  selected: !_onlyJoined,
                  onTap: () => setState(() => _onlyJoined = false),
                ),
                const SizedBox(width: 6),
                _buildSegmentPill(
                  t: t,
                  label: '${l10n.clubV2MyClubs} (${_myClubIds.length})',
                  selected: _onlyJoined,
                  onTap: () => setState(() => _onlyJoined = true),
                ),
                const Spacer(),
                FolioIconButton(
                  icon: Icons.refresh_rounded,
                  size: 36,
                  borderRadius: 10,
                  onPressed: () => _loadInitial(forceRefresh: true),
                ),
                const SizedBox(width: 6),
                FolioIconButton(
                  icon: _isSearchVisible
                      ? Icons.close_rounded
                      : Icons.search_rounded,
                  tooltip:
                      _isSearchVisible ? l10n.closeSearch : l10n.searchChannels,
                  size: 36,
                  borderRadius: 10,
                  onPressed: () {
                    setState(() {
                      _isSearchVisible = !_isSearchVisible;
                      if (!_isSearchVisible) {
                        _searchQuery = '';
                        _searchController.clear();
                      }
                    });
                  },
                ),
              ],
            ),
          ),

          // Collapsible Search Input
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            height: _isSearchVisible ? 56 : 0,
            curve: Curves.easeOutCubic,
            child: _isSearchVisible
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(14, 2, 14, 8),
                    child: Container(
                      decoration: BoxDecoration(
                        color: t.surfaceCard,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: t.signalCoral.withValues(alpha: 0.45),
                          width: FolioMetrics.hairline,
                        ),
                      ),
                      child: TextField(
                        controller: _searchController,
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 13.5,
                        ),
                        autofocus: true,
                        decoration: InputDecoration(
                          hintText: l10n.searchChannels,
                          hintStyle: FolioTypography.body(
                            color: t.inkMuted,
                            fontSize: 13.5,
                          ),
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            color: t.signalCoral,
                            size: 18,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 11,
                          ),
                        ),
                        onChanged: (val) =>
                            setState(() => _searchQuery = val.trim().toLowerCase()),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),

          // Category Filter Chips
          SizedBox(
            height: 36,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              scrollDirection: Axis.horizontal,
              itemCount: _categoryIds.length,
              separatorBuilder: (_, __) => const SizedBox(width: 6),
              itemBuilder: (context, idx) {
                final catId = _categoryIds[idx];
                final active = _selectedCategory == catId;
                return GestureDetector(
                  onTap: () => setState(() => _selectedCategory = catId),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                    decoration: BoxDecoration(
                      color: active
                          ? t.signalCoral.withValues(alpha: 0.14)
                          : t.surfaceCard,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: active
                            ? t.signalCoral.withValues(alpha: 0.5)
                            : t.borderSubtle,
                        width: 0.8,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        _categoryLabel(l10n, catId),
                        style: FolioTypography.body(
                          fontSize: 11.5,
                          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                          color: active ? t.signalCoral : t.inkSecondary,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 6),

          // Cached, Cursor-Paginated Book Club List (ZERO live onSnapshot!)
          Expanded(
            child: _loading
                ? const NotificationListSkeleton()
                : filteredDocs.isEmpty
                    ? RefreshIndicator(
                        color: t.signalCoral,
                        onRefresh: () => _loadInitial(forceRefresh: true),
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(24),
                          children: [
                            const SizedBox(height: 40),
                            FolioBentoCard(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 28),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 54,
                                    height: 54,
                                    decoration: BoxDecoration(
                                      color:
                                          t.signalCoral.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: t.signalCoral
                                            .withValues(alpha: 0.25),
                                      ),
                                    ),
                                    child: Icon(
                                      Icons.menu_book_rounded,
                                      size: 26,
                                      color: t.signalCoral,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    _searchQuery.isNotEmpty
                                        ? l10n.clubV2EmptySearch(_searchQuery)
                                        : (_onlyJoined
                                            ? l10n.bookClubNoJoined
                                            : l10n.noChannels),
                                    textAlign: TextAlign.center,
                                    style: FolioTypography.body(
                                      color: t.inkSecondary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        color: t.signalCoral,
                        onRefresh: () => _loadInitial(forceRefresh: true),
                        child: ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(
                              parent: BouncingScrollPhysics()),
                          padding: const EdgeInsets.fromLTRB(14, 4, 14, 96),
                          itemCount: filteredDocs.length + (_hasMore ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index >= filteredDocs.length) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                child: Center(
                                  child: TextButton(
                                    onPressed: _loadingMore ? null : _loadMore,
                                    child: _loadingMore
                                        ? SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: t.signalCoral,
                                            ),
                                          )
                                        : Text(
                                            l10n.clubV2LoadMore,
                                            style: FolioTypography.body(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w700,
                                              color: t.signalCoral,
                                            ),
                                          ),
                                  ),
                                ),
                              );
                            }
                            final doc = filteredDocs[index];
                            final data = doc.data();
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _buildClubCard(
                                context,
                                doc.id,
                                data,
                                l10n,
                                uid,
                              ),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentPill({
    required FolioTokens t,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? t.contrastBlock : t.surfaceCard,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? t.contrastBlock : t.borderSubtle,
            width: 0.8,
          ),
        ),
        child: Text(
          label,
          style: FolioTypography.body(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? t.contrastInk : t.inkSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildClubCard(
    BuildContext context,
    String channelId,
    Map<String, dynamic> data,
    AppLocalizations l10n,
    String uid,
  ) {
    final t = context.folio;
    final imageUrl = (data['imageUrl'] ?? '').toString();
    final memberCount = ((data['membersCount'] as num?)?.toInt() ?? 0).clamp(0, 10000000);
    final category = (data['category'] ?? 'general').toString().toLowerCase();
    final featuredTitle = (data['featuredStoryTitle'] ?? '').toString().trim();
    final isVip = ChannelService.isVipChannel(data);
    final isMature = ChannelService.isMatureChannel(data);
    final lastMsg = data['lastMessage'] is Map
        ? Map<String, dynamic>.from(data['lastMessage'] as Map)
        : null;
    final lastMsgRaw = (lastMsg?['content'] ?? '').toString().trim();
    final lastMsgPreview = lastMsgRaw.replaceAll(RegExp(r'\|\|[^|]+\|\|'), '[Spoiler]');
    final lastMsgSender = (lastMsg?['senderName'] ?? '').toString().trim();
    final isOwner = data['ownerId'] == uid;
    final isJoined = isOwner || _myClubIds.contains(channelId);
    final isToggling = _togglingIds.contains(channelId);

    return FolioBentoCard(
      padding: const EdgeInsets.all(13),
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChannelChatScreen(
              channelId: channelId,
              channelName: (data['name'] ?? l10n.bookClubDefaultName).toString(),
              channelImage: imageUrl,
              ownerId: (data['ownerId'] ?? '').toString(),
            ),
          ),
        );
        // Refresh silently if cache was invalidated during visit
        if (mounted) _loadInitial(forceRefresh: false);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: t.signalCoral.withValues(alpha: 0.35),
                    width: 1,
                  ),
                  color: t.surfaceElevated,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(13),
                  child: imageUrl.isNotEmpty
                      ? CodexCachedImage(
                          imageUrl: imageUrl,
                          width: 52,
                          height: 52,
                          fit: BoxFit.cover,
                          errorWidget: Icon(
                            Icons.menu_book_rounded,
                            color: t.signalCoral,
                            size: 24,
                          ),
                        )
                      : Icon(
                          Icons.menu_book_rounded,
                          color: t.signalCoral,
                          size: 24,
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            (data['name'] ?? l10n.unnamedChannel).toString(),
                            style: FolioTypography.display(
                              color: t.inkPrimary,
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        if (isVip) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF59E0B).withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0xFFF59E0B).withValues(alpha: 0.45),
                                width: 0.7,
                              ),
                            ),
                            child: Text(
                              'VIP',
                              style: FolioTypography.mono(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFFF59E0B),
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                        ],
                        if (isMature) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color: t.statusDanger.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '+18',
                              style: FolioTypography.mono(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: t.statusDanger,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                        ],
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: t.petrolTeal.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _categoryLabel(l10n, category),
                            style: FolioTypography.mono(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              color: t.petrolTeal,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      lastMsgPreview.isNotEmpty
                          ? (lastMsgSender.isNotEmpty
                              ? '$lastMsgSender: $lastMsgPreview'
                              : lastMsgPreview)
                          : (data['description'] ?? l10n.noDescriptionShort)
                              .toString(),
                      style: FolioTypography.body(
                        color: lastMsgPreview.isNotEmpty
                            ? t.inkSecondary
                            : t.inkMuted,
                        fontSize: 12.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.people_outline_rounded,
                            size: 13, color: t.inkMuted),
                        const SizedBox(width: 4),
                        Text(
                          '$memberCount ${l10n.members}',
                          style: FolioTypography.mono(
                            fontSize: 10.5,
                            color: t.inkMuted,
                          ),
                        ),
                        const Spacer(),
                        if (!isOwner && uid.isNotEmpty)
                          GestureDetector(
                            onTap: isToggling
                                ? null
                                : () => _toggleJoin(channelId),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: isJoined
                                    ? t.surfaceElevated
                                    : t.signalCoral,
                                borderRadius: BorderRadius.circular(14),
                                border: isJoined
                                    ? Border.all(
                                        color: t.borderSubtle, width: 0.8)
                                    : null,
                              ),
                              child: Text(
                                isJoined
                                    ? l10n.clubV2JoinedBadge
                                    : l10n.joinChannel,
                                style: FolioTypography.body(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: isJoined
                                      ? t.inkSecondary
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (featuredTitle.isNotEmpty) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: t.signalCoral.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(9),
                border: Border(
                  left: BorderSide(color: t.signalCoral, width: 2.2),
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.auto_stories_rounded,
                      size: 13, color: t.signalCoral),
                  const SizedBox(width: 6),
                  Text(
                    '${l10n.clubV2CurrentBook}: ',
                    style: FolioTypography.mono(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: t.signalCoral,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      featuredTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FolioTypography.body(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: t.inkPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
