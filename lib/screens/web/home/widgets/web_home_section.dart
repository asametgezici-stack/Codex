import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../widgets/poster_card.dart';
import '../../../../screens/story_detail_screen.dart';

class WebHomeSection extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> stories;
  final bool isLoading;

  const WebHomeSection({
    super.key,
    required this.title,
    required this.stories,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (!isLoading && stories.isEmpty) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerColor = isDark ? Colors.white : Colors.black87;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: headerColor,
                ),
              ),
              TextButton(
                onPressed: () {
                    // TODO: Navigate to full list/category
                },
                child: Text(l10n.seeAll, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.orange),
                ),
              )
            ],
          ),
        ),
        SizedBox(
          height: 320, 
          child: isLoading 
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 40),
                itemCount: stories.length,
                itemBuilder: (context, index) {
                  final data = stories[index];
                  final docId = data['_id'] as String? ?? '';
                  return Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: _HoverableStoryCard(
                      storyId: docId,
                      data: data,
                    ),
                  );
                },
              ),
        ),
      ],
    );
  }
}

class _HoverableStoryCard extends StatefulWidget {
  final String storyId;
  final Map<String, dynamic> data;

  const _HoverableStoryCard({required this.storyId, required this.data});

  @override
  State<_HoverableStoryCard> createState() => _HoverableStoryCardState();
}

class _HoverableStoryCardState extends State<_HoverableStoryCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: GestureDetector(
          onTap: () {
             Navigator.push(
               context,
               MaterialPageRoute(
                 builder: (c) => StoryDetailScreen(
                   storyTitle: widget.data['title'] ?? "",
                   imageUrl: widget.data['coverUrl'] ?? "",
                   storyId: widget.storyId,
                 ),
               ),
             );
          },
          child: SizedBox(
            width: 180,
            child: PosterCard(
              title: widget.data['title'] ?? "",
              authorName: widget.data['authorName'] ?? "",
              imageUrl: widget.data['coverUrl'] ?? "",
              viewCount: widget.data['stats']?['views'] ?? 0,
              voteCount: widget.data['stats']?['likes'] ?? 0,
              isCompleted: widget.data['isCompleted'] ?? false,
              isOriginal: widget.data['isOriginal'] ?? false,
              isCodexLibrary: widget.data['isCodexLibrary'] ??
                  (widget.data['authorId'] == 'codex_library_official'),
            ),
          ),
        ),
      ),
    );
  }
}
