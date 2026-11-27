import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/utils/category_helper.dart';
import 'dart:io';
import 'match_profile_detail.dart';

class UserCardWidget extends StatefulWidget {
  final Map<String, dynamic> user;
  final bool isFlagged;

  const UserCardWidget({
    super.key,
    required this.user,
    this.isFlagged = false,
  });

  String maskName(String name) {
    if (name.isEmpty) return "";
    List<String> parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0];

    String firstName = parts.sublist(0, parts.length - 1).join(' ');
    String lastName = parts.last;

    if (lastName.isNotEmpty) {
      return "$firstName ${lastName[0]}.";
    }
    return firstName;
  }

  @override
  State<UserCardWidget> createState() => _UserCardWidgetState();
}

class _UserCardWidgetState extends State<UserCardWidget> {
  int _currentImageIndex = 0;
  List<dynamic> _imageUrls = [];

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  @override
  void didUpdateWidget(UserCardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.user['uid'] != widget.user['uid'] ||
        oldWidget.user['image'] != widget.user['image'] ||
        oldWidget.user['profilePic'] != widget.user['profilePic']) {
      setState(() {
        _currentImageIndex = 0;
        _loadImages();
      });
    }
  }

  void _onCardTap(TapUpDetails details) {
    final width = MediaQuery.of(context).size.width;
    final dx = details.localPosition.dx;

    setState(() {
      if (dx < width * 0.4) {
        // Tap left
        if (_currentImageIndex > 0) {
          _currentImageIndex--;
        }
      } else if (dx > width * 0.6) {
        // Tap right
        if (_currentImageIndex < _imageUrls.length - 1) {
          _currentImageIndex++;
        }
      } else {
        // Tap center (Show details)
        _showDetails();
      }
    });
  }

  void _showDetails() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => MatchProfileDetail(user: widget.user),
    );
  }

  void _loadImages() {
    _imageUrls.clear();

    // 0. Match Profile Photos (Highest Priority)
    if (widget.user['matchProfile'] != null &&
        widget.user['matchProfile']['photos'] != null) {
      final photos = widget.user['matchProfile']['photos'] as List;
      for (var photo in photos) {
        _imageUrls.add(photo); // Keep object (String or File)
      }
    }

    // 1. Profile Image (Fallback)
    if (_imageUrls.isEmpty) {
      if (widget.user['image'] != null) {
        _imageUrls.add(widget.user['image']);
      } else if (widget.user['profilePic'] != null) {
        _imageUrls.add(widget.user['profilePic']);
      }
    }

    // 2. Boards Images (Secondary)
    if (_imageUrls.isEmpty && widget.user['boards'] != null) {
      final boards = widget.user['boards'] as List;
      for (var board in boards) {
        if (board['cover'] != null) {
          _imageUrls.add(board['cover']);
        }
      }
    }
  }

  String _calculateAge(dynamic birthDate) {
    if (birthDate == null) return "";
    try {
      DateTime birth;
      if (birthDate is DateTime) {
        birth = birthDate;
      } else {
        birth = DateTime.parse(birthDate.toString());
      }
      final now = DateTime.now();
      int age = now.year - birth.year;
      if (now.month < birth.month ||
          (now.month == birth.month && now.day < birth.day)) {
        age--;
      }
      return age.toString();
    } catch (e) {
      return "";
    }
  }

  String _formatDistance(dynamic distance) {
    if (distance == null) return "";
    try {
      double dist = double.parse(distance.toString());
      if (dist < 1) return "< 1 km";
      return "${dist.toStringAsFixed(0)} km";
    } catch (e) {
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final age = _calculateAge(widget.user['birthDate']).isNotEmpty
        ? _calculateAge(widget.user['birthDate'])
        : (widget.user['age']?.toString() ?? '');
    final distance = _formatDistance(widget.user['distance']);
    List<dynamic> genres = widget.user['genres'] ?? [];
    int matchScore = widget.user['matchScore'] ?? 0;

    // Theme Awareness
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Cache Size (Capped for performance/memory)
    final int cacheHeight =
        (MediaQuery.of(context).size.height * 1.2).toInt().clamp(0, 1000);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.02),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.2) : Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Stack(
            children: [
              Column(
                children: [
                  // 1. Image Area
                  Expanded(
                    flex: 3,
                    child: Stack(
                      children: [
                        GestureDetector(
                          onVerticalDragEnd: (details) {
                            if (details.primaryVelocity! < -500) {
                              _showDetails();
                            }
                          },
                          onTapUp: _onCardTap,
                          child: Container(
                            width: double.infinity,
                            height: double.infinity,
                            color: isDark ? const Color(0xFF0F0F1A) : const Color(0xFFE8E8E8),
                            child: _buildImage(
                                _imageUrls.isNotEmpty
                                    ? _imageUrls[_currentImageIndex]
                                    : null,
                                cacheHeight,
                                isDark),
                          ),
                        ),
                        // Image Progress Indicators
                        if (_imageUrls.length > 1)
                          Positioned(
                            top: 10,
                            left: 10,
                            right: 10,
                            child: Row(
                              children: List.generate(_imageUrls.length, (index) {
                                return Expanded(
                                  child: Container(
                                    height: 4,
                                    margin:
                                        const EdgeInsets.symmetric(horizontal: 2),
                                    decoration: BoxDecoration(
                                      color: _currentImageIndex == index
                                          ? Colors.white
                                          : Colors.white.withOpacity(0.3),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),
                      ],
                    ),
                  ),

                  // 2. Info Area (Transparent Background)
                  Expanded(
                    flex: 2,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      color: Colors.transparent,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title Row: Name & Age
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  widget.maskName(widget.user['name'] ?? l10n.user),
                                  style: GoogleFonts.outfit(
                                    color: isDark ? Colors.white : Colors.black87,
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (age.isNotEmpty) ...[
                                const SizedBox(width: 8),
                                Text(
                                  age,
                                  style: GoogleFonts.outfit(
                                    color: isDark ? Colors.white70 : Colors.black54,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          // Location
                          Row(
                            children: [
                              const Icon(Icons.location_on_rounded,
                                  color: Color(0xFF7C4DFF), size: 16),
                              const SizedBox(width: 4),
                              Text(
                                distance.isNotEmpty ? distance : l10n.nearby,
                                style: GoogleFonts.outfit(
                                  color: isDark ? Colors.white60 : Colors.black54,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // Bio
                          Text(
                            (widget.user['matchProfile']?['bio'] ??
                                    widget.user['bio'] ??
                                    "")
                                .toString(),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              color: isDark ? Colors.white38 : Colors.black45,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                          const Spacer(),
                          // Genres / Badges (Glass Style)
                          if (genres.isNotEmpty)
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: genres.take(3).map((genre) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF7C4DFF).withOpacity(isDark ? 0.15 : 0.08),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: const Color(0xFF7C4DFF).withOpacity(0.2),
                                    ),
                                  ),
                                  child: Text(
                                    _getLocalizedGenre(genre.toString()),
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFF7C4DFF),
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // 3. Match Score Badge (Floating on top)
              if (matchScore > 0)
                Positioned(
                  top: 24,
                  right: 16,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7C4DFF), Color(0xFFDD2476)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                              color: const Color(0xFFDD2476).withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4))
                        ]),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt_rounded,
                            color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          "$matchScore%",
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // 4. Compatibility Detail Badge (Floating top-left)
              Positioned(
                top: 24,
                left: 16,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.15),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.psychology_outlined, color: Colors.white, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            genres.isNotEmpty
                                ? l10n.sharedInterestWithEmoji(genres.first.toString(), isDark ? "🌌" : "📖")
                                : (isDark ? l10n.sharedFictionTaste : l10n.authorCompatibility),
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getLocalizedGenre(String genre) {
    return CategoryHelper.getTranslatedCategory(context, genre);
  }

  Widget _buildImage(dynamic imageSource, int cacheHeight, bool isDark) {
    if (imageSource is File) {
      return Image.file(
        imageSource,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            _buildErrorContainer(isDark),
      );
    } else {
      if (imageSource == null || imageSource.toString().isEmpty) {
        return _buildErrorContainer(isDark);
      }
      return CachedNetworkImage(
        imageUrl: imageSource.toString(),
        fit: BoxFit.cover,
        memCacheHeight: cacheHeight,
        placeholder: (context, url) => Container(
          color: isDark ? const Color(0xFF0F0F1A) : const Color(0xFFE8E8E8),
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF7C4DFF))),
        ),
        errorWidget: (context, url, error) => _buildErrorContainer(isDark),
      );
    }
  }

  Widget _buildErrorContainer(bool isDark) {
    return Container(
      color: isDark ? const Color(0xFF0F0F1A) : const Color(0xFFE8E8E8),
      child: Icon(
        Icons.person_off_rounded,
        size: 60,
        color: isDark ? Colors.white24 : Colors.black26,
      ),
    );
  }
}
