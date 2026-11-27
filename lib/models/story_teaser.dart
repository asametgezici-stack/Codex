import 'package:cloud_firestore/cloud_firestore.dart';

class StoryTeaser {
  final String id;
  final String? storyId;
  final String authorId;
  final String? authorName;
  final String? authorPic;
  final String? storyTitle;
  final String? storyAuthorName;
  
  final String teaserText; // The quote or summary
  final String? description; // User's custom comment/explanation
  final String? backgroundImageUrl;
  final String? backgroundVideoUrl;
  final String? backgroundAudioUrl;
  
  final List<String> gradientColors; // Fallback gradient
  final int likesCount;
  final int viewsCount;
  final DateTime createdAt;
  
  StoryTeaser({
    required this.id,
    this.storyId,
    required this.authorId,
    this.authorName,
    this.authorPic,
    this.storyTitle,
    this.storyAuthorName,
    required this.teaserText,
    this.description,
    this.backgroundImageUrl,
    this.backgroundVideoUrl,
    this.backgroundAudioUrl,
    required this.gradientColors,
    required this.likesCount,
    required this.viewsCount,
    required this.createdAt,
  });

  factory StoryTeaser.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    
    // Parse gradient colors from hex strings if available
    List<String> colors = [];
    if (data['gradientColors'] != null) {
      colors = List<String>.from(data['gradientColors']);
    }

    return StoryTeaser(
      id: doc.id,
      storyId: data['storyId'],
      authorId: data['authorId'] ?? '',
      authorName: data['authorName'],
      authorPic: data['authorPic'],
      storyTitle: data['storyTitle'],
      storyAuthorName: data['storyAuthorName'],
      teaserText: data['teaserText'] ?? '',
      description: data['description'],
      backgroundImageUrl: data['backgroundImageUrl'],
      backgroundVideoUrl: data['backgroundVideoUrl'],
      backgroundAudioUrl: data['backgroundAudioUrl'],
      gradientColors: colors.isEmpty ? ['#FF9A9E', '#FECFEF'] : colors,
      likesCount: data['likesCount'] ?? 0,
      viewsCount: data['viewsCount'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'storyId': storyId,
      'authorId': authorId,
      'authorName': authorName,
      'authorPic': authorPic,
      'storyTitle': storyTitle,
      'storyAuthorName': storyAuthorName,
      'teaserText': teaserText,
      'description': description,
      'backgroundImageUrl': backgroundImageUrl,
      'backgroundVideoUrl': backgroundVideoUrl,
      'backgroundAudioUrl': backgroundAudioUrl,
      'gradientColors': gradientColors,
      'likesCount': likesCount,
      'viewsCount': viewsCount,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
