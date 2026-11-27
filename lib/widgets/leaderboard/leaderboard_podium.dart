import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/leaderboard_service.dart';
import '../../screens/public_profile_screen.dart';
import '../../database/models/cached_user.dart';
import '../user_badge_widget.dart';

class LeaderboardPodium extends StatelessWidget {
  final List<CachedUser> topThree;
  final String selectedMetricKey;
  final Map<String, String> metrics;

  const LeaderboardPodium({
    super.key,
    required this.topThree,
    required this.selectedMetricKey,
    required this.metrics,
  });

  @override
  Widget build(BuildContext context) {
    if (topThree.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (topThree.length >= 2) _buildPodiumItem(context, topThree[1], 2, Colors.grey, l10n),
        _buildPodiumItem(context, topThree[0], 1, const Color(0xFFFFD700), l10n),
        if (topThree.length >= 3) _buildPodiumItem(context, topThree[2], 3, const Color(0xFFCD7F32), l10n),
      ],
    );
  }

  Widget _buildPodiumItem(
      BuildContext context, CachedUser user, int rank, Color color, AppLocalizations l10n) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final score = LeaderboardService.getScore(user, selectedMetricKey);
    final String scoreFormatted = score > 10000 ? "${(score / 1000).toStringAsFixed(1)}K" : "$score";
    final double avatarRadius = rank == 1 ? 40 : 32;

    return GestureDetector(
      onTap: () => Navigator.push(
          context, MaterialPageRoute(builder: (context) => PublicProfileScreen(userId: user.uid))),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              if (rank == 1)
                const Padding(
                  padding: EdgeInsets.only(bottom: 8.0),
                  child: Icon(Icons.emoji_events, color: Colors.amber, size: 28),
                ),
              Padding(
                padding: EdgeInsets.only(top: rank == 1 ? 25 : 0),
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: color.withOpacity(0.8), width: 2),
                    boxShadow: [
                      BoxShadow(color: color.withOpacity(0.3), blurRadius: 15, spreadRadius: 2)
                    ],
                  ),
                  child: CircleAvatar(
                    radius: avatarRadius,
                    backgroundImage: NetworkImage(user.photoURL ?? "https://picsum.photos/150"),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
                  ),
                  child: Text(
                    "#$rank",
                    style: GoogleFonts.outfit(
                        color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            user.displayName ?? user.username,
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: isDark ? Colors.white : Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          UserBadgeWidget(userData: user.toMap(), iconSize: 14),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
                ),
                child: Text(
                  "$scoreFormatted ${metrics[selectedMetricKey] ?? ""}",
                  style: GoogleFonts.outfit(
                    color: isDark ? Colors.orange.shade300 : Colors.orange.shade800,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Gradient Pedestal instead of solid block
          Container(
            width: rank == 1 ? 90 : 70,
            height: rank == 1 ? 60 : 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withOpacity(0.8), color.withOpacity(0.2)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            ),
          ),
        ],
      ),
    );
  }
}
