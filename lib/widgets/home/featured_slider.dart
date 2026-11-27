import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:async';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../screens/story_detail_screen.dart';
import '../../services/firestore_helper.dart';

class FeaturedSlider extends StatelessWidget {
  const FeaturedSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('app_config')
          .doc('featured')
          .snapshots(),
      builder: (context, configSnap) {
        if (!configSnap.hasData || !configSnap.data!.exists) {
          return const SizedBox.shrink();
        }
        final configData = configSnap.data!.data() as Map<String, dynamic>?;
        final List<String> storyIds =
            (configData?['storyIds'] as List<dynamic>?)?.cast<String>() ?? [];
        if (storyIds.isEmpty) return const SizedBox.shrink();
        return FeaturedSliderContent(storyIds: storyIds);
      },
    );
  }
}

class FeaturedSliderContent extends StatefulWidget {
  final List<String> storyIds;
  const FeaturedSliderContent({super.key, required this.storyIds});
  @override
  State<FeaturedSliderContent> createState() => _FeaturedSliderContentState();
}

class _FeaturedSliderContentState extends State<FeaturedSliderContent> {
  PageController? _pageController;
  Timer? _sliderTimer;
  double _currentPage = 0;
  double? _lastFraction;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    double screenWidth = MediaQuery.of(context).size.width;
    double fraction;
    if (screenWidth >= 1000) {
      fraction = 0.25;
    } else if (screenWidth >= 600) {
      fraction = 0.35;
    } else {
      fraction = 0.50;
    }

    if (_pageController == null || _lastFraction != fraction) {
      _reinitializeController(fraction);
    }
  }

  void _reinitializeController(double fraction) {
    int initialPage = 0;
    if (_pageController != null) {
      if (_pageController!.hasClients) {
        initialPage = _pageController!.page?.round() ?? 0;
      }
      _pageController!.dispose();
    } else {
      initialPage = _currentPage.round();
    }

    _lastFraction = fraction;
    _pageController =
        PageController(initialPage: initialPage, viewportFraction: fraction);

    _pageController!.addListener(() {
      if (!mounted || !_pageController!.hasClients) return;
      final double newPage = _pageController!.page!;
      if (SchedulerBinding.instance.schedulerPhase ==
          SchedulerPhase.persistentCallbacks) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) setState(() => _currentPage = newPage);
        });
      } else {
        setState(() => _currentPage = newPage);
      }
    });
    _startSliderTimer();
  }

  @override
  void dispose() {
    _sliderTimer?.cancel();
    _pageController?.dispose();
    super.dispose();
  }

  void _startSliderTimer() {
    _sliderTimer?.cancel();
    if (widget.storyIds.length > 1) {
      _sliderTimer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
        if (!mounted ||
            widget.storyIds.isEmpty ||
            _pageController == null ||
            !_pageController!.hasClients) {
          return;
        }
        final int nextPage =
            (_currentPage.round() + 1) % widget.storyIds.length;
        _pageController!.animateToPage(nextPage,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOutQuart);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.storyIds.isEmpty || _pageController == null) {
      return const SizedBox.shrink();
    }
    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth * _pageController!.viewportFraction;
    double autoHeight = cardWidth * 1.2;
    if (autoHeight > 400) autoHeight = 400;
    if (autoHeight < 200) autoHeight = 200;

    return Column(
      children: [
        SizedBox(
          height: autoHeight,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.storyIds.length,
            onPageChanged: (index) => _startSliderTimer(),
            itemBuilder: (context, index) {
              double relativePosition = index - _currentPage;
              double scale =
                  (1 - (relativePosition.abs() * 0.2)).clamp(0.8, 1.0);
              double opacity =
                  (1 - (relativePosition.abs() * 0.3)).clamp(0.5, 1.0);
              return Transform.scale(
                scale: scale,
                child: Opacity(
                  opacity: opacity,
                  child: _buildFeaturedStoryCard(widget.storyIds[index]),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        _buildIndicators(),
      ],
    );
  }

  Widget _buildIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: widget.storyIds.asMap().entries.map((entry) {
        bool isSelected = _currentPage.round() == entry.key;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: isSelected ? 18.0 : 6.0,
          height: 4.0,
          margin: const EdgeInsets.symmetric(horizontal: 3.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: isSelected ? Colors.orange : Colors.grey.withOpacity(0.3),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFeaturedStoryCard(String storyId) {
    if (storyId.trim().isEmpty) return const SizedBox.shrink();
    return FutureBuilder<DocumentSnapshot>(
      future: FirestoreHelper.getSmartDoc(
          FirebaseFirestore.instance.collection('stories').doc(storyId)),
      builder: (context, storySnap) {
        if (!storySnap.hasData || !storySnap.data!.exists) {
          return Container(
              decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(20)));
        }
        final data = storySnap.data!.data() as Map<String, dynamic>;
        final l10n = AppLocalizations.of(context)!;
        return GestureDetector(
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (c) => StoryDetailScreen(
                      storyTitle: data['title'] ?? "",
                      imageUrl: data['coverUrl'] ?? "",
                      storyId: storyId))),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: const Offset(0, 4))
                ]),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(data['coverUrl'] ?? "", fit: BoxFit.cover),
                  Container(
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                        Colors.black.withOpacity(0.8),
                        Colors.transparent
                      ]))),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.editorsChoice.toUpperCase(),
                            style: const TextStyle(
                                color: Colors.orangeAccent,
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
                                letterSpacing: 1.2)),
                        const SizedBox(height: 4),
                        Text(data['title'] ?? "",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14)),
                        Text(data['authorName'] ?? "",
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
