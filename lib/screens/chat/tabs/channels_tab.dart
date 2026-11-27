import 'dart:ui';
import 'package:codex_app/screens/chat/channels/channel_chat_screen.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';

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
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    // Adjusted padding: Trying 0 to bring it snugly under the tabs.
    final topPadding = MediaQuery.of(context).padding.top + 0;

    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.only(top: topPadding),
      child: Column(
        children: [
          // Header & Controls (Search Only)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Search Toggle
                IconButton(
                  onPressed: () {
                    setState(() {
                      _isSearchVisible = !_isSearchVisible;
                      if (!_isSearchVisible) {
                        _searchQuery = "";
                        _searchController.clear();
                      }
                    });
                  },
                  icon: Icon(
                    _isSearchVisible
                        ? Icons.close_rounded
                        : Icons.search_rounded,
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                  ),
                  tooltip:
                      _isSearchVisible ? l10n.closeSearch : l10n.searchChannels,
                ),
              ],
            ),
          ),

          // Search Bar (Conditional)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: _isSearchVisible ? 70 : 0,
            curve: Curves.easeInOut,
            child: _isSearchVisible
                ? Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: TextField(
                      controller: _searchController,
                      style: GoogleFonts.outfit(
                        color: isDarkMode ? Colors.white : Colors.black87,
                        fontSize: 13,
                      ),
                      autofocus: true,
                      decoration: InputDecoration(
                        labelText: l10n.searchChannels,
                        labelStyle: TextStyle(
                          color: isDarkMode ? Colors.white38 : Colors.black38,
                          fontSize: 13,
                        ),
                        prefixIcon: Icon(
                          Icons.search_rounded,
                          color: isDarkMode ? Colors.white54 : Colors.black54,
                          size: 20,
                        ),
                        filled: true,
                        fillColor: isDarkMode
                            ? Colors.white.withValues(alpha: 0.06)
                            : Colors.black.withValues(alpha: 0.03),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 16),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: isDarkMode
                                ? Colors.white.withValues(alpha: 0.08)
                                : Colors.black.withValues(alpha: 0.06),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(
                            color: Color(0xFF7C4DFF),
                            width: 1.5,
                          ),
                        ),
                      ),
                      onChanged: (val) {
                        setState(() {
                          _searchQuery = val.trim().toLowerCase();
                        });
                      },
                    ),
                  )
                : const SizedBox.shrink(),
          ),

          // Channel List
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _channelService.streamChannels(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF7C4DFF),
                    ),
                  );
                }
                final docs = snapshot.data!.docs;

                // Filter Logic
                final filteredDocs = docs.where((doc) {
                  if (_searchQuery.isEmpty) return true;
                  final data = doc.data() as Map<String, dynamic>;
                  final name = (data['name'] ?? '').toString().toLowerCase();
                  final id = doc.id.toLowerCase();
                  return name.contains(_searchQuery) ||
                      id.contains(_searchQuery);
                }).toList();

                if (filteredDocs.isEmpty) {
                    final l10n = AppLocalizations.of(context)!;
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 64,
                          color: isDarkMode
                              ? Colors.white.withValues(alpha: 0.2)
                              : Colors.black.withValues(alpha: 0.2),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _searchQuery.isEmpty
                              ? l10n.noChannels
                              : "No channels found matching '$_searchQuery'",
                          style: GoogleFonts.outfit(
                            color: isDarkMode ? Colors.white24 : Colors.black26,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                  itemCount: filteredDocs.length,
                  itemBuilder: (context, index) {
                    final doc = filteredDocs[index];
                    final data = doc.data() as Map<String, dynamic>;
                    final channelId = doc.id;
                    final imageUrl = data['imageUrl'] ?? '';
                    final memberCount = data['membersCount'] ?? 0;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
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
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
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
      child: Container(
        constraints: const BoxConstraints(minHeight: 100),
        decoration: BoxDecoration(
          color: isDarkMode
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.02),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDarkMode
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.05),
          ),
          boxShadow: [
            BoxShadow(
              color: isDarkMode
                  ? Colors.black.withValues(alpha: 0.15)
                  : Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Channel Icon/Avatar
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFF7C4DFF).withValues(alpha: 0.3),
                          width: 1.5),
                      color: isDarkMode
                          ? Colors.white.withValues(alpha: 0.05)
                          : Colors.black.withValues(alpha: 0.05),
                    ),
                    child: ClipOval(
                      child: imageUrl.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: imageUrl,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                color: isDarkMode
                                    ? Colors.white.withValues(alpha: 0.05)
                                    : Colors.black.withValues(alpha: 0.05),
                                child: const Center(
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2)),
                              ),
                              errorWidget: (context, url, error) => Icon(
                                    Icons.tag_rounded,
                                    color: isDarkMode
                                        ? Colors.white70
                                        : Colors.black54,
                                    size: 28,
                                  ),
                            )
                          : Icon(
                              Icons.tag_rounded,
                              color:
                                  isDarkMode ? Colors.white70 : Colors.black54,
                              size: 28,
                            ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          data['name'] ?? 'Unnamed Channel',
                          style: GoogleFonts.outfit(
                            color: isDarkMode ? Colors.white : Colors.black87,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          data['description'] ?? 'No description',
                          style: GoogleFonts.outfit(
                            color: isDarkMode ? Colors.white38 : Colors.black45,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: isDarkMode
                                      ? [
                                          const Color(0xFF7C4DFF).withValues(alpha: 0.2),
                                          const Color(0xFFDD2476).withValues(alpha: 0.2),
                                        ]
                                      : [
                                          const Color(0xFF7C4DFF).withValues(alpha: 0.1),
                                          const Color(0xFFDD2476).withValues(alpha: 0.1),
                                        ],
                                ),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color:
                                      const Color(0xFF7C4DFF).withValues(alpha: 0.2),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.people_alt_rounded,
                                    size: 12,
                                    color: Color(0xFF7C4DFF),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "$memberCount members",
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFF7C4DFF),
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            // Optional ID Badge for easy finding
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: isDarkMode
                                    ? Colors.white.withValues(alpha: 0.04)
                                    : Colors.black.withValues(alpha: 0.03),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                "#${channelId.substring(0, 4)}...",
                                style: GoogleFonts.outfit(
                                  color: isDarkMode
                                      ? Colors.white12
                                      : Colors.black12,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: isDarkMode ? Colors.white30 : Colors.black26,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
