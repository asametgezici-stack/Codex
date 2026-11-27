import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../screens/public_profile_screen.dart';
import '../../screens/story_detail_screen.dart';
import '../../services/community_activity_service.dart';

class CommunityActivityTicker extends ConsumerStatefulWidget {
  final EdgeInsetsGeometry? margin;
  final bool isCompact;

  const CommunityActivityTicker({
    super.key,
    this.margin,
    this.isCompact = false,
  });

  @override
  ConsumerState<CommunityActivityTicker> createState() =>
      _CommunityActivityTickerState();
}

class _CommunityActivityTickerState extends ConsumerState<CommunityActivityTicker>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  Timer? _autoScrollTimer;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _isPaused = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _startAutoScroll();
  }

  void _startAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || _isPaused) return;
      final activities = ref.read(communityActivityProvider).asData?.value ?? [];
      if (activities.isNotEmpty) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % activities.length;
        });
      }
    });
  }

  void _goToNext(List<CommunityActivityItem> items) {
    if (items.isEmpty) return;
    setState(() {
      _currentIndex = (_currentIndex + 1) % items.length;
    });
    _startAutoScroll();
  }

  void _goToPrev(List<CommunityActivityItem> items) {
    if (items.isEmpty) return;
    setState(() {
      _currentIndex = (_currentIndex - 1 + items.length) % items.length;
    });
    _startAutoScroll();
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  void _onItemTapped(CommunityActivityItem item) {
    if (item.storyId != null && item.storyId!.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StoryDetailScreen(
            storyId: item.storyId!,
            storyTitle: item.storyTitle ?? '',
            imageUrl: item.storyCover ?? 'https://picsum.photos/300/450',
          ),
        ),
      );
    } else if (item.userId != null && item.userId!.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PublicProfileScreen(userId: item.userId!),
        ),
      );
    }
  }

  String _getFormattedMessage(
      AppLocalizations l10n, CommunityActivityItem item) {
    switch (item.type) {
      case CommunityActivityType.userJoined:
        return l10n.communityUserJoined(item.userName);
      case CommunityActivityType.firstStoryPublished:
        return l10n.communityFirstStoryPublished(
          item.userName,
          item.storyTitle ?? '',
        );
      case CommunityActivityType.newStoryPublished:
        return l10n.communityNewStoryPublished(
          item.userName,
          item.storyTitle ?? '',
        );
      case CommunityActivityType.storyTrending:
        return l10n.communityStoryTrending(item.storyTitle ?? '');
    }
  }

  String _getTimeAgoText(AppLocalizations l10n, DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 2) {
      return l10n.communityJustNow;
    } else if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h';
    } else {
      return '${diff.inDays}d';
    }
  }

  IconData _getActivityIcon(CommunityActivityType type) {
    switch (type) {
      case CommunityActivityType.userJoined:
        return Icons.person_add_rounded;
      case CommunityActivityType.firstStoryPublished:
        return Icons.auto_stories_rounded;
      case CommunityActivityType.newStoryPublished:
        return Icons.menu_book_rounded;
      case CommunityActivityType.storyTrending:
        return Icons.local_fire_department_rounded;
    }
  }

  Color _getActivityColor(CommunityActivityType type) {
    switch (type) {
      case CommunityActivityType.userJoined:
        return const Color(0xFF00D2D3);
      case CommunityActivityType.firstStoryPublished:
        return const Color(0xFFFF9F43);
      case CommunityActivityType.newStoryPublished:
        return const Color(0xFF54A0FF);
      case CommunityActivityType.storyTrending:
        return const Color(0xFFFF6B6B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final activityAsync = ref.watch(communityActivityProvider);

    // Gerçek veri yoksa widget'ı gizle (sahte veri gösterme)
    final activities = activityAsync.when(
      data: (data) => data,
      loading: () => <CommunityActivityItem>[],
      error: (_, __) => <CommunityActivityItem>[],
    );
    if (activities.isEmpty) return const SizedBox.shrink();

    final safeIndex = _currentIndex % activities.length;
    final currentItem = activities[safeIndex];
    final activityColor = _getActivityColor(currentItem.type);

    return Container(
      margin: widget.margin ??
          const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPaused = true),
        onTapUp: (_) => setState(() => _isPaused = false),
        onTapCancel: () => setState(() => _isPaused = false),
        onTap: () => _onItemTapped(currentItem),
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity != null) {
            if (details.primaryVelocity! < -100) {
              _goToNext(activities);
            } else if (details.primaryVelocity! > 100) {
              _goToPrev(activities);
            }
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF131722).withValues(alpha: 0.92)
                : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.09)
                  : Colors.black.withValues(alpha: 0.06),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.35)
                    : Colors.black.withValues(alpha: 0.04),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: activityColor.withValues(alpha: isDark ? 0.08 : 0.04),
                blurRadius: 12,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Row(
            children: [
              // ─── 1. LIVE BADGE WITH PULSING DOT ───
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF3838).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFFF3838).withValues(alpha: 0.3),
                    width: 0.8,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedBuilder(
                      animation: _pulseAnimation,
                      builder: (context, child) {
                        final l10n = AppLocalizations.of(context)!;
                        return Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFFFF3838)
                                .withValues(alpha: _pulseAnimation.value),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFFF3838)
                                    .withValues(alpha: _pulseAnimation.value * 0.8),
                                blurRadius: 4,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 5),
                    Text(
                      l10n.communityLiveBadge,
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.8,
                        color: const Color(0xFFFF4D4D),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              // ─── 2. SEPARATOR DIVIDER ───
              Container(
                width: 1,
                height: 22,
                color: isDark
                    ? Colors.white.withValues(alpha: 0.12)
                    : Colors.black.withValues(alpha: 0.08),
              ),

              const SizedBox(width: 10),

              // ─── 3. ACTIVITY CONTENT (ANIMATED SLIDE & FADE) ───
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder: (child, animation) {
                    final slideAnimation = Tween<Offset>(
                      begin: const Offset(0.0, 0.4),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ));
                    return SlideTransition(
                      position: slideAnimation,
                      child: FadeTransition(
                        opacity: animation,
                        child: child,
                      ),
                    );
                  },
                  child: Row(
                    key: ValueKey<String>(currentItem.id),
                    children: [
                      // Avatar / Type icon
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: activityColor.withValues(alpha: 0.15),
                          border: Border.all(
                            color: activityColor.withValues(alpha: 0.4),
                            width: 1,
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: currentItem.userAvatar != null &&
                                currentItem.userAvatar!.isNotEmpty
                            ? Image.network(
                                currentItem.userAvatar!,
                                fit: BoxFit.cover,
                                errorBuilder: (c, e, s) => Icon(
                                  _getActivityIcon(currentItem.type),
                                  size: 15,
                                  color: activityColor,
                                ),
                              )
                            : Icon(
                                _getActivityIcon(currentItem.type),
                                size: 15,
                                color: activityColor,
                              ),
                      ),

                      const SizedBox(width: 9),

                      // Text message
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _getFormattedMessage(l10n, currentItem),
                              style: GoogleFonts.outfit(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? const Color(0xFFF1F2F6)
                                    : const Color(0xFF1E272E),
                                height: 1.2,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 8),

                      // Relative time badge
                      Text(
                        _getTimeAgoText(l10n, currentItem.timestamp),
                        style: GoogleFonts.outfit(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.4)
                              : Colors.black.withValues(alpha: 0.4),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 8),

              // ─── 4. ACTION CHEVRON ───
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: isDark
                    ? Colors.white.withValues(alpha: 0.35)
                    : Colors.black.withValues(alpha: 0.35),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
