/// Wattpad-grade Tag, Mood & Semantic Search Matching Engine (Flutter).
/// Mirrors `functions/discovery_taxonomy.js` so Explore matching works accurately
/// across ALL published books — both server-indexed and legacy unindexed books.
class DiscoveryMatcher {
  static const List<String> moodKeys = [
    'sad',
    'action',
    'romance',
    'horror',
    'calm',
    'mystery',
    'comedy',
  ];

  /// Turkish-aware + Latin-diacritic-safe lowercase folding.
  static String foldText(String raw) {
    return raw
        .replaceAll('İ', 'i')
        .replaceAll('I', 'ı')
        .toLowerCase()
        .replaceAll('\u0307', '')
        .replaceAll('ı', 'i')
        .replaceAll('ş', 's')
        .replaceAll('ğ', 'g')
        .replaceAll('ü', 'u')
        .replaceAll('ö', 'o')
        .replaceAll('ç', 'c')
        .replaceAll('â', 'a')
        .replaceAll('î', 'i')
        .replaceAll('û', 'u')
        .replaceAll('é', 'e')
        .replaceAll('è', 'e')
        .replaceAll('ê', 'e')
        .replaceAll('á', 'a')
        .replaceAll('à', 'a')
        .replaceAll('ä', 'a')
        .replaceAll('ñ', 'n')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u')
        .trim();
  }

  static String normalizeTagSlug(String raw) {
    return foldText(raw)
        .replaceFirst(RegExp(r'^#+'), '')
        .replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  static String formatTagLabel(String raw) {
    return raw
        .replaceFirst(RegExp(r'^#+'), '')
        .replaceAll('İ', 'i')
        .replaceAll('I', 'ı')
        .toLowerCase()
        .replaceAll('\u0307', '')
        .replaceAll(RegExp(r'\s+'), '')
        .trim();
  }

  static const Map<String, String> _moodAliases = {
    'huzun': 'sad',
    'huzunlu': 'sad',
    'sad': 'sad',
    'dram': 'sad',
    'aksiyon': 'action',
    'heyecanli': 'action',
    'heyecan': 'action',
    'action': 'action',
    'exciting': 'action',
    'ask': 'romance',
    'romantik': 'romance',
    'romance': 'romance',
    'romantic': 'romance',
    'korku': 'horror',
    'korkutucu': 'horror',
    'horror': 'horror',
    'scary': 'horror',
    'huzur': 'calm',
    'rahatlatici': 'calm',
    'sakin': 'calm',
    'calm': 'calm',
    'relaxing': 'calm',
    'gizem': 'mystery',
    'gizemli': 'mystery',
    'mystery': 'mystery',
    'mysterious': 'mystery',
    'komedi': 'comedy',
    'komik': 'comedy',
    'mizah': 'comedy',
    'comedy': 'comedy',
    'funny': 'comedy',
  };

  static String? resolveMoodKey(String raw) {
    final cleaned = raw.startsWith('mood:') ? raw.substring(5) : raw;
    final slug = normalizeTagSlug(cleaned);
    if (_moodProfiles.containsKey(slug)) return slug;
    return _moodAliases[slug];
  }

  static List<String> primaryCategoriesForMood(String moodKey) {
    switch (moodKey) {
      case 'sad':
        return const ['Dram', 'Şiir', 'Gerçek Hikaye', 'Klasik'];
      case 'action':
        return const ['Aksiyon & Macera', 'Gerilim', 'Bilim Kurgu', 'Fantastik'];
      case 'romance':
        return const ['Romantik', 'Genç Kurgu', 'Yeni Yetişkin'];
      case 'horror':
        return const ['Korku', 'Paranormal', 'Gerilim', 'Vampir', 'Kurt Adam'];
      case 'calm':
        return const ['Spiritüel', 'Kısa Hikaye', 'Şiir', 'Genel Kurgu'];
      case 'mystery':
        return const ['Gizem & Polisiye', 'Gerilim', 'Paranormal'];
      case 'comedy':
        return const ['Mizah', 'Genç Kurgu', 'Romantik'];
      default:
        return const [];
    }
  }

  static const Map<String, _MoodProfile> _moodProfiles = {
    'sad': _MoodProfile(
      primaryCategories: ['dram', 'siir', 'gercekhikaye', 'klasik'],
      secondaryCategories: ['tarihikurgu', 'genelkurgu', 'kisahikaye', 'romantik'],
      tagKeywords: [
        'huzun', 'huzunlu', 'dram', 'drama', 'aglatan', 'gozyasi', 'ayrilik',
        'kayip', 'aci', 'hasret', 'ozlem', 'yalnizlik', 'trajedi', 'veda',
        'melankoli', 'keder', 'depresyon', 'travma', 'kirikkalp', 'ihanet',
        'sad', 'angst', 'heartbreak', 'tragedy', 'emotional', 'grief', 'tears',
        'melancholy', 'tragic', 'lonely', 'hurt', 'loss', 'siir', 'poetry',
      ],
      textKeywords: [
        'gozyasi', 'ayrilik', 'huzun', 'yalniz', 'kaybetti', 'veda', 'ozlem',
        'hasret', 'kirik', 'aci', 'agla', 'olum', 'mezar', 'unutamad', 'yarali',
        'heartbreak', 'tears', 'grief', 'goodbye', 'lonely', 'tragedy', 'loss',
      ],
    ),
    'action': _MoodProfile(
      primaryCategories: ['aksiyonmacera', 'aksiyon', 'macera', 'gerilim'],
      secondaryCategories: ['bilimkurgu', 'fantastik', 'distopya', 'tarihikurgu'],
      tagKeywords: [
        'aksiyon', 'macera', 'heyecan', 'heyecanli', 'savas', 'mafya', 'ajan',
        'intikam', 'hayattakalma', 'kacis', 'suikast', 'suikastci', 'dovus',
        'kahraman', 'adrenalin', 'asker', 'ceteler', 'silah', 'operasyon',
        'isyan', 'arena', 'kilic', 'imparatorluk', 'ejderha', 'buyu',
        'action', 'adventure', 'thriller', 'mafia', 'revenge', 'war', 'survival',
        'assassin', 'fighter', 'hero', 'epic', 'battle', 'rebellion', 'spy',
      ],
      textKeywords: [
        'savas', 'intikam', 'kacis', 'mafya', 'silah', 'ajan', 'operasyon',
        'tehlike', 'hayatta kal', 'mucadele', 'kilic', 'saldiri', 'isyan',
        'gorev', 'kovalamaca', 'battle', 'revenge', 'escape', 'mission', 'fight',
      ],
    ),
    'romance': _MoodProfile(
      primaryCategories: ['romantik', 'ask'],
      secondaryCategories: ['genckurgu', 'yeniyetiskin', 'tarihikurgu', 'fantastik'],
      tagKeywords: [
        'ask', 'romantik', 'romantizm', 'sevgi', 'sevgili', 'dusmandanaska',
        'yasakask', 'evlilik', 'sahteevlilik', 'kalp', 'tutku', 'lise',
        'universite', 'platonik', 'ikincisans', 'patron', 'milyarder', 'ruhesi',
        'ilkask', 'cift', 'opusme', 'flort', 'romcom', 'romantikkomedi',
        'romance', 'love', 'enemiestolovers', 'enemies2lovers', 'slowburn',
        'crush', 'billionaire', 'soulmate', 'marriage', 'fakemarriage', 'passion',
        'forbiddenlove', 'secondchance', 'highschool', 'college', 'fluff',
      ],
      textKeywords: [
        'ask', 'asik', 'kalbi', 'kalbim', 'sevgili', 'sevda', 'tutku', 'evlilik',
        'opucuk', 'bakislari', 'platonik', 'romantik', 'love', 'kiss', 'heart',
        'romance', 'crush', 'soulmate', 'passion', 'marriage',
      ],
    ),
    'horror': _MoodProfile(
      primaryCategories: ['korku', 'paranormal'],
      secondaryCategories: ['gerilim', 'vampir', 'kurtadam', 'dogaustu'],
      tagKeywords: [
        'korku', 'korkutucu', 'dehset', 'karanlik', 'hayalet', 'cin', 'lanet',
        'kabus', 'psikolojik', 'katil', 'serikatil', 'kan', 'zombi', 'vampir',
        'kurtadam', 'urpertici', 'perili', 'seytan', 'ayin', 'ruh', 'gotik',
        'horror', 'scary', 'creepy', 'ghost', 'haunted', 'dark', 'nightmare',
        'slasher', 'paranormal', 'zombie', 'vampire', 'werewolf', 'curse',
        'demon', 'blood', 'gothic', 'killer', 'psycho', 'terror',
      ],
      textKeywords: [
        'korku', 'karanlik', 'hayalet', 'lanet', 'kabus', 'katil', 'kanli',
        'ciglik', 'urper', 'perili', 'seytan', 'zombi', 'vampir', 'oluler',
        'horror', 'haunted', 'ghost', 'nightmare', 'scream', 'blood', 'curse',
      ],
    ),
    'calm': _MoodProfile(
      primaryCategories: ['spirituel', 'kisahikaye'],
      secondaryCategories: ['siir', 'genelkurgu', 'mizah', 'kurgudisi'],
      tagKeywords: [
        'huzur', 'huzurlu', 'rahatlatici', 'sakin', 'kahve', 'yagmur', 'doga',
        'yolculuk', 'dostluk', 'arkadaslik', 'umut', 'iyilesme', 'gunluk',
        'sicak', 'kasaba', 'deniz', 'sonbahar', 'kitapci', 'felsefe', 'ilham',
        'calm', 'cozy', 'healing', 'sliceoflife', 'peaceful', 'warm', 'comfort',
        'wholesome', 'nature', 'spiritual', 'friendship', 'hope', 'coffee',
        'rain', 'autumn', 'gentle', 'relaxing', 'feelgood',
      ],
      textKeywords: [
        'huzur', 'sakin', 'kahve', 'yagmur', 'doga', 'kasaba', 'deniz', 'umut',
        'dostluk', 'iyiles', 'sicak', 'sonbahar', 'sessiz', 'kitapci',
        'peaceful', 'cozy', 'warm', 'coffee', 'rain', 'hope', 'healing',
      ],
    ),
    'mystery': _MoodProfile(
      primaryCategories: ['gizempolisiye', 'gizem', 'polisiye'],
      secondaryCategories: ['gerilim', 'paranormal', 'bilimkurgu', 'tarihikurgu'],
      tagKeywords: [
        'gizem', 'gizemli', 'polisiye', 'dedektif', 'cinayet', 'sir', 'sirlar',
        'ipucu', 'kayip', 'komplo', 'supheli', 'labirent', 'golge', 'esrar',
        'bilmece', 'sorusturma', 'suc', 'sifre', 'psikolojikgerilim',
        'mystery', 'detective', 'crime', 'murder', 'secret', 'secrets', 'clue',
        'conspiracy', 'whodunit', 'noir', 'suspense', 'investigation', 'missing',
        'enigma', 'riddle', 'twist', 'unsolved',
      ],
      textKeywords: [
        'gizem', 'cinayet', 'dedektif', 'ipucu', 'komplo', 'supheli', 'sorusturma',
        'kaybol', 'sifre', 'kim oldurdu', 'sakli', 'sirri', 'esrar',
        'mystery', 'murder', 'detective', 'clue', 'secret', 'missing', 'suspect',
      ],
    ),
    'comedy': _MoodProfile(
      primaryCategories: ['mizah', 'komedi'],
      secondaryCategories: ['genckurgu', 'romantik', 'kisahikaye'],
      tagKeywords: [
        'komedi', 'mizah', 'komik', 'eglenceli', 'kahkaha', 'romantikkomedi',
        'ironi', 'absurt', 'kaos', 'espri', 'saka', 'nese', 'keyifli', 'parodi',
        'comedy', 'humor', 'humour', 'funny', 'romcom', 'satire', 'hilarious',
        'lighthearted', 'parody', 'chaotic', 'witty', 'laugh',
      ],
      textKeywords: [
        'komik', 'kahkaha', 'mizah', 'eglenceli', 'espri', 'saka', 'guldur',
        'kaos', 'absurt', 'romantik komedi', 'sakar',
        'funny', 'hilarious', 'laugh', 'comedy', 'humor', 'joke', 'romcom',
      ],
    ),
  };

  /// Computes how strongly a story matches a canonical mood (`0..100`).
  /// Uses precomputed server `moodScores` if available, else evaluates live.
  static double moodScore(Map<String, dynamic> data, String moodKey) {
    final serverScores = data['moodScores'];
    if (serverScores is Map && serverScores[moodKey] is num) {
      return (serverScores[moodKey] as num).toDouble().clamp(0.0, 100.0);
    }

    final profile = _moodProfiles[moodKey];
    if (profile == null) return 0.0;

    double score = 0.0;
    final manualMoods = (data['manualMoods'] is List)
        ? (data['manualMoods'] as List)
            .map((e) => resolveMoodKey(e.toString()))
            .whereType<String>()
            .toSet()
        : <String>{};
    if (manualMoods.contains(moodKey)) score += 48.0;

    final rawCats = (data['categories'] is List)
        ? (data['categories'] as List).map((e) => normalizeTagSlug(e.toString())).toList()
        : (data['category'] != null ? [normalizeTagSlug(data['category'].toString())] : <String>[]);
    bool primaryHit = false;
    bool secondaryHit = false;
    for (final c in rawCats) {
      if (profile.primaryCategories.contains(c)) {
        primaryHit = true;
      } else if (profile.secondaryCategories.contains(c)) {
        secondaryHit = true;
      }
    }
    if (primaryHit) {
      score += 42.0;
    } else if (secondaryHit) {
      score += 18.0;
    }

    final tagSlugs = <String>{};
    if (data['normalizedTags'] is List) {
      for (final t in (data['normalizedTags'] as List)) {
        final s = normalizeTagSlug(t.toString());
        if (s.isNotEmpty) tagSlugs.add(s);
      }
    }
    if (data['tags'] is List) {
      for (final t in (data['tags'] as List)) {
        final s = normalizeTagSlug(t.toString());
        if (s.isNotEmpty) tagSlugs.add(s);
      }
    }

    double tagPts = 0.0;
    for (final ts in tagSlugs) {
      if (profile.tagKeywords.contains(ts)) {
        tagPts += 34.0;
      } else if (profile.tagKeywords
          .any((kw) => kw.length >= 4 && (ts.contains(kw) || kw.contains(ts)))) {
        tagPts += 18.0;
      }
    }
    score += tagPts.clamp(0.0, 52.0);

    final foldedTitle = foldText((data['title'] ?? '').toString());
    final foldedSummary =
        foldText((data['summary'] ?? data['description'] ?? '').toString());
    double textPts = 0.0;
    for (final kw in profile.textKeywords) {
      if (foldedTitle.contains(kw)) {
        textPts += 14.0;
      } else if (foldedSummary.contains(kw)) {
        textPts += 9.0;
      }
      if (textPts >= 34.0) break;
    }
    score += textPts.clamp(0.0, 34.0);

    return score.clamp(0.0, 100.0);
  }

  /// Computes how strongly a story matches a specific tag (`0..100`).
  static double tagMatchScore(Map<String, dynamic> data, String rawTag) {
    final slug = normalizeTagSlug(rawTag);
    if (slug.isEmpty) return 0.0;

    final tagSlugs = <String>{};
    if (data['normalizedTags'] is List) {
      for (final t in (data['normalizedTags'] as List)) {
        final s = normalizeTagSlug(t.toString());
        if (s.isNotEmpty) tagSlugs.add(s);
      }
    }
    if (data['tags'] is List) {
      for (final t in (data['tags'] as List)) {
        final s = normalizeTagSlug(t.toString());
        if (s.isNotEmpty) tagSlugs.add(s);
      }
    }

    final catSlugs = <String>{};
    if (data['categories'] is List) {
      for (final c in (data['categories'] as List)) {
        final s = normalizeTagSlug(c.toString());
        if (s.isNotEmpty) catSlugs.add(s);
      }
    }

    double score = 0.0;
    if (tagSlugs.contains(slug)) {
      score += 65.0;
    } else if (slug.length >= 3 &&
        tagSlugs.any((t) => t.contains(slug) || slug.contains(t))) {
      score += 36.0;
    }

    if (catSlugs.contains(slug)) {
      score += 45.0;
    } else if (slug.length >= 3 && catSlugs.any((c) => c.contains(slug))) {
      score += 24.0;
    }

    // Bonus if story holds a Wattpad tagRank for this tag
    if (data['tagRanks'] is List) {
      for (final r in (data['tagRanks'] as List)) {
        if (r is Map && normalizeTagSlug((r['tag'] ?? '').toString()) == slug) {
          final rank = (r['rank'] as num?)?.toInt() ?? 99;
          score += (20.0 / (1.0 + rank * 0.25));
          break;
        }
      }
    }

    final foldedTitle = foldText((data['title'] ?? '').toString());
    final foldedSummary =
        foldText((data['summary'] ?? data['description'] ?? '').toString());
    if (foldedTitle.contains(slug)) score += 22.0;
    if (foldedSummary.contains('#$slug') ||
        (slug.length >= 4 && foldedSummary.contains(slug))) {
      score += 12.0;
    }

    return score.clamp(0.0, 100.0);
  }

  /// Computes Wattpad-style multi-field relevance score for a free-text query (`0..120`).
  static double queryMatchScore(Map<String, dynamic> data, String rawQuery) {
    final cleanFolded = foldText(rawQuery.replaceFirst(RegExp(r'^#+'), ''));
    if (cleanFolded.isEmpty) return 0.0;
    final slug = normalizeTagSlug(cleanFolded);
    final words = cleanFolded
        .split(RegExp(r'\s+'))
        .where((w) => w.length >= 2)
        .toList();

    final foldedTitle = foldText((data['title'] ?? '').toString());
    final foldedAuthor = foldText((data['authorName'] ?? '').toString());
    final foldedSummary =
        foldText((data['summary'] ?? data['description'] ?? '').toString());

    double score = 0.0;
    if (foldedTitle == cleanFolded) {
      score += 95.0;
    } else if (foldedTitle.startsWith(cleanFolded)) {
      score += 75.0;
    } else if (foldedTitle.contains(cleanFolded)) {
      score += 55.0;
    }

    if (foldedAuthor == cleanFolded) {
      score += 65.0;
    } else if (foldedAuthor.contains(cleanFolded)) {
      score += 40.0;
    }

    final tagPts = tagMatchScore(data, slug);
    score += tagPts * 0.65;

    if (foldedSummary.contains(cleanFolded)) {
      score += 20.0;
    }

    // Multi-word partial match (e.g. "karanlık aşk" matching title + tags + summary)
    if (words.length > 1) {
      final combined = '$foldedTitle $foldedAuthor $foldedSummary';
      int matchedWords = 0;
      for (final w in words) {
        if (combined.contains(w) || tagMatchScore(data, w) >= 24.0) {
          matchedWords++;
        }
      }
      if (matchedWords == words.length) {
        score += 36.0;
      } else if (matchedWords > 0) {
        score += (matchedWords / words.length) * 18.0;
      }
    }

    // If query is also a mood alias (e.g. user typed "hüzünlü" or "komik"), boost matching mood
    final moodKey = resolveMoodKey(cleanFolded);
    if (moodKey != null) {
      score += moodScore(data, moodKey) * 0.45;
    }

    return score.clamp(0.0, 120.0);
  }

  /// Prevents a single author from monopolizing the top slots of a tag/mood result list.
  static List<T> diversifyByAuthor<T>(
    List<T> items,
    String Function(T item) getAuthorId, {
    int maxPerAuthor = 2,
    int? limit,
  }) {
    final primary = <T>[];
    final overflow = <T>[];
    final counts = <String, int>{};

    for (final item in items) {
      final aid = getAuthorId(item);
      final key = aid.isEmpty ? '__anon_${primary.length}' : aid;
      final cnt = counts[key] ?? 0;
      if (cnt < maxPerAuthor) {
        primary.add(item);
        counts[key] = cnt + 1;
      } else {
        overflow.add(item);
      }
      if (limit != null && primary.length >= limit) break;
    }

    if (limit == null) {
      return [...primary, ...overflow];
    }
    if (primary.length < limit) {
      primary.addAll(overflow.take(limit - primary.length));
    }
    return primary;
  }
}

class _MoodProfile {
  final List<String> primaryCategories;
  final List<String> secondaryCategories;
  final List<String> tagKeywords;
  final List<String> textKeywords;

  const _MoodProfile({
    required this.primaryCategories,
    required this.secondaryCategories,
    required this.tagKeywords,
    required this.textKeywords,
  });
}
