import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Codex Akıllı Tavsiye ve Sıralama Motoru (Recommendation Engine)
/// Instagram, TikTok ve Hacker News/Reddit 'Gravity' algoritmalarından ilham alınmıştır.
class RecommendationEngine {
  RecommendationEngine._();
  static final RecommendationEngine instance = RecommendationEngine._();

  // -------------------------------------------------------------
  // 1. ZAMAN ERİMESİ (GRAVITY / TIME DECAY)
  // -------------------------------------------------------------

  /// Hacker News / Reddit Gravity zaman erimesi fonksiyonu.
  /// Formül: 1 / (saat + offset)^gravity
  /// Yeni içeriklerin viral olabilmesini sağlarken eski içerikleri doğal olarak geriletir.
  static double calculateTimeDecay({
    required DateTime? timestamp,
    double gravity = 1.35,
    int offsetHours = 2,
  }) {
    if (timestamp == null) return 0.1;
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    final hours = max(0.0, difference.inMinutes / 60.0);
    return 1.0 / pow(hours + offsetHours, gravity);
  }

  // -------------------------------------------------------------
  // 2. HİKAYE SKORLAMA (CODEX STORY SCORE - CSS)
  // -------------------------------------------------------------

  /// Bir hikayenin kullanıcıya özel tavsiye puanını hesaplar.
  /// Formül: (İlgi Uyumu + Ağırlıklı Etkileşim + Tutunma Kalitesi) * Zaman Erimesi
  static double calculateStoryScore(
    Map<String, dynamic> data, {
    Map<String, dynamic>? userGenreAffinity,
    List<String>? userRecentTags,
    Set<String>? libraryStoryIds,
  }) {
    final storyId = data['_id'] ?? data['id'] ?? '';
    
    // Eğer kullanıcı bu hikayeyi zaten kütüphanesine eklemişse tavsiyede ceza ver
    final bool isAlreadyInLibrary = libraryStoryIds != null && libraryStoryIds.contains(storyId);
    final double libraryPenalty = isAlreadyInLibrary ? 0.35 : 1.0;

    // --- A. Etkileşim & Popülerlik (Engagement) ---
    final stats = data['stats'] as Map<String, dynamic>? ?? {};
    final int views = (stats['views'] as num?)?.toInt() ?? 0;
    final int likes = (stats['likes'] as num?)?.toInt() ?? 0;
    final int comments = (stats['comments'] as num?)?.toInt() ?? 0;
    final int shares = (stats['shares'] as num?)?.toInt() ?? (data['shareCount'] as num?)?.toInt() ?? 0;
    final double rating = (stats['rating'] as num?)?.toDouble() ?? (data['rating'] as num?)?.toDouble() ?? 0.0;
    final int ratingCount = (stats['ratingCount'] as num?)?.toInt() ?? 0;

    // Ağırlıklar: Views=1, Likes=8, Comments=20, Shares=25
    double engagementScore = (views * 1.0) + (likes * 8.0) + (comments * 20.0) + (shares * 25.0);

    // Rating çarpanı: 4.0 ve üzeri ekstra ödüllendirilir, 3.0 altı düşürülür
    if (ratingCount > 0 && rating > 0) {
      final ratingBoost = (rating - 3.0) * min(ratingCount, 50) * 8.0;
      engagementScore += ratingBoost;
    }
    engagementScore = max(1.0, engagementScore);

    // --- B. Kişisel İlgi Uyumu (User Affinity) ---
    double affinityMultiplier = 1.0;
    if (userGenreAffinity != null && userGenreAffinity.isNotEmpty) {
      final categories = (data['categories'] as List?)?.map((e) => e.toString()).toList() ?? [];
      double matchScore = 0.0;
      
      for (final cat in categories) {
        final affinityCount = (userGenreAffinity[cat] as num?)?.toInt() ?? 0;
        if (affinityCount > 0) {
          // Logaritmik artış: 1 okuma = +0.4, 5 okuma = +1.0, 20 okuma = +1.6
          matchScore += log(affinityCount + 1) * 0.6;
        }
      }

      // Etiket (Tag) eşleşmesi
      if (userRecentTags != null && userRecentTags.isNotEmpty) {
        final storyTags = (data['tags'] as List?)?.map((e) => e.toString().toLowerCase()).toList() ?? [];
        for (final tag in storyTags) {
          if (userRecentTags.contains(tag)) {
            matchScore += 0.8;
          }
        }
      }

      affinityMultiplier = 1.0 + min(3.5, matchScore); // En fazla 4.5x katlama
    }

    // --- C. Tamamlama & Kalite Çarpanı (Retention Boost) ---
    double retentionMultiplier = 1.0;
    final bool isCompleted = data['isCompleted'] == true;
    if (isCompleted) {
      retentionMultiplier += 0.15; // Tamamlanmış eserler okur için daha doyurucudur
    }
    final int chapterCount = (data['chapterCount'] as num?)?.toInt() ?? 0;
    if (chapterCount >= 5) {
      retentionMultiplier += 0.20; // Yeterli içeriği olan eserler
    }

    // --- D. Zaman Erimesi (Time Decay) ---
    DateTime? releaseDate;
    final createdAt = data['createdAt'];
    final updatedAt = data['updatedAt'] ?? data['lastChapterAt'];
    final timeRef = updatedAt ?? createdAt;

    if (timeRef is Timestamp) {
      releaseDate = timeRef.toDate();
    } else if (timeRef is String) {
      releaseDate = DateTime.tryParse(timeRef);
    } else if (timeRef is int) {
      releaseDate = DateTime.fromMillisecondsSinceEpoch(timeRef);
    }

    // Son güncellenen veya eklenen içerikler için zaman erimesi
    final double decay = calculateTimeDecay(timestamp: releaseDate, gravity: 1.15, offsetHours: 6);

    // Nihai Skor:
    final double totalScore = (engagementScore * affinityMultiplier * retentionMultiplier * libraryPenalty) * decay;
    return totalScore;
  }

  // -------------------------------------------------------------
  // 3. TARTIŞMALAR VİRAL HIZ SKORU (DISCUSSION VELOCITY - DVS)
  // -------------------------------------------------------------

  /// Tartışma gönderilerinin popülerlik ve trend skorunu hesaplar (Reddit/Twitter Hot algoritması).
  static double calculateDiscussionVelocity(Map<String, dynamic> data) {
    final likesList = data['likes'] as List? ?? [];
    final int likeCount = likesList.length;
    final int commentCount = (data['commentCount'] as num?)?.toInt() ?? 0;
    final repostsList = data['reposts'] as List? ?? [];
    final int repostCount = repostsList.length;
    final int viewCount = (data['views'] as num?)?.toInt() ?? 0;

    // Etkileşim Puanı:
    final double interactionSum = (likeCount * 2.0) + (commentCount * 4.5) + (repostCount * 6.0) + (viewCount * 0.1);

    // Tarih:
    DateTime? timestamp;
    final timeRaw = data['timestamp'] ?? data['createdAt'];
    if (timeRaw is Timestamp) {
      timestamp = timeRaw.toDate();
    } else if (timeRaw is String) {
      timestamp = DateTime.tryParse(timeRaw);
    } else if (timeRaw is int) {
      timestamp = DateTime.fromMillisecondsSinceEpoch(timeRaw);
    }

    // Tartışmalarda zaman erimesi daha serttir (gravity: 1.35)
    final double decay = calculateTimeDecay(timestamp: timestamp, gravity: 1.35, offsetHours: 2);

    return interactionSum * decay;
  }

  // -------------------------------------------------------------
  // 4. HİBRİT AKIŞ HARMANLAYICI (DIVERSITY & RE-RANKING)
  // -------------------------------------------------------------

  /// TikTok & Instagram tarzı çeşitlilik filtresi:
  /// - %60 Kişisel İlgi (Affinity)
  /// - %20 Trend & Viral
  /// - %15 Yeni / Keşfedilmeyi Bekleyen
  /// - %5 Sosyal / Farklı
  /// Aynı kategoriden veya aynı yazardan üst üste 2'den fazla hikaye dizilmez.
  static List<Map<String, dynamic>> blendStories({
    required List<Map<String, dynamic>> affinityStories,
    required List<Map<String, dynamic>> trendingStories,
    required List<Map<String, dynamic>> freshStories,
    int limit = 15,
  }) {
    final Map<String, Map<String, dynamic>> seen = {};
    final List<Map<String, dynamic>> result = [];

    // Yardımcı: Zaten eklenmiş mi kontrolü
    bool isUnique(Map<String, dynamic> s) {
      final id = s['_id'] ?? s['id'] ?? '';
      if (id.isEmpty || seen.containsKey(id)) return false;
      return true;
    }

    int affIdx = 0;
    int trendIdx = 0;
    int freshIdx = 0;

    // Döngü ile oranları dağıt (Her 5 içerikte: 3 İlgi + 1 Trend + 1 Yeni)
    while (result.length < limit && (affIdx < affinityStories.length || trendIdx < trendingStories.length || freshIdx < freshStories.length)) {
      // 1. İlgi Alanı (3 adet)
      int addedAff = 0;
      while (addedAff < 3 && affIdx < affinityStories.length) {
        final item = affinityStories[affIdx++];
        if (isUnique(item) && _passesDiversityCheck(result, item)) {
          seen[item['_id'] ?? item['id']] = item;
          result.add(item);
          addedAff++;
        }
      }

      // 2. Trend (1 adet)
      if (trendIdx < trendingStories.length) {
        final item = trendingStories[trendIdx++];
        if (isUnique(item) && _passesDiversityCheck(result, item)) {
          seen[item['_id'] ?? item['id']] = item;
          result.add(item);
        }
      }

      // 3. Taze / Keşif (1 adet)
      if (freshIdx < freshStories.length) {
        final item = freshStories[freshIdx++];
        if (isUnique(item) && _passesDiversityCheck(result, item)) {
          seen[item['_id'] ?? item['id']] = item;
          result.add(item);
        }
      }

      // Eğer sıkışırsa (diversity filtresi yüzünden ilerleyemezse), kalan adayları doğrudan tüket
      if (addedAff == 0 && trendIdx >= trendingStories.length && freshIdx >= freshStories.length) {
        while (result.length < limit && affIdx < affinityStories.length) {
          final item = affinityStories[affIdx++];
          if (isUnique(item)) {
            seen[item['_id'] ?? item['id']] = item;
            result.add(item);
          }
        }
        break;
      }
    }

    return result.take(limit).toList();
  }

  /// Aynı yazarın ardışık yer almasını ve aynı birincil kategorinin art arda yığılmasını engeller.
  static bool _passesDiversityCheck(List<Map<String, dynamic>> currentList, Map<String, dynamic> candidate) {
    if (currentList.isEmpty) return true;

    final candidateAuthor = candidate['authorId'] ?? candidate['authorName'] ?? '';
    final lastItem = currentList.last;
    final lastAuthor = lastItem['authorId'] ?? lastItem['authorName'] ?? '';

    // Aynı yazar arka arkaya gelmesin
    if (candidateAuthor.isNotEmpty && candidateAuthor == lastAuthor) {
      return false;
    }

    // Son 2 hikaye aynı kategoridense, üçüncüsü aynı kategori olmasın
    if (currentList.length >= 2) {
      final prev1Cat = _getFirstCategory(currentList[currentList.length - 1]);
      final prev2Cat = _getFirstCategory(currentList[currentList.length - 2]);
      final candidateCat = _getFirstCategory(candidate);

      if (candidateCat.isNotEmpty && prev1Cat == candidateCat && prev2Cat == candidateCat) {
        return false;
      }
    }

    return true;
  }

  static String _getFirstCategory(Map<String, dynamic> item) {
    final cats = item['categories'] as List?;
    if (cats != null && cats.isNotEmpty) {
      return cats.first.toString();
    }
    return '';
  }
}
