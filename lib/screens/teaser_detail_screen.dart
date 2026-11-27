import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../models/story_teaser.dart';
import 'discover_feed_item.dart';

class TeaserDetailScreen extends StatefulWidget {
  final List<StoryTeaser> initialTeasers;
  final int initialIndex;

  const TeaserDetailScreen({
    super.key,
    required this.initialTeasers,
    required this.initialIndex,
  });

  @override
  State<TeaserDetailScreen> createState() => _TeaserDetailScreenState();
}

class _TeaserDetailScreenState extends State<TeaserDetailScreen> {
  late PageController _pageController;
  late List<StoryTeaser> _teasers;
  bool _isLoadingMore = false;
  bool _hasMoreGlobal = true;
  DocumentSnapshot? _lastGlobalDoc;

  @override
  void initState() {
    super.initState();
    _teasers = List.from(widget.initialTeasers);
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _fetchGlobalTeasers() async {
    if (_isLoadingMore || !_hasMoreGlobal) return;

    setState(() {
      _isLoadingMore = true;
    });

    try {
      Query query = FirebaseFirestore.instance
          .collection('story_teasers')
          .orderBy('createdAt', descending: true)
          .limit(10);

      if (_lastGlobalDoc != null) {
        query = query.startAfterDocument(_lastGlobalDoc!);
      }

      final snapshot = await query.get();

      if (snapshot.docs.isEmpty) {
        setState(() {
          _hasMoreGlobal = false;
          _isLoadingMore = false;
        });
        return;
      }

      _lastGlobalDoc = snapshot.docs.last;
      final newTeasers = snapshot.docs
          .map((doc) => StoryTeaser.fromFirestore(doc))
          .where((t) => !_teasers.any((existing) => existing.id == t.id))
          .toList();

      setState(() {
        _teasers.addAll(newTeasers);
        _isLoadingMore = false;
        if (snapshot.docs.length < 10) _hasMoreGlobal = false;
      });
    } catch (e) {
      debugPrint("Error fetching global teasers: $e");
      setState(() {
        _isLoadingMore = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon:
              const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: _teasers.length + (_hasMoreGlobal ? 1 : 0),
        onPageChanged: (index) {
          if (index >= _teasers.length - 2) {
            _fetchGlobalTeasers();
          }
        },
        itemBuilder: (context, index) {
          if (index == _teasers.length) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }
          return DiscoverFeedItem(teaser: _teasers[index]);
        },
      ),
    );
  }
}
