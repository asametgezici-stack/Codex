import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../theme/app_theme.dart';

/// Shared network image widget that caps decoded bitmap memory using
/// [memCacheWidth] and [memCacheHeight] on mobile and [cacheWidth]/[cacheHeight]
/// on web, with consistent placeholder and error states powered by [CodexTokens].
class CodexCachedImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final int? memCacheWidth;
  final int? memCacheHeight;
  final BorderRadius? borderRadius;
  final Widget? placeholder;
  final Widget? errorWidget;

  const CodexCachedImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.memCacheWidth = 400,
    this.memCacheHeight,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
  });

  Widget _defaultPlaceholder(BuildContext context) {
    final t = CodexTokens.of(context);
    return Shimmer.fromColors(
      baseColor: t.surfaceElevated,
      highlightColor: t.surfaceCard,
      period: const Duration(milliseconds: 1200),
      child: Container(
        width: width,
        height: height,
        color: t.surfaceElevated,
      ),
    );
  }

  Widget _defaultError(BuildContext context) {
    final t = CodexTokens.of(context);
    return Container(
      width: width,
      height: height,
      color: t.surfaceElevated,
      child: Icon(
        Icons.menu_book_rounded,
        color: t.textMuted,
        size: 24,
      ),
    );
  }

  static const List<String> _brokenHostPatterns = [
    'picsum.photos',
    'hikaye-uygulamasi-62d96',
    'image.pollinations.ai',
    'standardebooks.org/images/covers/',
    'gutenberg.org/cache/epub/',
  ];

  static bool isValidUrl(String? url) {
    if (url == null) return false;
    final clean = url.trim();
    if (clean.isEmpty) return false;
    if (!clean.startsWith('http://') && !clean.startsWith('https://')) {
      return false;
    }
    final lower = clean.toLowerCase();
    for (final pattern in _brokenHostPatterns) {
      if (lower.contains(pattern)) return false;
    }
    return true;
  }

  static ImageProvider? safeProvider(String? url) {
    if (!isValidUrl(url)) return null;
    final clean = url!.trim();
    return kIsWeb
        ? NetworkImage(clean) as ImageProvider
        : CachedNetworkImageProvider(clean, errorListener: (_) {});
  }

  @override
  Widget build(BuildContext context) {
    final cleanUrl = imageUrl.trim();
    final isHttp = isValidUrl(cleanUrl);

    Widget child;
    if (!isHttp) {
      child = errorWidget ?? _defaultError(context);
    } else if (kIsWeb) {
      child = Image.network(
        cleanUrl,
        width: width,
        height: height,
        fit: fit,
        cacheWidth: memCacheWidth,
        cacheHeight: memCacheHeight,
        frameBuilder: (ctx, childWidget, frame, wasSynchronouslyLoaded) {
          if (wasSynchronouslyLoaded) return childWidget;
          return Stack(
            fit: StackFit.passthrough,
            children: [
              if (frame == null) placeholder ?? _defaultPlaceholder(ctx),
              AnimatedOpacity(
                opacity: frame == null ? 0.0 : 1.0,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                child: childWidget,
              ),
            ],
          );
        },
        errorBuilder: (ctx, _, __) => errorWidget ?? _defaultError(ctx),
      );
    } else {
      child = CachedNetworkImage(
        imageUrl: cleanUrl,
        width: width,
        height: height,
        fit: fit,
        memCacheWidth: memCacheWidth,
        memCacheHeight: memCacheHeight,
        fadeInDuration: const Duration(milliseconds: 220),
        fadeOutDuration: const Duration(milliseconds: 120),
        placeholder: (ctx, _) => placeholder ?? _defaultPlaceholder(ctx),
        errorWidget: (ctx, _, __) => errorWidget ?? _defaultError(ctx),
        errorListener: (_) {},
      );
    }

    if (borderRadius != null) {
      return ClipRRect(
        borderRadius: borderRadius!,
        child: child,
      );
    }
    return child;
  }
}

/// Unified, allocation-free avatar component with deterministic warm initial fallback.
class CodexAvatar extends StatelessWidget {
  final String? imageUrl;
  final String name;
  final double radius;
  final bool isOnline;
  final bool showBorder;

  const CodexAvatar({
    super.key,
    required this.imageUrl,
    required this.name,
    this.radius = 20,
    this.isOnline = false,
    this.showBorder = false,
  });

  static const List<List<Color>> _editorialPalettes = [
    [Color(0xFFFF7A1A), Color(0xFFD95800)],
    [Color(0xFF6366F1), Color(0xFF4338CA)],
    [Color(0xFF0EA5E9), Color(0xFF0369A1)],
    [Color(0xFF10B981), Color(0xFF047857)],
    [Color(0xFFF43F5E), Color(0xFFBE123C)],
    [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
    [Color(0xFFD97706), Color(0xFFB45309)],
    [Color(0xFF334155), Color(0xFF1E293B)],
  ];

  Widget _buildInitialFallback() {
    final cleanName = name.trim();
    final initial = cleanName.isNotEmpty ? cleanName[0].toUpperCase() : '';
    final idx = cleanName.isNotEmpty
        ? (cleanName.codeUnits.reduce((a, b) => a + b) % _editorialPalettes.length)
        : 0;
    final palette = _editorialPalettes[idx];
    final size = radius * 2;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: palette,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: initial.isNotEmpty
            ? Text(
                initial,
                style: GoogleFonts.playfairDisplay(
                  fontSize: radius * 0.85,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              )
            : Icon(
                Icons.person_rounded,
                size: radius * 1.05,
                color: Colors.white.withValues(alpha: 0.9),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = CodexTokens.of(context);
    final size = radius * 2;
    final cleanUrl = (imageUrl ?? '').trim();
    final fallback = _buildInitialFallback();

    Widget avatar = ClipOval(
      child: !CodexCachedImage.isValidUrl(cleanUrl)
          ? fallback
          : CodexCachedImage(
              imageUrl: cleanUrl,
              width: size,
              height: size,
              fit: BoxFit.cover,
              memCacheWidth: (radius * 3).round().clamp(64, 300),
              placeholder: Container(
                width: size,
                height: size,
                color: t.surfaceElevated,
              ),
              errorWidget: fallback,
            ),
    );

    if (showBorder) {
      avatar = Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: t.accentPrimary, width: 1.8),
        ),
        child: avatar,
      );
    }

    if (!isOnline) return avatar;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        avatar,
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            width: (radius * 0.5).clamp(10.0, 14.0),
            height: (radius * 0.5).clamp(10.0, 14.0),
            decoration: BoxDecoration(
              color: t.statusSuccess,
              shape: BoxShape.circle,
              border: Border.all(color: t.bgCanvas, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
