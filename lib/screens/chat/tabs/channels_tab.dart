import 'package:codex_app/screens/chat/channels/channel_chat_screen.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/theme/mobile_folio_theme.dart';
import 'package:codex_app/widgets/common/codex_cached_image.dart';
import 'package:codex_app/widgets/mobile/folio_bento.dart';
import 'package:codex_app/widgets/mobile/folio_buttons.dart';
import 'package:codex_app/widgets/skeleton/skeleton_loaders.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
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
  String _searchQuery = "";

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Container(
      color: Colors.transparent,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
            child: Row(
              children: [
                FolioMonoBadge(
                  label: folioUpper(context, l10n.channels),
                  fontSize: 11.5,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4.5,
                  ),
                ),
                const Spacer(),
                FolioIconButton(
                  icon: _isSearchVisible
                      ? Icons.close_rounded
                      : Icons.search_rounded,
                  tooltip:
                      _isSearchVisible ? l10n.closeSearch : l10n.searchChannels,
                  size: 38,
                  borderRadius: 10,
                  onPressed: () {
                    setState(() {
                      _isSearchVisible = !_isSearchVisible;
                      if (!_isSearchVisible) {
                        _searchQuery = "";
                        _searchController.clear();
                      }
                    });
                  },
                ),
              ],
            ),
          ),

          AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            height: _isSearchVisible ? 66 : 0,
            curve: Curves.easeOutCubic,
            child: _isSearchVisible
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: t.surfaceCard,
                        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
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
                            size: 19,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 13,
                          ),
                        ),
                        onChanged: (val) {
                          setState(() {
                            _searchQuery = val.trim().toLowerCase();
                          });
                        },
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),

          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _channelService.streamChannels(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const NotificationListSkeleton();
                }
                final docs = snapshot.data!.docs;

                final filteredDocs = docs.where((doc) {
                  if (_searchQuery.isEmpty) return true;
                  final data = doc.data() as Map<String, dynamic>;
                  final name = (data['name'] ?? '').toString().toLowerCase();
                  final id = doc.id.toLowerCase();
                  return name.contains(_searchQuery) ||
                      id.contains(_searchQuery);
                }).toList();

                if (filteredDocs.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: FolioBentoCard(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 58,
                              height: 58,
                              decoration: BoxDecoration(
                                color: t.petrolTeal.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: t.petrolTeal.withValues(alpha: 0.25),
                                ),
                              ),
                              child: Icon(
                                Icons.forum_outlined,
                                size: 28,
                                color: t.petrolTeal,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _searchQuery.isEmpty
                                  ? l10n.noChannels
                                  : "No channels found matching '$_searchQuery'",
                              textAlign: TextAlign.center,
                              style: FolioTypography.body(
                                color: t.inkSecondary,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(14, 4, 14, 96),
                  itemCount: filteredDocs.length,
                  itemBuilder: (context, index) {
                    final doc = filteredDocs[index];
                    final data = doc.data() as Map<String, dynamic>;
                    final channelId = doc.id;
                    final imageUrl = data['imageUrl'] ?? '';
                    final memberCount = data['membersCount'] ?? 0;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildChannelCard(
                        context,
                        channelId,
                        data,
                        imageUrl,
                        memberCount,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChannelCard(BuildContext context, String channelId,
      Map<String, dynamic> data, String imageUrl, int memberCount) {
    final t = context.folio;
    return FolioBentoCard(
      padding: const EdgeInsets.all(14),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ChannelChatScreen(
            channelId: channelId,
            channelName: data['name'] ?? 'Channel',
            channelImage: imageUrl,
            ownerId: data['ownerId'] ?? '',
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: t.signalCoral.withValues(alpha: 0.4),
                width: 1.2,
              ),
              color: t.surfaceElevated,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: imageUrl.isNotEmpty
                  ? CodexCachedImage(
                      imageUrl: imageUrl,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                      errorWidget: Icon(
                        Icons.tag_rounded,
                        color: t.inkSecondary,
                        size: 26,
                      ),
                    )
                  : Icon(
                      Icons.tag_rounded,
                      color: t.inkSecondary,
                      size: 26,
                    ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  data['name'] ?? AppLocalizations.of(context)!.unnamedChannel,
                  style: FolioTypography.display(
                    color: t.inkPrimary,
                    fontSize: 17,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(
                  data['description'] ?? AppLocalizations.of(context)!.noDescriptionShort,
                  style: FolioTypography.body(
                    color: t.inkSecondary,
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    FolioMonoBadge(
                      label: folioUpper(
                        context,
                        "$memberCount ${AppLocalizations.of(context)!.members}",
                      ),
                      icon: Icons.people_alt_rounded,
                      backgroundColor: t.petrolTeal.withValues(alpha: 0.12),
                      textColor: t.petrolTeal,
                      borderColor: t.petrolTeal.withValues(alpha: 0.25),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Icon(
            Icons.arrow_forward_rounded,
            color: t.inkMuted,
            size: 18,
          ),
        ],
      ),
    );
  }
}
