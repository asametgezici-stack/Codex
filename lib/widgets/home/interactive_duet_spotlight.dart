import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../screens/search_screen.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';

class _SpotlightAvailability {
  final bool hasInteractive;
  final bool hasDuet;
  final bool hasAudio;
  final bool hasCompleted;

  const _SpotlightAvailability({
    required this.hasInteractive,
    required this.hasDuet,
    required this.hasAudio,
    required this.hasCompleted,
  });
}

class _ExperienceOption {
  final String title;
  final String subtitle;
  final String badgeText;
  final IconData icon;
  final Color accentColor;
  final String searchQuery;
  final String filterTitle;

  const _ExperienceOption({
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.icon,
    required this.accentColor,
    required this.searchQuery,
    required this.filterTitle,
  });
}

/// Bento-style spotlight showcasing Interactive & Duet stories when published
/// stories exist for them, automatically falling back to populated collections
/// (Audio, Trending, Completed, Editor's Choice) when those formats are empty.
class InteractiveDuetSpotlight extends StatefulWidget {
  const InteractiveDuetSpotlight({super.key});

  @override
  State<InteractiveDuetSpotlight> createState() =>
      _InteractiveDuetSpotlightState();
}

class _InteractiveDuetSpotlightState extends State<InteractiveDuetSpotlight> {
  static _SpotlightAvailability? _cached;
  static DateTime? _cachedAt;
  static Future<_SpotlightAvailability>? _inFlight;

  late Future<_SpotlightAvailability> _availabilityFuture;

  @override
  void initState() {
    super.initState();
    _availabilityFuture = _resolveAvailability();
  }

  static Future<_SpotlightAvailability> _resolveAvailability() {
    final now = DateTime.now();
    if (_cached != null &&
        _cachedAt != null &&
        now.difference(_cachedAt!) < const Duration(minutes: 3)) {
      return Future.value(_cached!);
    }
    if (_inFlight != null) return _inFlight!;

    final future = () async {
      try {
        final storiesRef = FirebaseFirestore.instance.collection('stories');
        final results = await Future.wait([
          storiesRef
              .where('storyFormat', isEqualTo: 'interactive')
              .limit(10)
              .get(),
          storiesRef
              .where('isPublished', isEqualTo: true)
              .orderBy('stats.views', descending: true)
              .limit(60)
              .get(),
        ]);

        final interactiveDocs = results[0].docs;
        final publishedDocs = results[1].docs;

        final hasInteractive =
            interactiveDocs.any((d) => d.data()['isPublished'] == true);

        bool hasDuet = false;
        bool hasAudio = false;
        bool hasCompleted = false;

        for (final doc in publishedDocs) {
          final data = doc.data();
          final coAuthors = data['coAuthorIds'];
          if (!hasDuet && coAuthors is List && coAuthors.isNotEmpty) {
            hasDuet = true;
          }
          if (!hasAudio &&
              ((data['podcast'] is Map &&
                      data['podcast']['isEnabled'] == true) ||
                  data['storyFormat'] == 'audio')) {
            hasAudio = true;
          }
          if (!hasCompleted && data['isCompleted'] == true) {
            hasCompleted = true;
          }
          if (hasDuet && hasAudio && hasCompleted) break;
        }

        final resolved = _SpotlightAvailability(
          hasInteractive: hasInteractive,
          hasDuet: hasDuet,
          hasAudio: hasAudio,
          hasCompleted: hasCompleted,
        );
        _cached = resolved;
        _cachedAt = DateTime.now();
        return resolved;
      } catch (_) {
        const fallback = _SpotlightAvailability(
          hasInteractive: false,
          hasDuet: false,
          hasAudio: false,
          hasCompleted: true,
        );
        return fallback;
      } finally {
        _inFlight = null;
      }
    }();

    _inFlight = future;
    return future;
  }

  List<_ExperienceOption> _buildPair(
    BuildContext context,
    AppLocalizations l10n,
    FolioTokens t,
    _SpotlightAvailability data,
  ) {
    final bool isTr = l10n.localeName.toLowerCase().startsWith('tr');

    final interactiveOption = _ExperienceOption(
      title: l10n.interactiveStoriesTitle,
      subtitle: l10n.interactiveStoriesSubtitle,
      badgeText: l10n.interactiveStoriesBadge,
      icon: Icons.alt_route_rounded,
      accentColor: t.signalCoral,
      searchQuery: 'format:interactive',
      filterTitle: l10n.interactiveStoriesTitle,
    );

    final duetOption = _ExperienceOption(
      title: l10n.duetStoriesTitle,
      subtitle: l10n.duetStoriesSubtitle,
      badgeText: l10n.duetStoriesBadge,
      icon: Icons.groups_rounded,
      accentColor: t.petrolTeal,
      searchQuery: 'format:duet',
      filterTitle: l10n.duetStoriesTitle,
    );

    final audioOption = _ExperienceOption(
      title: l10n.audioStory,
      subtitle: isTr
          ? 'Kulaklığını tak, anlatımla dinle'
          : 'Listen to immersive audio tales',
      badgeText: isTr ? 'SESLİ ANLATIM' : 'AUDIO',
      icon: Icons.headphones_rounded,
      accentColor: t.signalCoral,
      searchQuery: 'format:audio',
      filterTitle: l10n.audioStory,
    );

    final editorsOption = _ExperienceOption(
      title: l10n.editorsChoiceAction,
      subtitle: l10n.editorsChoiceDesc,
      badgeText: l10n.editorsChoice,
      icon: Icons.auto_awesome_rounded,
      accentColor: t.signalCoral,
      searchQuery: 'collection:editors_choice',
      filterTitle: l10n.editorsChoiceAction,
    );

    final weeklyBestOption = _ExperienceOption(
      title: l10n.popularTrend,
      subtitle: isTr
          ? 'Bu hafta en çok okunan ve sevilenler'
          : 'Most read and loved this week',
      badgeText: isTr ? 'HAFTALIK TREND' : 'WEEKLY BEST',
      icon: Icons.local_fire_department_rounded,
      accentColor: t.petrolTeal,
      searchQuery: 'collection:weekly_best',
      filterTitle: l10n.popularTrend,
    );

    final completedTitle =
        l10n.completedStoriesSection.replaceAll('✅', '').trim();
    final completedOption = _ExperienceOption(
      title: completedTitle.isNotEmpty ? completedTitle : l10n.completedStories,
      subtitle: isTr
          ? 'Finali hazır serileri kesintisiz oku'
          : 'Read complete finished stories',
      badgeText: l10n.completed,
      icon: Icons.verified_rounded,
      accentColor: t.petrolTeal,
      searchQuery: 'collection:short_stories',
      filterTitle: l10n.completedStories,
    );

    final hiddenGemsOption = _ExperienceOption(
      title: l10n.waitingToBeDiscovered,
      subtitle: isTr
          ? 'Keşfedilmeyi bekleyen güçlü kalemler'
          : 'Rising gems waiting for readers',
      badgeText: isTr ? 'GİZLİ HAZİNE' : 'HIDDEN GEMS',
      icon: Icons.explore_rounded,
      accentColor: t.petrolTeal,
      searchQuery: 'collection:hidden_gems',
      filterTitle: l10n.waitingToBeDiscovered,
    );

    final usedQueries = <String>{};

    _ExperienceOption pickFirst(_SpotlightAvailability a) {
      if (a.hasInteractive) {
        usedQueries.add(interactiveOption.searchQuery);
        return interactiveOption;
      }
      if (a.hasAudio) {
        usedQueries.add(audioOption.searchQuery);
        return audioOption;
      }
      usedQueries.add(editorsOption.searchQuery);
      return editorsOption;
    }

    _ExperienceOption pickSecond(_SpotlightAvailability a) {
      if (a.hasDuet) {
        return duetOption;
      }
      if (a.hasAudio && !usedQueries.contains(audioOption.searchQuery)) {
        return _ExperienceOption(
          title: audioOption.title,
          subtitle: audioOption.subtitle,
          badgeText: audioOption.badgeText,
          icon: audioOption.icon,
          accentColor: t.petrolTeal,
          searchQuery: audioOption.searchQuery,
          filterTitle: audioOption.filterTitle,
        );
      }
      if (a.hasCompleted && !usedQueries.contains(completedOption.searchQuery)) {
        return completedOption;
      }
      if (!usedQueries.contains(weeklyBestOption.searchQuery)) {
        return weeklyBestOption;
      }
      return hiddenGemsOption;
    }

    return [pickFirst(data), pickSecond(data)];
  }

  void _openOption(BuildContext context, _ExperienceOption opt) {
    HapticFeedback.mediumImpact();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (c) => SearchScreen(
          initialQuery: opt.searchQuery,
          initialFilterTitle: opt.filterTitle,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FolioSectionHeader(
            title: l10n.differentExperiences,
            accentColor: t.petrolTeal,
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: FutureBuilder<_SpotlightAvailability>(
              future: _availabilityFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Row(
                    children: [
                      Expanded(child: _FolioPlaceholderTile(t: t)),
                      const SizedBox(width: 12),
                      Expanded(child: _FolioPlaceholderTile(t: t)),
                    ],
                  );
                }

                final pair = _buildPair(context, l10n, t, snapshot.data!);
                return Row(
                  children: [
                    Expanded(
                      child: _FolioFormatTile(
                        option: pair[0],
                        onTap: () => _openOption(context, pair[0]),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _FolioFormatTile(
                        option: pair[1],
                        onTap: () => _openOption(context, pair[1]),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FolioPlaceholderTile extends StatelessWidget {
  final FolioTokens t;

  const _FolioPlaceholderTile({required this.t});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 152,
      child: FolioBentoCard(
        padding: const EdgeInsets.all(14),
        backgroundColor: t.surfaceCard,
        borderColor: t.borderSubtle,
        enableHaptics: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 68,
                  height: 18,
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius),
                  ),
                ),
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius + 2),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 108,
                  height: 16,
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: 128,
                  height: 12,
                  decoration: BoxDecoration(
                    color: t.surfaceElevated,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FolioFormatTile extends StatelessWidget {
  final _ExperienceOption option;
  final VoidCallback onTap;

  const _FolioFormatTile({
    required this.option,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return SizedBox(
      height: 152,
      child: FolioBentoCard(
        onTap: onTap,
        borderColor: option.accentColor.withValues(alpha: 0.4),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: FolioMonoBadge(
                    label: option.badgeText.toUpperCase(),
                    backgroundColor: option.accentColor.withValues(alpha: 0.14),
                    textColor: option.accentColor,
                    borderColor: option.accentColor.withValues(alpha: 0.32),
                    fontSize: 8.5,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2.5,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: option.accentColor,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius + 2),
                  ),
                  child: Icon(option.icon, color: Colors.white, size: 16),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  option.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.display(
                    color: t.inkPrimary,
                    fontSize: 15.5,
                    letterSpacing: -0.35,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  option.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.body(
                    color: t.inkSecondary,
                    fontSize: 11.5,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
