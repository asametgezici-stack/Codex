import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../theme/app_theme.dart';

/// Generic shimmer wrapper that adapts to Midnight Paper (Dark) & Warm Editorial (Light)
class SkeletonShim extends StatelessWidget {
  final Widget child;

  const SkeletonShim({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final t = CodexTokens.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Shimmer.fromColors(
      baseColor: t.surfaceElevated,
      highlightColor: isDark ? const Color(0xFF2B3144) : Colors.white,
      enabled: true,
      child: child,
    );
  }
}

/// Reusable skeleton building block
class _SkeletonBox extends StatelessWidget {
  final double? width;
  final double height;
  final double radius;

  const _SkeletonBox({this.width, required this.height, this.radius = 8});

  @override
  Widget build(BuildContext context) {
    final t = CodexTokens.of(context);
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

/// Skeleton for Story Cards (Home, Profile, Search)
class StoryCardSkeleton extends StatelessWidget {
  const StoryCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SkeletonShim(
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        width: 130,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SkeletonBox(height: 180, radius: 12),
            const SizedBox(height: 10),
            const _SkeletonBox(height: 14, width: 110, radius: 4),
            const SizedBox(height: 6),
            const _SkeletonBox(height: 12, width: 80, radius: 4),
          ],
        ),
      ),
    );
  }
}

/// Skeleton for Discussion/Feed Items
class FeedItemSkeleton extends StatelessWidget {
  const FeedItemSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final t = CodexTokens.of(context);
    return SkeletonShim(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: t.borderSubtle),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(radius: 22, backgroundColor: t.surfaceElevated),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SkeletonBox(width: 100, height: 14, radius: 4),
                    SizedBox(height: 6),
                    _SkeletonBox(width: 60, height: 12, radius: 4),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            const _SkeletonBox(width: double.infinity, height: 14, radius: 4),
            const SizedBox(height: 8),
            const _SkeletonBox(width: 200, height: 14, radius: 4),
          ],
        ),
      ),
    );
  }
}

/// Skeleton for Profile Header
class ProfileHeaderSkeleton extends StatelessWidget {
  const ProfileHeaderSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SkeletonShim(
      child: Column(
        children: [
          Container(height: 200, color: Colors.white),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _SkeletonBox(width: 80, height: 40),
              SizedBox(width: 16),
              _SkeletonBox(width: 80, height: 40),
            ],
          )
        ],
      ),
    );
  }
}

/// Skeleton for Discover/BookTok Feed (full screen vertical card)
class DiscoverFeedSkeleton extends StatelessWidget {
  const DiscoverFeedSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SkeletonShim(
      child: Container(
        color: Colors.black,
        child: Stack(
          children: [
            // Full-screen background
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.grey.shade900, Colors.black],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            // Center text area
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _SkeletonBox(width: 260, height: 20, radius: 4),
                    SizedBox(height: 12),
                    _SkeletonBox(width: 220, height: 20, radius: 4),
                    SizedBox(height: 12),
                    _SkeletonBox(width: 180, height: 20, radius: 4),
                  ],
                ),
              ),
            ),
            // Right action bar
            Positioned(
              right: 16,
              bottom: 150,
              child: Column(
                children: [
                  CircleAvatar(radius: 24, backgroundColor: Colors.white24),
                  SizedBox(height: 20),
                  _SkeletonBox(width: 36, height: 36, radius: 18),
                  SizedBox(height: 20),
                  _SkeletonBox(width: 36, height: 36, radius: 18),
                  SizedBox(height: 20),
                  _SkeletonBox(width: 36, height: 36, radius: 18),
                ],
              ),
            ),
            // Bottom info
            Positioned(
              left: 16,
              bottom: 40,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SkeletonBox(width: 80, height: 28, radius: 14),
                  SizedBox(height: 12),
                  _SkeletonBox(width: 200, height: 22, radius: 4),
                  SizedBox(height: 8),
                  _SkeletonBox(width: 120, height: 14, radius: 4),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Skeleton for Chapter List
class ChapterListSkeleton extends StatelessWidget {
  final int count;
  const ChapterListSkeleton({super.key, this.count = 5});

  @override
  Widget build(BuildContext context) {
    return SkeletonShim(
      child: Column(
        children: List.generate(count, (i) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SkeletonBox(width: 180, height: 14, radius: 4),
                    SizedBox(height: 6),
                    _SkeletonBox(width: 100, height: 12, radius: 4),
                  ],
                ),
              ),
              const _SkeletonBox(width: 50, height: 14, radius: 4),
            ],
          ),
        )),
      ),
    );
  }
}

/// Skeleton for Wallet/Coin Screen
class WalletSkeleton extends StatelessWidget {
  const WalletSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SkeletonShim(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Balance card
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            const SizedBox(height: 24),
            // Action buttons row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(3, (_) => Column(
                children: [
                  _SkeletonBox(width: 56, height: 56, radius: 16),
                  SizedBox(height: 8),
                  _SkeletonBox(width: 60, height: 12, radius: 4),
                ],
              )),
            ),
            const SizedBox(height: 24),
            // Transaction list
            ...List.generate(4, (_) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  const CircleAvatar(radius: 20, backgroundColor: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SkeletonBox(width: 140, height: 14, radius: 4),
                        SizedBox(height: 4),
                        _SkeletonBox(width: 80, height: 12, radius: 4),
                      ],
                    ),
                  ),
                  const _SkeletonBox(width: 60, height: 16, radius: 4),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

/// Skeleton for Search Results
class SearchResultSkeleton extends StatelessWidget {
  final int count;
  const SearchResultSkeleton({super.key, this.count = 6});

  @override
  Widget build(BuildContext context) {
    return SkeletonShim(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(count, (_) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Container(
                  width: 60, height: 85,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SkeletonBox(width: 180, height: 16, radius: 4),
                      SizedBox(height: 6),
                      _SkeletonBox(width: 120, height: 13, radius: 4),
                      SizedBox(height: 8),
                      _SkeletonBox(width: 200, height: 12, radius: 4),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ),
      ),
    );
  }
}

/// Skeleton for Notification List
class NotificationListSkeleton extends StatelessWidget {
  final int count;
  const NotificationListSkeleton({super.key, this.count = 8});

  @override
  Widget build(BuildContext context) {
    return SkeletonShim(
      child: Column(
        children: List.generate(count, (_) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(radius: 22, backgroundColor: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SkeletonBox(width: double.infinity, height: 14, radius: 4),
                    SizedBox(height: 6),
                    _SkeletonBox(width: 160, height: 12, radius: 4),
                    SizedBox(height: 4),
                    _SkeletonBox(width: 80, height: 10, radius: 4),
                  ],
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }
}

/// Skeleton for Comment List
class CommentListSkeleton extends StatelessWidget {
  final int count;
  const CommentListSkeleton({super.key, this.count = 4});

  @override
  Widget build(BuildContext context) {
    return SkeletonShim(
      child: Column(
        children: List.generate(count, (_) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(radius: 18, backgroundColor: Colors.white),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _SkeletonBox(width: 90, height: 13, radius: 4),
                        SizedBox(width: 8),
                        _SkeletonBox(width: 50, height: 10, radius: 4),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const _SkeletonBox(width: double.infinity, height: 12, radius: 4),
                    const SizedBox(height: 4),
                    const _SkeletonBox(width: 140, height: 12, radius: 4),
                  ],
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }
}

/// Skeleton for Codex Wrapped cards
class WrappedCardSkeleton extends StatelessWidget {
  const WrappedCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SkeletonShim(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.grey.shade900, Colors.grey.shade800],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SkeletonBox(width: 80, height: 80, radius: 40),
            SizedBox(height: 32),
            _SkeletonBox(width: 200, height: 24, radius: 6),
            SizedBox(height: 16),
            _SkeletonBox(width: 260, height: 48, radius: 8),
            SizedBox(height: 24),
            _SkeletonBox(width: 160, height: 16, radius: 4),
          ],
        ),
      ),
    );
  }
}

/// Skeleton for Story Detail screen
class StoryDetailSkeleton extends StatelessWidget {
  const StoryDetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SkeletonShim(
      child: Column(
        children: [
          // Cover
          Container(height: 300, color: Colors.white),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SkeletonBox(width: 220, height: 22, radius: 4),
                const SizedBox(height: 8),
                const _SkeletonBox(width: 140, height: 14, radius: 4),
                const SizedBox(height: 20),
                // Stats row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(3, (_) => Column(
                    children: [
                      _SkeletonBox(width: 50, height: 20, radius: 4),
                      SizedBox(height: 4),
                      _SkeletonBox(width: 40, height: 12, radius: 4),
                    ],
                  )),
                ),
                const SizedBox(height: 20),
                // Summary lines
                const _SkeletonBox(width: double.infinity, height: 14, radius: 4),
                const SizedBox(height: 6),
                const _SkeletonBox(width: double.infinity, height: 14, radius: 4),
                const SizedBox(height: 6),
                const _SkeletonBox(width: 200, height: 14, radius: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
