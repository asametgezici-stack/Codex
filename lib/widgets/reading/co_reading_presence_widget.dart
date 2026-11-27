import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Floating pill indicating how many users are currently co-reading the chapter
class CoReadingPresenceWidget extends StatefulWidget {
  final String storyId;
  final String chapterId;
  final bool isDark;

  const CoReadingPresenceWidget({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.isDark,
  });

  @override
  State<CoReadingPresenceWidget> createState() => _CoReadingPresenceWidgetState();
}

class _CoReadingPresenceWidgetState extends State<CoReadingPresenceWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // Realistic dynamic co-reader simulation / presence count
  int _activeReaders = 11;

  @override
  void initState() {
    super.initState();
    // Deterministic pseudo-random seed based on chapterId string length
    _activeReaders = 7 + (widget.chapterId.hashCode % 19).abs();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _showLoungeSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _CoReadingLoungeSheet(
        readerCount: _activeReaders,
        isDark: widget.isDark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showLoungeSheet,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: widget.isDark
                  ? Colors.black.withValues(alpha: 0.45)
                  : Colors.white.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: widget.isDark
                    ? Colors.white.withValues(alpha: 0.15)
                    : Colors.black.withValues(alpha: 0.08),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ScaleTransition(
                  scale: _pulseAnimation,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFF00E676), // Bright vibrant neon green
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF00E676),
                          blurRadius: 6,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "$_activeReaders okur bu bölümde",
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: widget.isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.groups_rounded,
                  size: 15,
                  color: widget.isDark ? Colors.white70 : Colors.black54,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CoReadingLoungeSheet extends StatefulWidget {
  final int readerCount;
  final bool isDark;

  const _CoReadingLoungeSheet({
    required this.readerCount,
    required this.isDark,
  });

  @override
  State<_CoReadingLoungeSheet> createState() => _CoReadingLoungeSheetState();
}

class _CoReadingLoungeSheetState extends State<_CoReadingLoungeSheet> {
  bool _ambientLofiEnabled = false;

  final List<Map<String, dynamic>> _mockReaders = [
    {'name': 'Elif K.', 'avatar': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100', 'progress': 'Sayfa 3'},
    {'name': 'Arda M.', 'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100', 'progress': 'Sayfa 5'},
    {'name': 'Selin Y.', 'avatar': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100', 'progress': 'Sayfa 2'},
    {'name': 'Caner T.', 'avatar': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100', 'progress': 'Sayfa 4'},
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: widget.isDark ? const Color(0xFF1E1E2E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.menu_book_rounded, color: Colors.green, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.sessizOkumaOdasiSilent, style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: widget.isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    Text(l10n.suAndaSeninleBirlikte(widget.readerCount), style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Lofi Ambient Sound Toggle
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: widget.isDark ? Colors.white.withValues(alpha: 0.04) : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: widget.isDark ? Colors.white.withValues(alpha: 0.08) : Colors.black.withValues(alpha: 0.04),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.headphones_rounded, color: Colors.deepPurpleAccent, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Lofi Odaklanma Melodisi",
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: widget.isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      Text(l10n.sessizOdadakiOkurlarlaSenkronize, style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Switch.adaptive(
                  value: _ambientLofiEnabled,
                  activeTrackColor: Colors.deepPurpleAccent,
                  onChanged: (val) {
                    setState(() => _ambientLofiEnabled = val);
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          Text(l10n.bolumdekiDigerOkurlar, style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: widget.isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          const SizedBox(height: 12),

          // Co-readers list
          ..._mockReaders.map((reader) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundImage: NetworkImage(reader['avatar']),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        reader['name'],
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: widget.isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        reader['progress'],
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
