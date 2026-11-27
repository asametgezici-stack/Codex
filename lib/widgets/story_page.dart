import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'chapter_content_view.dart';

class StoryPage extends ConsumerStatefulWidget {
  final DocumentSnapshot story;

  const StoryPage({super.key, required this.story});

  @override
  ConsumerState<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends ConsumerState<StoryPage> {
  Future<DocumentSnapshot?>? _firstChapterFuture;

  @override
  void initState() {
    super.initState();
    _firstChapterFuture = _fetchFirstChapter();
  }

  Future<DocumentSnapshot?> _fetchFirstChapter() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.story.id)
          .collection('chapters')
          .orderBy('publishedDate', descending: false)
          .limit(1)
          .get();

      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.first;
      }
      return null;
    } catch (e) {
      debugPrint("Error fetching first chapter: $e");
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DocumentSnapshot?>(
      future: _firstChapterFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError || !snapshot.hasData || snapshot.data == null) {
          return const Center(child: Text("Couldn't load the first chapter."));
        }

        final chapterDoc = snapshot.data!;
        final chapterData = chapterDoc.data() as Map<String, dynamic>;
        final storyData = widget.story.data() as Map<String, dynamic>;

        return ChapterContentView(
          storyId: widget.story.id,
          chapterId: chapterDoc.id,
          chapterContent: chapterData['content'] ?? "",
          authorId: storyData['authorId'] ?? "",
          storyTitle: storyData['title'] ?? "Untitled",
          authorName: storyData['authorName'] ?? "Unknown",
        );
      },
    );
  }
}
