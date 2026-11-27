import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../../widgets/author_avatar.dart';
import '../../profile/web_public_profile_screen.dart';

class WebWritersRail extends StatelessWidget {
  const WebWritersRail({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerColor = isDark ? Colors.white : Colors.black87;

    DateTime startOfToday = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          child: Row(
            children: [
              Text(
                l10n.writersOfTheDay,
                style: GoogleFonts.outfit(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: headerColor,
                ),
              ),
              const SizedBox(width: 10),
              const Icon(Icons.bolt, color: Colors.orange, size: 28),
            ],
          ),
        ),
        SizedBox(
          height: 140, // Height for avatar + name
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('users')
                .orderBy('joinedAt', descending: true)
                .limit(30)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const SizedBox.shrink();
              }

              List<DocumentSnapshot> writers = snapshot.data!.docs.where((doc) {
                final d = doc.data() as Map<String, dynamic>? ?? {};
                if (d['isDeleted'] == true || d['deleted'] == true || d['status'] == 'deleted') return false;
                // User_xxx isimli bozuk profilleri filtrele
                final name = (d['name'] as String?)?.trim() ?? '';
                if (name.isEmpty ||
                    name.startsWith('User_') ||
                    name.startsWith('user_') ||
                    name.toLowerCase() == 'user' ||
                    name == 'Okur') return false;
                return true;
              }).toList();
              writers.shuffle();
              final displayWriters = writers.take(15).toList();

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 40),
                itemCount: displayWriters.length,
                itemBuilder: (context, index) {
                  final data = displayWriters[index].data() as Map<String, dynamic>;
                  final profilePic = (data['profilePic'] ??
                          data['photoURL'] ??
                          data['photoUrl'] ??
                          data['profileImageUrl'] ??
                          data['avatarUrl'] ??
                          data['avatar'] ??
                          '')
                      .toString();
                  final rawName = data['name']?.toString().trim() ?? '';
                  final rawDisplayName = data['displayName']?.toString().trim() ?? '';
                  final rawUsername = data['username']?.toString().trim() ?? '';
                  final String name = (rawName.isNotEmpty && rawName.toLowerCase() != 'user' && rawName.toLowerCase() != 'users')
                      ? rawName
                      : (rawDisplayName.isNotEmpty && rawDisplayName.toLowerCase() != 'user' && rawDisplayName.toLowerCase() != 'users')
                          ? rawDisplayName
                          : (rawUsername.isNotEmpty && rawUsername != '@new_user')
                              ? rawUsername.replaceAll('@', '')
                              : l10n.author;

                  return Padding(
                    padding: const EdgeInsets.only(right: 30),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (c) => WebPublicProfileScreen(userId: displayWriters[index].id),
                          ),
                        );
                      },
                      hoverColor: Colors.transparent,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFF9800), Color(0xFFFFB74D)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFFF9800).withValues(alpha: 0.35),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: CircleAvatar(
                              radius: 40,
                              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: AuthorAvatar(
                                  name: name,
                                  imageUrl: profilePic,
                                  radius: 38,
                                  showName: false,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            name,
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
