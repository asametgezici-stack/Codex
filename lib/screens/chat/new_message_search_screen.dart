import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/chat_service.dart';
import 'chat_detail_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class NewMessageSearchScreen extends StatefulWidget {
  final String? imageToSend;
  const NewMessageSearchScreen({super.key, this.imageToSend});

  @override
  State<NewMessageSearchScreen> createState() => _NewMessageSearchScreenState();
}

class _NewMessageSearchScreenState extends State<NewMessageSearchScreen> {
  String _searchQuery = "";
  final currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';
  final ChatService _chatService = ChatService();
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.black.withValues(alpha: 0.35) : Colors.white.withValues(alpha: 0.2),
                border: Border(
                  bottom: BorderSide(
                    color: isDarkMode ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.05),
                    width: 1,
                  ),
                ),
              ),
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.1),
            ),
            child: const Icon(Icons.arrow_back_ios_new, size: 16),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
            decoration: InputDecoration(
              hintText: l10n.searchUser,
              hintStyle: GoogleFonts.outfit(color: Colors.white38, fontSize: 14),
              prefixIcon: const Icon(Icons.search, color: Colors.white54, size: 18),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close, color: Colors.white54, size: 18),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = "");
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A0A1E), // Deep Cinematic Dark Blue
              Color(0xFF0F0F2D), // Rich Space Indigo
              Color(0xFF15153A),
            ],
          ),
        ),
        child: SafeArea(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('users').snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFFDD2476),
                  ),
                );
              }

              final allUsers = snapshot.data!.docs;
              final filteredUsers = allUsers.where((doc) {
                if (doc.id == currentUserId) return false;
                final data = doc.data() as Map<String, dynamic>;
                final name = (data['name'] ?? "").toString().toLowerCase();
                final username = (data['username'] ?? "").toString().toLowerCase();
                final query = _searchQuery.toLowerCase();
                if (query.isEmpty) return true;
                return name.contains(query) || username.contains(query);
              }).toList();

              if (filteredUsers.isEmpty) {
                  final l10n = AppLocalizations.of(context)!;
                return Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 32),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(0xFF7C4DFF).withValues(alpha: 0.1),
                              ),
                              child: const Icon(
                                Icons.person_search_rounded,
                                size: 40,
                                color: Color(0xFFDD2476),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              l10n.userNotFound,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.outfit(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 20),
                physics: const BouncingScrollPhysics(),
                itemCount: filteredUsers.length,
                itemBuilder: (context, index) {
                  final userData =
                      filteredUsers[index].data() as Map<String, dynamic>;
                  final otherUserId = filteredUsers[index].id;

                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.02),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.04)),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: Container(
                        padding: const EdgeInsets.all(1.5),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.black26,
                          backgroundImage: userData["profilePic"] != null
                              ? NetworkImage(userData["profilePic"])
                              : null,
                          child: userData["profilePic"] == null
                              ? const Icon(Icons.person, color: Colors.white)
                              : null,
                        ),
                      ),
                      title: Text(
                        userData["name"] ?? l10n.unknown,
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(
                        userData["username"] != null ? "@${userData["username"]}" : "",
                        style: GoogleFonts.outfit(
                          color: Colors.white60,
                          fontSize: 13,
                        ),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.08),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                        ),
                        child: Icon(
                          widget.imageToSend != null ? Icons.send : Icons.chat_bubble_outline_rounded,
                          color: const Color(0xFF00E5FF),
                          size: 20,
                        ),
                      ),
                      onTap: () {
                        final String chatId =
                            _chatService.getChatId(currentUserId, otherUserId);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatDetailScreen(
                              chatId: chatId,
                              otherUserName: userData["name"] ?? l10n.userColumn,
                              otherUserImg: userData["profilePic"],
                              otherUserId: otherUserId,
                              initialImage: widget.imageToSend,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
