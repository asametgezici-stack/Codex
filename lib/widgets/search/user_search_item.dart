import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../user_badge_widget.dart';


class UserSearchItem extends StatelessWidget {
  final Map<String, dynamic> data;
  final String userId;
  final VoidCallback onTap;

  const UserSearchItem({
    super.key,
    required this.data,
    required this.userId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                    colors: [Colors.orange, Colors.deepOrange]),
              ),
              child: userId == "codex_library_official"
                  ? Container(
                      padding: const EdgeInsets.all(2), // Border thickness
                      decoration: const BoxDecoration(
                        color: Color(0xFF00CED1), // Turkuaz (DarkTurquoise)
                        shape: BoxShape.circle,
                      ),
                      child: const CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white,
                        child: Padding(
                          padding: EdgeInsets.all(6),
                          child: Image(
                            image: AssetImage("assets/images/logo1.png"),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    )
                  : CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.grey[300],
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: data['profilePic'] ?? "",
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          errorWidget: (context, url, error) => const Icon(
                            Icons.person,
                            color: Colors.grey,
                            size: 30,
                          ),
                        ),
                      ),
                    ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        data['name'] ??
                            AppLocalizations.of(context)?.anonymousUser ??
                            "Anonymous",
                        style: GoogleFonts.poppins(
                            fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                      UserBadgeWidget(userData: data, iconSize: 16),
                    ],
                  ),
                  Text(
                    data['username'] ?? "",
                    style:
                        GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }
}
