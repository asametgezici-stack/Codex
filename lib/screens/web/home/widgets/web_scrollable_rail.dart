import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'web_story_card.dart';

class WebScrollableRail extends StatefulWidget {
  final String title;
  final String? subtitle;
  final Future<List<Map<String, dynamic>>> future;
  final VoidCallback? onViewAll;
  final String? badgeText;
  final Color? badgeColor;

  const WebScrollableRail({
    super.key,
    required this.title,
    this.subtitle,
    required this.future,
    this.onViewAll,
    this.badgeText,
    this.badgeColor,
  });

  @override
  State<WebScrollableRail> createState() => _WebScrollableRailState();
}

class _WebScrollableRailState extends State<WebScrollableRail> {
  final ScrollController _scrollController = ScrollController();
  bool _canScrollLeft = false;
  bool _canScrollRight = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_checkScrollButtons);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_checkScrollButtons);
    _scrollController.dispose();
    super.dispose();
  }

  void _checkScrollButtons() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    final canLeft = currentScroll > 10;
    final canRight = currentScroll < maxScroll - 10;

    if (canLeft != _canScrollLeft || canRight != _canScrollRight) {
      setState(() {
        _canScrollLeft = canLeft;
        _canScrollRight = canRight;
      });
    }
  }

  void _scroll(double offset) {
    if (!_scrollController.hasClients) return;
    final target = (_scrollController.offset + offset).clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );
    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerColor = isDark ? Colors.white : Colors.black87;

    return FutureBuilder<List<Map<String, dynamic>>>(
      future: widget.future,
      builder: (context, snapshot) {
        final l10n = AppLocalizations.of(context)!;
        if (!snapshot.hasData && snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingSkeleton();
        }

        final stories = snapshot.data ?? [];
        if (stories.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: GoogleFonts.outfit(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: headerColor,
                          ),
                        ),
                        if (widget.subtitle != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            widget.subtitle!,
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              color: isDark ? Colors.white60 : Colors.black54,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (widget.onViewAll != null)
                    TextButton(
                      onPressed: widget.onViewAll,
                      child: Text(l10n.tumunuGor, style: GoogleFonts.outfit(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  const SizedBox(width: 8),
                  // Left Arrow Button
                  IconButton(
                    onPressed: _canScrollLeft ? () => _scroll(-580) : null,
                    icon: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: _canScrollLeft ? 0.12 : 0.04)
                            : Colors.black.withValues(alpha: _canScrollLeft ? 0.08 : 0.02),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.chevron_left_rounded,
                        size: 18,
                        color: _canScrollLeft
                            ? headerColor
                            : (isDark ? Colors.white24 : Colors.black26),
                      ),
                    ),
                  ),
                  // Right Arrow Button
                  IconButton(
                    onPressed: _canScrollRight ? () => _scroll(580) : null,
                    icon: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: _canScrollRight ? 0.12 : 0.04)
                            : Colors.black.withValues(alpha: _canScrollRight ? 0.08 : 0.02),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: _canScrollRight
                            ? headerColor
                            : (isDark ? Colors.white24 : Colors.black26),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Horizontal Story Cards List
            SizedBox(
              height: 295,
              child: ListView.builder(
                controller: _scrollController,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                itemCount: stories.length,
                itemBuilder: (context, index) {
                  final storyData = stories[index];
                  final storyId = storyData['_id'] ?? storyData['id'] ?? storyData['storyId'] ?? storyData['docId'] ?? '';

                  return Padding(
                    padding: const EdgeInsets.only(right: 18),
                    child: WebStoryCard(
                      storyId: storyId,
                      data: storyData,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Widget _buildLoadingSkeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Container(
            width: 200,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.grey.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 295,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: 5,
            itemBuilder: (_, __) => Container(
              width: 190,
              height: 285,
              margin: const EdgeInsets.only(right: 18),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
