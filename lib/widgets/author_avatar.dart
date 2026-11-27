import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';

/// Instagram Stories benzeri animasyonlu gradient ring ile yazar avatarı.
/// Opsiyonel online göstergesi (yeşil nokta).
class AuthorAvatar extends StatefulWidget {
  final String name;
  final String imageUrl;
  final double radius;
  final bool showName;
  final bool isOnline;

  const AuthorAvatar({
    super.key,
    required this.name,
    required this.imageUrl,
    this.radius = 25.0,
    this.showName = true,
    this.isOnline = false,
  });

  @override
  State<AuthorAvatar> createState() => _AuthorAvatarState();
}

class _AuthorAvatarState extends State<AuthorAvatar>
    with SingleTickerProviderStateMixin {
  late AnimationController _gradientController;

  static const List<List<Color>> _avatarGradients = [
    [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
    [Color(0xFFFF7675), Color(0xFFFAB1A0)],
    [Color(0xFF00B894), Color(0xFF55EFC4)],
    [Color(0xFF0984E3), Color(0xFF74B9FF)],
    [Color(0xFFE17055), Color(0xFFFFB142)],
    [Color(0xFF8E44AD), Color(0xFFBE2EDD)],
    [Color(0xFF2C3E50), Color(0xFF34495E)],
    [Color(0xFFD63031), Color(0xFFFF7675)],
  ];

  @override
  void initState() {
    super.initState();
    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _gradientController.dispose();
    super.dispose();
  }

  Widget _buildFallbackAvatar() {
    final cleanName = widget.name.trim();
    final initial = cleanName.isNotEmpty ? cleanName[0].toUpperCase() : '';
    final gradientIndex = cleanName.isNotEmpty
        ? (cleanName.codeUnits.reduce((a, b) => a + b) % _avatarGradients.length)
        : 0;
    final gradientColors = _avatarGradients[gradientIndex];

    return Container(
      width: widget.radius * 2,
      height: widget.radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: initial.isNotEmpty
            ? Text(
                initial,
                style: GoogleFonts.outfit(
                  fontSize: widget.radius * 0.9,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              )
            : Icon(
                Icons.person_rounded,
                size: widget.radius * 1.1,
                color: Colors.white.withValues(alpha: 0.85),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cleanUrl = widget.imageUrl.trim();
    final bool hasValidUrl = cleanUrl.isNotEmpty &&
        (cleanUrl.startsWith('http://') || cleanUrl.startsWith('https://'));

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            // Animated gradient ring
            AnimatedBuilder(
              animation: _gradientController,
              builder: (context, child) {
                return Container(
                  width: widget.radius * 2 + 8,
                  height: widget.radius * 2 + 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: SweepGradient(
                      startAngle: _gradientController.value * 6.28,
                      colors: const [
                        Color(0xFFFF6B35),
                        Color(0xFFE84393),
                        Color(0xFF6C5CE7),
                        Color(0xFFFF6B35),
                      ],
                      stops: const [0.0, 0.33, 0.66, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orangeAccent.withValues(alpha: 0.25),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: child,
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(2.5),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).scaffoldBackgroundColor,
                  ),
                  padding: const EdgeInsets.all(2),
                  child: ClipOval(
                    child: !hasValidUrl
                        ? _buildFallbackAvatar()
                        : (kIsWeb
                            ? Image.network(
                                cleanUrl,
                                width: widget.radius * 2,
                                height: widget.radius * 2,
                                fit: BoxFit.cover,
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    width: widget.radius * 2,
                                    height: widget.radius * 2,
                                    color: Colors.grey.withValues(alpha: 0.15),
                                  );
                                },
                                errorBuilder: (context, error, stackTrace) =>
                                    _buildFallbackAvatar(),
                              )
                            : CachedNetworkImage(
                                imageUrl: cleanUrl,
                                width: widget.radius * 2,
                                height: widget.radius * 2,
                                fit: BoxFit.cover,
                                memCacheWidth: (widget.radius * 3).toInt(),
                                placeholder: (context, url) => Container(
                                  width: widget.radius * 2,
                                  height: widget.radius * 2,
                                  color: Colors.grey.withValues(alpha: 0.15),
                                ),
                                errorWidget: (context, url, error) =>
                                    _buildFallbackAvatar(),
                              )),
                  ),
                ),
              ),
            ),

            // Online indicator
            if (widget.isOnline)
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00E676),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      width: 2.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00E676).withValues(alpha: 0.4),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        if (widget.showName) ...[
          const SizedBox(height: 5),
          SizedBox(
            width: widget.radius * 2 + 20,
            child: Text(
              widget.name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
