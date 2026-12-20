import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import 'story_editor_screen.dart';
import 'podcast_studio_screen.dart';
import 'story_detail_screen.dart';
import 'story_quiz_editor_screen.dart';
import 'package:share_plus/share_plus.dart';
import '../services/firestore_helper.dart';
import '../services/hive_cache_service.dart';
import '../services/notification_service.dart';
import 'package:codex_app/services/story_service.dart';
import 'package:codex_app/services/content_moderation_service.dart';
import '../services/image_compression_service.dart';
import '../utils/category_helper.dart';

import '../widgets/dashboard/story_analytics_v2_card.dart';
import '../widgets/dashboard/edit_story_modal.dart';
import '../widgets/story_world/characters_tab.dart';
import '../widgets/story_world/glossary_tab.dart';
import '../widgets/story_world/timeline_tab.dart';
import '../widgets/story_world/factions_tab.dart';
import '../widgets/story_world/world_map_tab.dart';
import '../widgets/story_world/character_relation_map.dart';
import 'package:codex_app/widgets/dashboard/collaborators_section.dart';

class StoryDashboardScreen extends StatefulWidget {
  final Map<String, dynamic> storyData;
  final String? storyId;
  final bool isPublished;

  const StoryDashboardScreen({
    super.key,
    required this.storyData,
    this.storyId,
    required this.isPublished,
  });

  @override
  State<StoryDashboardScreen> createState() => _StoryDashboardScreenState();
}

class _StoryDashboardScreenState extends State<StoryDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ImagePicker _picker = ImagePicker();
  bool _isUploadingCover = false;
  bool _isCompleted = false;
  DateTime? _scheduledPublishAt;
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  // View mode state for chapters

  // Cache-first: instant UI data
  Map<String, dynamic>? _cachedStoryDetails;
  List<Map<String, dynamic>> _cachedChapters = [];
  bool _hasCachedChapters = false;
  List<Map<String, dynamic>> _drafts = [];
  bool _isDraftsExpanded = true;
  int _currentTipIndex = 0;
  List<String> _localizedAuthorTips(AppLocalizations l10n) => [
        l10n.dashboardAuthorTip1,
        l10n.dashboardAuthorTip2,
        l10n.dashboardAuthorTip3,
        l10n.dashboardAuthorTip4,
        l10n.dashboardAuthorTip5,
      ];

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.storyData['isCompleted'] ?? false;
    final rawSched = widget.storyData['scheduledPublishAt'];
    if (rawSched is Timestamp) {
      _scheduledPublishAt = rawSched.toDate();
    } else if (rawSched is int && rawSched > 0) {
      _scheduledPublishAt = DateTime.fromMillisecondsSinceEpoch(rawSched);
    }
    _tabController = TabController(length: 6, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // FAB görünürlüğünü güncellemek için
    });
    _loadCachedDashboard();
    _loadDrafts();
  }

  Future<void> _loadDrafts() async {
    if (widget.storyId == null) return;
    final drafts = await HiveCacheService.getAllDraftsForStory(widget.storyId!);
    if (mounted) {
      setState(() {
        _drafts = drafts;
      });
    }
  }

  void _loadCachedDashboard() {
    if (widget.storyId == null) return;

    // Load Overview Cache
    final cachedDetails = HiveCacheService.get(
        '${HiveCacheService.keyStoryDetail}${widget.storyId}');
    if (cachedDetails != null && mounted) {
      setState(() => _cachedStoryDetails = cachedDetails);
    }

    // Load Chapters Cache
    final cachedChapters = HiveCacheService.getList(
      '${HiveCacheService.keyStoryDetail}${widget.storyId}_chapters',
      maxAgeMinutes: 60,
    );
    if (cachedChapters != null && mounted) {
      // Fix Timestamp objects
      final processedChapters = cachedChapters.map((data) {
        if (data['publishedDate'] is int) {
          data['publishedDate'] =
              Timestamp.fromMillisecondsSinceEpoch(data['publishedDate']);
        }
        return data;
      }).toList();

      setState(() {
        _cachedChapters = processedChapters;
        _hasCachedChapters = true;
      });
    }
  }

  void _cacheChapters(List<DocumentSnapshot> docs) {
    if (widget.storyId == null || docs.isEmpty) return;

    final List<Map<String, dynamic>> serializableList = [];
    for (var doc in docs) {
      final data = doc.data() as Map<String, dynamic>;
      final serializableData = Map<String, dynamic>.from(data);
      serializableData['id'] = doc.id; // Critical for edit actions

      if (serializableData['publishedDate'] is Timestamp) {
        serializableData['publishedDate'] =
            (serializableData['publishedDate'] as Timestamp)
                .millisecondsSinceEpoch;
      }
      serializableList.add(serializableData);
    }

    HiveCacheService.putList(
      '${HiveCacheService.keyStoryDetail}${widget.storyId}_chapters',
      serializableList,
    );
  }

  void _cacheOverview(Map<String, dynamic> data) {
    if (widget.storyId == null) return;
    // Basic serialization filter
    final serializable = <String, dynamic>{};
    data.forEach((key, value) {
      if (value is String ||
          value is num ||
          value is bool ||
          value == null ||
          value is List ||
          value is Map) {
        serializable[key] = value;
      }
    });
    HiveCacheService.put(
        '${HiveCacheService.keyStoryDetail}${widget.storyId}', serializable);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // --- Kapak Resmi ve Durum Güncelleme ---
  Future<void> _updateCoverImage() async {
    if (widget.storyId == null) return;
    try {
      // Windows crash safeguard: pickImage might throw if not supported or configured
      final XFile? file = await _picker.pickImage(
          source: ImageSource.gallery, maxWidth: 800, imageQuality: 85);

      if (file == null) return;

      setState(() => _isUploadingCover = true);

      // Use standard naming
      final uid = currentUserId.isNotEmpty ? currentUserId : 'user';
      String path =
          "story_covers/${uid}_${widget.storyId}_${DateTime.now().millisecondsSinceEpoch}.jpg";
      if (!kIsWeb) {
        final fileObj = File(file.path);
        if (!fileObj.existsSync()) {
          throw Exception("File not found at path: ${file.path}");
        }
      }
      String url = await ImageCompressionService.uploadImage(
        file: file,
        storagePath: path,
        preset: ImageUploadPreset.cover,
      );

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({'coverUrl': url});
      setState(() {
        widget.storyData['img'] = url;
        widget.storyData['coverUrl'] = url; // Ensure consistency
        widget.storyData['isLocalImage'] = false;
        _isUploadingCover = false;
      });
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.updated), backgroundColor: Colors.green));
      }
    } catch (e) {
      debugPrint("Cover upload error: $e");
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() => _isUploadingCover = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red));
      }
    }
  }

  Future<void> _toggleStoryCompletion() async {
    if (widget.storyId == null) return;
    final l10n = AppLocalizations.of(context)!;
    final newStatus = !_isCompleted;

    final confirm = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
                  title: Text(newStatus
                      ? l10n.completeStoryQuestion
                      : l10n.continueStoryQuestion),
                  content: Text(newStatus
                      ? l10n.storyCompletedMsg
                      : l10n.storyContinuingMsg),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(folioUpper(context, l10n.cancel))),
                    ElevatedButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        style: ElevatedButton.styleFrom(
                            backgroundColor:
                                newStatus ? Colors.green : Colors.orange,
                            foregroundColor: Colors.white),
                        child: Text(folioUpper(context, l10n.ok))),
                  ],
                )) ??
        false;

    if (!confirm) return;
    try {
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({'isCompleted': newStatus});
      setState(() {
        _isCompleted = newStatus;
        widget.storyData['isCompleted'] = newStatus;
      });
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(
                newStatus ? l10n.storyCompletedSuccess : l10n.storyReactivated),
            backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red));
    }
  }

  void _showFullEditModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => EditStoryModal(
        storyData: widget.storyData,
        storyId: widget.storyId,
        onUpdate: (updates) async {
          Navigator.pop(ctx);
          await _updateStoryDetailsInFirestore(updates);
        },
      ),
    );
  }

  Future<void> _updateStoryDetailsInFirestore(
      Map<String, dynamic> updates) async {
    if (widget.storyId == null) return;
    final l10n = AppLocalizations.of(context)!;
    if (updates.containsKey('title')) {
      updates["title_lowercase"] = updates["title"].toString().toLowerCase();
      updates["keywords"] = FirestoreHelper.generateKeywords(updates["title"]);
    }

    try {
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update(updates);

      setState(() {
        updates.forEach((k, v) {
          widget.storyData[k] = v;
        });
        if (updates.containsKey('isCompleted')) {
          _isCompleted = updates['isCompleted'] == true;
        }
      });
      _cacheOverview(widget.storyData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.updated), backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red));
      }
    }
  }

  Future<void> _publishStory() async {
    if (widget.storyId == null) return;
    final l10n = AppLocalizations.of(context)!;
    try {
      if (!await _passesPrePublicationScreening()) return;
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'isPublished': true,
        'isScheduled': false,
        'scheduledPublishAt': FieldValue.delete(),
        'publishedDate': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .update({"stats.works": FieldValue.increment(1)});

      // BİLDİRİM: Takipçilere yeni hikaye haberi ver
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        try {
          await NotificationService.notifyFollowersOfNewStory(
            authorId: currentUserId,
            authorName: user.displayName ?? l10n.anAuthor,
            storyId: widget.storyId!,
            storyTitle: widget.storyData['title'] ?? l10n.unnamed,
            authorImg: user.photoURL,
          );
        } catch (e) {
          debugPrint("Publish notification warning: $e");
        }
      }

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.storyPublishedSuccess),
            backgroundColor: Colors.green));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red));
    }
  }

  Future<void> _schedulePublishStory() async {
    if (widget.storyId == null) return;
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final initial =
        (_scheduledPublishAt != null && _scheduledPublishAt!.isAfter(now))
            ? _scheduledPublishAt!
            : now.add(const Duration(hours: 2));

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (pickedTime == null || !mounted) return;

    final targetDt = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    if (!targetDt.isAfter(DateTime.now().add(const Duration(minutes: 1)))) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.studioScheduleMustBeFuture),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!await _passesPrePublicationScreening()) return;

    try {
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'isPublished': false,
        'isScheduled': true,
        'scheduledPublishAt': Timestamp.fromDate(targetDt),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      if (!mounted) return;
      setState(() {
        _scheduledPublishAt = targetDt;
        widget.storyData['isScheduled'] = true;
        widget.storyData['scheduledPublishAt'] = Timestamp.fromDate(targetDt);
      });
      final formatted = DateFormat('dd MMM yyyy, HH:mm').format(targetDt);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.studioScheduleSavedMsg(formatted)),
          backgroundColor: const Color(0xFFD97706),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<bool> _passesPrePublicationScreening() async {
    if (widget.storyId == null) return false;
    final l10n = AppLocalizations.of(context)!;
    try {
      final storyRef =
          FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
      final storySnapshot = await storyRef.get();
      final story = <String, dynamic>{
        ...widget.storyData,
        ...?storySnapshot.data(),
      };
      if (ContentModerationService.isMatureStory(story)) return true;

      final texts = <String>[
        story['title']?.toString() ?? '',
        story['summary']?.toString() ?? '',
      ];
      final chapters = await storyRef.collection('chapters').get();
      for (final chapter in chapters.docs) {
        final data = chapter.data();
        final status = data['status']?.toString().toLowerCase() ?? '';
        final isPublishedChapter = status == 'published' ||
            status == 'completed' ||
            status == l10n.published.toLowerCase() ||
            status == l10n.completed.toLowerCase();
        if (!isPublishedChapter) continue;

        var content = data['content']?.toString() ?? '';
        if (content.isEmpty && data['isPremiumOnly'] == true) {
          final privateContent = await chapter.reference
              .collection('private')
              .doc('content')
              .get();
          content = privateContent.data()?['content']?.toString() ?? '';
        }
        texts.add(data['title']?.toString() ?? '');
        texts.add(ContentModerationService.richTextToPlainText(content));
      }

      if (!ContentModerationService.containsAdultLanguage(texts)) return true;
      if (!mounted) return false;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.adultContentWarning),
          content: Text(l10n.storyContentNeedsReview),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.ok),
            ),
          ],
        ),
      );
      return false;
    } catch (error) {
      debugPrint('Story pre-publication screening failed: $error');
      if (!mounted) return false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.error(error.toString()))),
      );
      return false;
    }
  }

  Future<void> _cancelScheduledPublish() async {
    if (widget.storyId == null) return;
    final l10n = AppLocalizations.of(context)!;
    try {
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'isScheduled': false,
        'scheduledPublishAt': FieldValue.delete(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      if (!mounted) return;
      setState(() {
        _scheduledPublishAt = null;
        widget.storyData['isScheduled'] = false;
        widget.storyData.remove('scheduledPublishAt');
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.studioScheduleCancelledMsg)),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _deleteEntireStory() async {
    if (widget.storyId == null) return;
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
                  title: Text(l10n.deleteStoryQuestion,
                      style: const TextStyle(color: Colors.red)),
                  content: Text(l10n.deleteStoryWarning),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(folioUpper(context, l10n.cancel))),
                    ElevatedButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white),
                        child: Text(l10n.yesDelete)),
                  ],
                )) ??
        false;
    if (!confirm) return;

    try {
      // Use centralized service logic
      await StoryService.instance.deleteStory(widget.storyId!);

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    }
  }

  void _goToEditor([Map<String, dynamic>? chapter, String? chapterId]) async {
    // If editing an existing chapter
    if (chapter != null && chapterId != null) {
      // Check if it's an audio chapter (has storagePath or audioUrl)
      bool isAudio =
          chapter.containsKey('storagePath') || chapter.containsKey('audioUrl');

      if (isAudio) {
        _goToAudioEditor(chapter, chapterId);
      } else {
        _goToTextEditor(chapter, chapterId);
      }
    } else {
      // Creating a new chapter - Ask user for type
      final l10n = AppLocalizations.of(context)!;

      bool isPodcast = false;
      if (widget.storyData['podcast'] is Map) {
        isPodcast = widget.storyData['podcast']['isEnabled'] == true;
      }

      bool showText = true;
      bool showAudio = isPodcast || (widget.storyData['type'] == 'podcast');

      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (ctx) => Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(l10n.newChapter,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              if (showText)
                ListTile(
                  leading:
                      const Icon(Icons.edit_note, color: Colors.blue, size: 32),
                  title: Text(l10n.newChapter),
                  subtitle: Text(l10n.writeToCreateStory),
                  onTap: () {
                    Navigator.pop(ctx);
                    _goToTextEditor(null, null);
                  },
                ),
              if (showAudio)
                ListTile(
                  leading:
                      const Icon(Icons.mic, color: Colors.redAccent, size: 32),
                  title: Text(l10n.newAudioChapter),
                  subtitle: Text(l10n.recordToCreateStory),
                  onTap: () {
                    Navigator.pop(ctx);
                    _goToAudioEditor(null, null);
                  },
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      );
    }
  }

  void _goToTextEditor(Map<String, dynamic>? chapter, String? chapterId) async {
    final chapterMap = Map<String, dynamic>.from(
        chapter ?? const {"title": "", "content": ""});

    // P0 DATA-LOSS GUARD: Paid/original chapters store body in `private/content`.
    // Always hydrate protected body BEFORE opening StoryEditorScreen so editing
    // never opens blank and overwrites the chapter!
    final bool isPaidStory = widget.storyData['isOriginal'] == true &&
        widget.storyData['isPaid'] != false;
    final bool needsPrivateLoad = chapterId != null &&
        widget.storyId != null &&
        (chapterMap['content'] == null ||
            chapterMap['content'].toString().trim().isEmpty) &&
        (chapterMap['hasPrivateContent'] == true ||
            chapterMap['isPaidLocked'] == true ||
            isPaidStory);

    if (needsPrivateLoad) {
      try {
        final privSnap = await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId)
            .collection('chapters')
            .doc(chapterId)
            .collection('private')
            .doc('content')
            .get();
        if (privSnap.exists && privSnap.data()?['content'] != null) {
          chapterMap['content'] = privSnap.data()!['content'];
          if (privSnap.data()?['paragraphAuthors'] != null) {
            chapterMap['paragraphAuthors'] = privSnap.data()!['paragraphAuthors'];
          }
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$e'), backgroundColor: Colors.red),
          );
        }
        return;
      }
    }

    if (!mounted) return;
    final result = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (c) => StoryEditorScreen(
                storyData: widget.storyData,
                chapterData: chapterMap,
                isEditing: chapterId != null,
                storyId: widget.storyId,
                chapterId: chapterId)));

    // Refresh drafts regardless of what happens
    _loadDrafts();

    if (result != null) {
      _handleEditorResult(result, chapterId);
    }
  }

  void _goToAudioEditor(
      Map<String, dynamic>? chapter, String? chapterId) async {
    final l10n = AppLocalizations.of(context)!;
    final storyId = widget.storyId ?? '';
    final chapterTitle = chapter?['title'] ?? l10n.newAudioChapterTitle;
    final chapterContent = chapter?['content'] ?? '';

    final result = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (c) => PodcastStudioScreen(
                  storyId: storyId,
                  chapterId: chapterId ??
                      'new_${DateTime.now().millisecondsSinceEpoch}',
                  chapterTitle: chapterTitle,
                  chapterContent: chapterContent,
                )));

    // Refresh drafts when returning from audio editor as well
    _loadDrafts();

    if (result != null) {
      _handleEditorResult(result, chapterId);
    }
  }

  Future<void> _handleEditorResult(dynamic result, String? chapterId) async {
    if (result != null && result is Map) {
      if (result['action'] == 'delete' && chapterId != null) {
        final doc = await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId!)
            .collection('chapters')
            .doc(chapterId)
            .get();
        final int wc = (doc.data()?['wordCount'] as num?)?.toInt() ?? 0;
        await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId!)
            .collection('chapters')
            .doc(chapterId)
            .delete();
        await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId!)
            .update({
          'stats.chapters': FieldValue.increment(-1),
          'stats.totalWords': FieldValue.increment(-wc)
        });
        await FirebaseFirestore.instance
            .collection('users')
            .doc(currentUserId)
            .update({
          'stats.chapters': FieldValue.increment(-1),
        });
      } else if (result['action'] == 'save') {
        await _saveChapter(result as Map<String, dynamic>, chapterId);
      }
    }
  }

  Future<void> _saveChapter(Map<String, dynamic> data, String? id) async {
    if (widget.storyId == null) return;
    final l10n = AppLocalizations.of(context)!;
    try {
      await StoryService.instance.saveChapterFromEditor(
        storyId: widget.storyId!,
        storyData: widget.storyData,
        editorResult: data,
        isPublished: widget.isPublished,
        chapterId: id,
        fallbackStoryTitle: l10n.untitledStory,
        fallbackChapterTitle: l10n.newChapterNotif(
            (widget.storyData['title'] ?? l10n.untitledStory).toString()),
        fallbackAuthorName: l10n.anAuthor,
      );
    } catch (error) {
      if (!mounted) return;
      final message = error.toString().contains('CONTENT_SCREENING_REQUIRED')
          ? l10n.storyContentNeedsReview
          : l10n.error(error.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  Future<void> _deleteChapter(String id, int wc) async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
            content: Text(l10n.deleteChapterConfirm),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(folioUpper(context, l10n.cancel))),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red, foregroundColor: Colors.white),
                child: Text(l10n.yesDelete),
              ),
            ],
          ),
        ) ??
        false;

    if (!confirm) return;

    try {
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId!)
          .collection('chapters')
          .doc(id)
          .delete();

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId!)
          .update({
        'stats.chapters': FieldValue.increment(-1),
        'stats.totalWords': FieldValue.increment(-wc),
      });

      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .update({
        'stats.chapters': FieldValue.increment(-1),
      });

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(l10n.chapterDeleted), backgroundColor: Colors.red));
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.error(e.toString()))));
      }
    }
  }

  // --- NEW BUILD METHOD ---
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth >= 900) {
      return _buildWebDesktopStudio(context, isDark, l10n);
    }

    final t = context.folio;
    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          _buildCinematicHeader(context, isDark, l10n),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildOverviewTab(context, isDark, l10n),
            _buildChaptersTab(context, isDark, l10n),
            _buildWorldTab(context, isDark, l10n),
            _buildCollaboratorsTab(context, isDark, l10n),
            _buildAnalyticsTab(context, isDark, l10n),
            _buildSettingsTab(context, isDark, l10n),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(l10n),
    );
  }

  Widget _buildWebDesktopStudio(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final String title = widget.storyData['title'] ?? l10n.untitled;
    final String? coverUrl =
        widget.storyData['img'] ?? widget.storyData['coverUrl'];

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(72),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: t.surfaceCard,
            border: Border(
              bottom: BorderSide(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
          ),
          child: Row(
            children: [
              FolioIconButton(
                icon: Icons.arrow_back_rounded,
                size: 40,
                onPressed: () => Navigator.of(context).pop(),
              ),
              const SizedBox(width: 14),
              if (coverUrl != null && coverUrl.isNotEmpty)
                ClipRRect(
                  borderRadius:
                      BorderRadius.circular(FolioMetrics.innerRadius + 2),
                  child: Image.network(coverUrl,
                      width: 44, height: 44, fit: BoxFit.cover),
                ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: FolioTypography.display(
                        fontSize: 18,
                        color: t.inkPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      folioUpper(context, l10n.yazarStudyosu1),
                      style: FolioTypography.mono(
                        fontSize: 10.5,
                        color: t.signalCoral,
                      ),
                    ),
                  ],
                ),
              ),
              FolioTactileButton(
                label: l10n.newChapter,
                leadingIcon: Icons.add_rounded,
                variant: FolioButtonVariant.primaryCoral,
                height: 44,
                onPressed: () => _goToEditor(),
              ),
            ],
          ),
        ),
      ),
      body: Row(
        children: [
          Container(
            width: 260,
            decoration: BoxDecoration(
              color: t.surfaceCard,
              border: Border(
                right: BorderSide(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildStudioNavItem(0, Icons.dashboard_outlined,
                    Icons.dashboard, l10n.overview, isDark),
                _buildStudioNavItem(1, Icons.auto_stories_outlined,
                    Icons.auto_stories, l10n.bolumlerUpper, isDark),
                _buildStudioNavItem(2, Icons.public_outlined, Icons.public,
                    l10n.storyWorld, isDark),
                _buildStudioNavItem(3, Icons.people_outline, Icons.people,
                    l10n.collaboratorsTab, isDark),
                _buildStudioNavItem(4, Icons.analytics_outlined,
                    Icons.analytics, l10n.analysisTab, isDark),
                _buildStudioNavItem(5, Icons.settings_outlined, Icons.settings,
                    l10n.settings, isDark),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: AnimatedBuilder(
                    animation: _tabController,
                    builder: (context, _) {
                      switch (_tabController.index) {
                        case 0:
                          return _buildOverviewTab(context, isDark, l10n);
                        case 1:
                          return _buildChaptersTab(context, isDark, l10n);
                        case 2:
                          return _buildWorldTab(context, isDark, l10n);
                        case 3:
                          return _buildCollaboratorsTab(context, isDark, l10n);
                        case 4:
                          return _buildAnalyticsTab(context, isDark, l10n);
                        case 5:
                          return _buildSettingsTab(context, isDark, l10n);
                        default:
                          return _buildOverviewTab(context, isDark, l10n);
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudioNavItem(int index, IconData icon, IconData activeIcon,
      String label, bool isDark) {
    final t = context.folio;
    final isSelected = _tabController.index == index;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: FolioBentoCard(
        onTap: () => setState(() => _tabController.animateTo(index)),
        backgroundColor: isSelected ? t.contrastBlock : Colors.transparent,
        borderColor: isSelected ? t.contrastBlock : Colors.transparent,
        borderRadius: FolioMetrics.midRadius,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected ? t.signalCoral : t.inkMuted,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: FolioTypography.body(
                  fontSize: 13.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? t.contrastInk : t.inkSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollaboratorsTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 100),
      child: CollaboratorsSection(
        storyId: widget.storyId ?? '',
        coAuthorIds: List<String>.from(widget.storyData['coAuthorIds'] ?? []),
        authorId: widget.storyData['authorId'] ?? '',
        currentUserId: currentUserId,
      ),
    );
  }

  Widget? _buildFAB(AppLocalizations l10n) {
    if (_tabController.index == 2 || _tabController.index == 3) {
      return null;
    }
    final t = context.folio;
    return FloatingActionButton.extended(
      onPressed: () => _goToEditor(),
      label: Text(
        l10n.newChapter,
        style: FolioTypography.display(
          fontSize: 14,
          color: Colors.white,
        ),
      ),
      icon: const Icon(Icons.add_rounded, size: 20),
      backgroundColor: t.signalCoral,
      foregroundColor: Colors.white,
      elevation: 0,
      highlightElevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
      ),
    );
  }

  Widget _buildCinematicHeader(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    String? imageUrl = widget.storyData["img"] ?? widget.storyData["coverUrl"];
    final bool isLocal = widget.storyData["isLocalImage"] == true;
    final bool hasRemote = !isLocal &&
        imageUrl != null &&
        imageUrl.startsWith('http') &&
        !imageUrl.contains('picsum.photos');
    final ImageProvider? img = (isLocal && imageUrl != null)
        ? FileImage(File(imageUrl)) as ImageProvider
        : (hasRemote ? NetworkImage(imageUrl) as ImageProvider : null);

    return SliverAppBar(
      expandedHeight: 356,
      pinned: true,
      stretch: true,
      backgroundColor: t.bgCanvas,
      surfaceTintColor: Colors.transparent,
      leadingWidth: 60,
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Center(
          child: FolioIconButton(
            icon: Icons.arrow_back_rounded,
            size: 40,
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [
          StretchMode.zoomBackground,
          StretchMode.blurBackground
        ],
        background: Stack(
          fit: StackFit.expand,
          children: [
            if (img != null)
              Opacity(
                opacity: 0.28,
                child: Image(image: img, fit: BoxFit.cover),
              )
            else
              Container(color: t.surfaceElevated),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    t.bgCanvas.withValues(alpha: 0.3),
                    t.bgCanvas.withValues(alpha: 0.92),
                    t.bgCanvas,
                  ],
                  stops: const [0.0, 0.72, 1.0],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 48),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: _updateCoverImage,
                      child: Container(
                        height: 182,
                        width: 124,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          color: t.surfaceElevated,
                          image: img != null
                              ? DecorationImage(image: img, fit: BoxFit.cover)
                              : null,
                          border: Border.all(
                            color: t.signalCoral.withValues(alpha: 0.65),
                            width: 1.5,
                          ),
                        ),
                        child: Stack(
                          children: [
                            if (_isCompleted)
                              Positioned(
                                top: 6,
                                right: 6,
                                child: FolioMonoBadge(
                                  label: folioUpper(context, l10n.completed),
                                  backgroundColor: t.statusSuccess,
                                  textColor: Colors.white,
                                  borderColor: t.statusSuccess,
                                  fontSize: 8.5,
                                ),
                              ),
                            if (widget.storyData['isOriginal'] == true ||
                                currentUserId == "codex_library_official")
                              Positioned(
                                top: 6,
                                left: 6,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: t.contrastBlock,
                                    borderRadius: BorderRadius.circular(
                                        FolioMetrics.innerRadius),
                                    border: Border.all(
                                      color: currentUserId ==
                                              "codex_library_official"
                                          ? t.petrolTeal
                                          : t.signalCoral,
                                      width: 1.2,
                                    ),
                                  ),
                                  child: Image.asset('assets/images/logo1.png',
                                      height: 11,
                                      width: 11,
                                      fit: BoxFit.contain),
                                ),
                              ),
                            if (_isUploadingCover)
                              Center(
                                child: CircularProgressIndicator(
                                    color: t.signalCoral),
                              ),
                            Positioned(
                              bottom: 8,
                              right: 8,
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: t.contrastBlock,
                                  borderRadius: BorderRadius.circular(
                                      FolioMetrics.innerRadius + 2),
                                  border: Border.all(
                                    color: t.borderSubtle,
                                    width: FolioMetrics.hairline,
                                  ),
                                ),
                                child: Icon(
                                  Icons.camera_alt_rounded,
                                  color: t.contrastInk,
                                  size: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: Text(
                        widget.storyData['title'] ?? l10n.untitled,
                        textAlign: TextAlign.center,
                        style: FolioTypography.display(
                          fontSize: 21,
                          color: t.inkPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (widget.storyData['authorName'] != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        widget.storyData['authorName'],
                        style: FolioTypography.mono(
                          fontSize: 11.5,
                          color: t.inkSecondary,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    _buildStatusBadge(
                        widget.isPublished ? 'published' : 'draft', isDark),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: Container(
          decoration: BoxDecoration(
            color: t.surfaceCard,
            border: Border(
              top: BorderSide(
                  color: t.borderSubtle, width: FolioMetrics.hairline),
              bottom: BorderSide(
                  color: t.borderSubtle, width: FolioMetrics.hairline),
            ),
          ),
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
              color: t.contrastBlock,
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
            ),
            labelColor: t.contrastInk,
            unselectedLabelColor: t.inkMuted,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            labelStyle: FolioTypography.body(
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
                color: t.contrastInk),
            unselectedLabelStyle: FolioTypography.body(
                fontWeight: FontWeight.w500, fontSize: 12.5, color: t.inkMuted),
            tabs: [
              Tab(text: l10n.overview),
              Tab(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l10n.chapters),
                    if (_cachedChapters.isNotEmpty) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: _tabController.index == 1
                              ? t.signalCoral
                              : t.signalCoral.withValues(alpha: 0.14),
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.innerRadius),
                        ),
                        child: Text(
                          "${_cachedChapters.length}",
                          style: FolioTypography.mono(
                            fontSize: 10,
                            color: _tabController.index == 1
                                ? Colors.white
                                : t.signalCoral,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Tab(text: l10n.storyWorldTitle),
              Tab(text: l10n.collaboratorsTab),
              Tab(text: l10n.analytics),
              Tab(text: l10n.settings),
            ],
          ),
        ),
      ),
    );
  }

  String _formatNumber(dynamic number) {
    if (number == null) return "0";
    int n = 0;
    if (number is int) {
      n = number;
    } else if (number is double) {
      n = number.toInt();
    } else if (number is String) {
      n = int.tryParse(number) ?? 0;
    }
    if (n >= 1000000) {
      return "${(n / 1000000).toStringAsFixed(1)}M";
    } else if (n >= 1000) {
      return "${(n / 1000).toStringAsFixed(1)}K";
    }
    return n.toString();
  }

  Map<String, String> _getLanguageInfo(String? langCode) {
    switch (langCode?.toLowerCase()) {
      case 'tr':
        return {'flag': '🇹🇷', 'name': 'Türkçe'};
      case 'en':
        return {'flag': '🇬🇧', 'name': 'English'};
      case 'de':
        return {'flag': '🇩🇪', 'name': 'Deutsch'};
      case 'fr':
        return {'flag': '🇫🇷', 'name': 'Français'};
      case 'es':
        return {'flag': '🇪🇸', 'name': 'Español'};
      case 'it':
        return {'flag': '🇮🇹', 'name': 'Italiano'};
      case 'ja':
        return {'flag': '🇯🇵', 'name': '日本語'};
      case 'ko':
        return {'flag': '🇰🇷', 'name': '한국어'};
      case 'ru':
        return {'flag': '🇷🇺', 'name': 'Русский'};
      case 'ar':
        return {'flag': '🇸🇦', 'name': 'العربية'};
      default:
        return {'flag': '🌐', 'name': langCode?.toUpperCase() ?? 'Codex'};
    }
  }

  // --- Tab 1: Overview ---
  Widget _buildOverviewTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final t = context.folio;
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .snapshots(),
      builder: (context, snapshot) {
        Map<String, dynamic> data = widget.storyData;

        if (snapshot.connectionState == ConnectionState.waiting) {
          if (_cachedStoryDetails != null) {
            data = _cachedStoryDetails!;
          } else if (!snapshot.hasData) {
            return const SingleChildScrollView(
                child: SearchResultSkeleton(count: 3));
          }
        } else if (snapshot.hasData && snapshot.data!.exists) {
          data = snapshot.data!.data() as Map<String, dynamic>;
          _cacheOverview(data);
        }

        final stats = data['stats'] as Map<String, dynamic>? ?? {};

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FolioSectionHeader(
                title: l10n.quickLook,
                actionLabel: l10n.analytics,
                onActionTap: () => _tabController.animateTo(4),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.35,
                children: [
                  _buildStatCard(l10n.views, stats['views'] ?? 0,
                      Icons.visibility_rounded, t.petrolTeal),
                  _buildStatCard(l10n.likesNoun, stats['likes'] ?? 0,
                      Icons.favorite_rounded, t.signalCoral),
                  _buildStatCard(l10n.commentsNoun, stats['comments'] ?? 0,
                      Icons.forum_rounded, t.contrastBlock),
                  _buildStatCard(l10n.libraryNoun, stats['library'] ?? 0,
                      Icons.collections_bookmark_rounded, t.statusSuccess),
                ],
              ),
              const SizedBox(height: 20),

              // Dynamic Author Tips Box (Contrast Editorial Callout)
              FolioBentoCard(
                backgroundColor: t.contrastBlock,
                borderColor: t.contrastBlock,
                borderRadius: FolioMetrics.outerRadius,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        FolioMonoBadge(
                          icon: Icons.tips_and_updates_rounded,
                          label: l10n.dashboardAuthorTipUpper,
                          backgroundColor: t.signalCoral.withValues(alpha: 0.2),
                          textColor: t.signalCoral,
                          borderColor: t.signalCoral.withValues(alpha: 0.4),
                        ),
                        const Spacer(),
                        InkWell(
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.innerRadius),
                          onTap: () {
                            setState(() {
                              _currentTipIndex = (_currentTipIndex + 1) % 5;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: t.contrastInk.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(
                                  FolioMetrics.innerRadius),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.refresh_rounded,
                                    size: 13, color: t.contrastInk),
                                const SizedBox(width: 4),
                                Text(
                                  "${_currentTipIndex + 1}/5",
                                  style: FolioTypography.mono(
                                    fontSize: 10.5,
                                    color: t.contrastInk,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: Text(
                        _localizedAuthorTips(l10n)[_currentTipIndex],
                        key: ValueKey<int>(_currentTipIndex),
                        style: FolioTypography.body(
                          fontSize: 13.5,
                          height: 1.45,
                          color: t.contrastInk,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              _buildStorySpecsCard(data, l10n),
              const SizedBox(height: 20),

              FolioSectionHeader(
                title: l10n.tutorialSearchCategoriesTitle,
                actionLabel: l10n.edit,
                onActionTap: _showFullEditModal,
              ),
              const SizedBox(height: 10),
              Builder(builder: (context) {
                final categories = (data['categories'] as List<dynamic>? ?? [])
                    .where((c) =>
                        c.toString() != 'Genel' && c.toString() != 'General')
                    .toList();

                if (categories.isEmpty) {
                  return FolioBentoCard(
                    onTap: _showFullEditModal,
                    backgroundColor: t.signalCoral.withValues(alpha: 0.08),
                    borderColor: t.signalCoral.withValues(alpha: 0.3),
                    borderRadius: FolioMetrics.midRadius,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.add_circle_outline_rounded,
                            size: 16, color: t.signalCoral),
                        const SizedBox(width: 8),
                        Text(
                          l10n.storyAddCategoryLabel,
                          style: FolioTypography.mono(
                            fontSize: 12,
                            color: t.signalCoral,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: categories
                      .map((catInfo) => FolioMonoBadge(
                            label: folioUpper(
                              context,
                              CategoryHelper.getTranslatedCategory(
                                context,
                                catInfo.toString(),
                              ),
                            ),
                            backgroundColor:
                                t.signalCoral.withValues(alpha: 0.12),
                            textColor: t.signalCoral,
                            borderColor: t.signalCoral.withValues(alpha: 0.3),
                            fontSize: 11,
                          ))
                      .toList(),
                );
              }),
              const SizedBox(height: 22),

              FolioSectionHeader(
                title: l10n.copyrights,
              ),
              const SizedBox(height: 10),
              _buildCopyrightBadge(data['copyright'], l10n),
              const SizedBox(height: 22),

              _buildQuickActionsRow(data, l10n),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStorySpecsCard(
      Map<String, dynamic> data, AppLocalizations l10n) {
    final t = context.folio;
    final langInfo = _getLanguageInfo(data['language'] as String?);
    final rawFormat = data['storyFormat'] ??
        data['readingFormat'] ??
        data['format'] ??
        (data['isAudioStory'] == true ? 'audio' : 'text');
    final format = switch (rawFormat) {
      'audio' => l10n.audioStory,
      'interactive' => l10n.webInteractiveTool,
      'text' => l10n.storyFormatTextNovel,
      _ => rawFormat.toString(),
    };
    final isMature = data['isMature'] == true;
    final stats = data['stats'] as Map<String, dynamic>?;
    final chapterCount = _cachedChapters.isNotEmpty
        ? _cachedChapters.length
        : (stats?['chapters'] ?? data['chaptersCount'] ?? 0);

    return FolioBentoCard(
      padding: const EdgeInsets.all(16),
      borderRadius: FolioMetrics.outerRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline_rounded, size: 18, color: t.signalCoral),
              const SizedBox(width: 8),
              Text(
                l10n.storySpecsHeading,
                style: FolioTypography.display(
                  fontSize: 16,
                  color: t.inkPrimary,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: _showFullEditModal,
                child: Text(
                  folioUpper(context, l10n.edit),
                  style: FolioTypography.mono(
                    fontSize: 11,
                    color: t.signalCoral,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _buildSpecItem(
                  icon: Icons.language_rounded,
                  label: l10n.languageLabel,
                  value: "${langInfo['flag']} ${langInfo['name']}",
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildSpecItem(
                  icon: Icons.menu_book_rounded,
                  label: l10n.storyFormatLabel,
                  value: format,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildSpecItem(
                  icon: isMature
                      ? Icons.explicit_rounded
                      : Icons.family_restroom_rounded,
                  label: l10n.yasSiniri,
                  value: isMature
                      ? l10n.storyAudienceAdult18
                      : l10n.storyAudienceAllAges,
                  badgeColor: isMature ? t.statusDanger : t.petrolTeal,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildSpecItem(
                  icon: Icons.library_books_rounded,
                  label: l10n.chapters,
                  value: "$chapterCount ${l10n.chapters.toLowerCase()}",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSpecItem({
    required IconData icon,
    required String label,
    required String value,
    Color? badgeColor,
  }) {
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: t.surfaceElevated,
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        border: Border.all(
          color: t.borderSubtle,
          width: FolioMetrics.hairline,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: badgeColor ?? t.signalCoral),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label.toUpperCase(),
                  style: FolioTypography.mono(
                    fontSize: 9.5,
                    color: t.inkMuted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: FolioTypography.body(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: badgeColor ?? t.inkPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
      String title, dynamic rawValue, IconData icon, Color accentColor) {
    final t = context.folio;
    final bool isContrast = accentColor == t.contrastBlock;
    final formattedValue = _formatNumber(rawValue);
    return FolioBentoCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      borderRadius: FolioMetrics.midRadius,
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isContrast
                  ? t.contrastBlock
                  : accentColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 4),
            ),
            child: Icon(
              icon,
              color: isContrast ? t.contrastInk : accentColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  formattedValue,
                  style: FolioTypography.display(
                    fontSize: 18,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title.toUpperCase(),
                  style: FolioTypography.mono(
                    fontSize: 9.5,
                    color: t.inkMuted,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsRow(
      Map<String, dynamic> data, AppLocalizations l10n) {
    final t = context.folio;
    final storyTitle =
        data['title'] ?? widget.storyData['title'] ?? l10n.untitled;
    final coverUrl = data['coverUrl'] ?? widget.storyData['coverUrl'] ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FolioSectionHeader(
          title: l10n.quickActions,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _buildActionButton(
              l10n.previewAction,
              Icons.remove_red_eye_outlined,
              t.petrolTeal,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => StoryDetailScreen(
                      storyTitle: storyTitle,
                      imageUrl: coverUrl,
                      storyId: widget.storyId ?? '',
                    ),
                  ),
                );
              },
            ),
            _buildActionButton(
              l10n.editStoryDetails,
              Icons.tune_rounded,
              t.signalCoral,
              _showFullEditModal,
            ),
            if (widget.storyId != null && widget.storyId!.isNotEmpty)
              _buildActionButton(
                l10n.quizTitle,
                Icons.quiz_rounded,
                t.petrolTeal,
                () {
                  final rawMain = data['mainCharacters'] ??
                      widget.storyData['mainCharacters'];
                  final initialChars = rawMain is List
                      ? rawMain
                          .map((e) => e.toString().trim())
                          .where((s) => s.isNotEmpty)
                          .toList()
                      : <String>[];
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StoryQuizEditorScreen(
                        storyId: widget.storyId!,
                        storyTitle: storyTitle,
                        initialMainCharacters: initialChars,
                      ),
                    ),
                  );
                },
              ),
            _buildActionButton(
              l10n.share,
              Icons.share_rounded,
              t.inkPrimary,
              () {
                final rawSlug = (widget.storyData['authorUsername'] ?? '')
                    .toString()
                    .trim()
                    .replaceAll(RegExp(r'^@+'), '')
                    .replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '');
                final shareUrl = rawSlug.isNotEmpty
                    ? "https://codexstories.com/story/$rawSlug/${widget.storyId}"
                    : "https://codexstories.com/story/${widget.storyId}";
                final shareText = "$storyTitle - Codex'te oku!\n$shareUrl";
                SharePlus.instance.share(
                  ShareParams(text: shareText, subject: storyTitle),
                );
              },
            ),
            if (!widget.isPublished) ...[
              _buildActionButton(
                l10n.publishNow,
                Icons.rocket_launch_rounded,
                t.statusSuccess,
                _publishStory,
              ),
              _buildActionButton(
                _scheduledPublishAt != null
                    ? l10n.studioScheduleEditBtn
                    : l10n.studioSchedulePublish,
                Icons.schedule_send_rounded,
                const Color(0xFFD97706),
                _schedulePublishStory,
              ),
              if (_scheduledPublishAt != null)
                _buildActionButton(
                  l10n.studioScheduleCancelBtn,
                  Icons.event_busy_rounded,
                  t.statusDanger,
                  _cancelScheduledPublish,
                ),
            ],
            _buildActionButton(
              _isCompleted ? l10n.continueAction : l10n.finishAction,
              _isCompleted
                  ? Icons.lock_open_rounded
                  : Icons.check_circle_outline_rounded,
              _isCompleted ? t.signalCoral : t.statusSuccess,
              _toggleStoryCompletion,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCopyrightBadge(String? copyrightId, AppLocalizations l10n) {
    final t = context.folio;
    String label = l10n.allRightsReserved;
    IconData icon = Icons.copyright_rounded;
    Color color = t.petrolTeal;

    if (copyrightId == 'publicDomain') {
      label = l10n.publicDomain;
      icon = Icons.public_rounded;
      color = t.statusSuccess;
    } else if (copyrightId == 'creativeCommonsAttribution') {
      label = l10n.creativeCommonsAttribution;
      icon = Icons.copyright_rounded;
      color = t.signalCoral;
    } else if (copyrightId == 'creativeCommonsNonCommercial') {
      label = l10n.creativeCommonsNonCommercial;
      icon = Icons.copyright_rounded;
      color = t.statusDanger;
    }

    return FolioBentoCard(
      backgroundColor: color.withValues(alpha: 0.08),
      borderColor: color.withValues(alpha: 0.3),
      borderRadius: FolioMetrics.midRadius,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              label,
              style: FolioTypography.body(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
      String label, IconData icon, Color color, VoidCallback onTap) {
    final t = context.folio;
    return FolioBentoCard(
      onTap: onTap,
      borderRadius: FolioMetrics.midRadius,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 17, color: color),
          const SizedBox(width: 8),
          Text(
            label,
            style: FolioTypography.body(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: t.inkPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // --- Tab 2: Chapters ---
  Widget _buildChaptersTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final t = context.folio;
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId!)
          .collection('chapters')
          .orderBy('publishedDate', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        List<dynamic> chapters = [];
        bool usingCache = false;

        if (snapshot.connectionState == ConnectionState.waiting) {
          if (_hasCachedChapters) {
            chapters = _cachedChapters;
            usingCache = true;
          } else {
            return const Padding(
              padding: EdgeInsets.only(top: 12),
              child: ChapterListSkeleton(count: 5),
            );
          }
        } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          if (_hasCachedChapters) {
            chapters = _cachedChapters;
            usingCache = true;
          } else {
            return Column(
              children: [
                if (_drafts.isNotEmpty) _buildDraftsList(isDark, l10n),
                Expanded(
                  child: Center(
                    child: FolioBentoCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 28, vertical: 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.history_edu_rounded,
                              size: 48, color: t.inkMuted),
                          const SizedBox(height: 12),
                          Text(l10n.noStoriesYet,
                              style: FolioTypography.body(
                                color: t.inkSecondary,
                                fontWeight: FontWeight.w600,
                              )),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
        } else {
          final docs = snapshot.data!.docs;
          _cacheChapters(docs);
          chapters = docs;
        }

        return Column(
          children: [
            if (_drafts.isNotEmpty) _buildDraftsList(isDark, l10n),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 120),
                itemCount: chapters.length,
                separatorBuilder: (c, i) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  Map<String, dynamic> data;
                  String docId;

                  if (usingCache) {
                    data = chapters[index] as Map<String, dynamic>;
                    docId = data['id'];
                  } else {
                    final doc = chapters[index] as DocumentSnapshot;
                    data = doc.data() as Map<String, dynamic>;
                    docId = doc.id;
                  }

                  return Opacity(
                    opacity: usingCache ? 0.65 : 1.0,
                    child: _buildTimelineChapterItem(data, docId,
                        chapters.length - index, index == chapters.length - 1),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDraftsList(bool isDark, AppLocalizations l10n) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: FolioBentoCard(
        padding: EdgeInsets.zero,
        borderRadius: FolioMetrics.outerRadius,
        borderColor: t.signalCoral.withValues(alpha: 0.3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              onTap: () =>
                  setState(() => _isDraftsExpanded = !_isDraftsExpanded),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Icon(Icons.edit_document, size: 18, color: t.signalCoral),
                    const SizedBox(width: 8),
                    Text(
                      "${l10n.draft} (${_drafts.length})",
                      style: FolioTypography.display(
                        fontSize: 15,
                        color: t.inkPrimary,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      _isDraftsExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: t.inkMuted,
                    ),
                  ],
                ),
              ),
            ),
            if (_isDraftsExpanded) ...[
              Divider(height: 1, thickness: 1, color: t.borderSubtle),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                itemCount: _drafts.length,
                separatorBuilder: (c, i) =>
                    Divider(height: 1, thickness: 1, color: t.borderSubtle),
                itemBuilder: (context, index) {
                  final draft = _drafts[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: t.signalCoral.withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.innerRadius + 2),
                      ),
                      child: Icon(Icons.edit_rounded,
                          size: 16, color: t.signalCoral),
                    ),
                    title: Text(
                      (draft['title'] as String?)?.isNotEmpty == true
                          ? draft['title']
                          : l10n.untitledChapter,
                      style: FolioTypography.body(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: t.inkPrimary),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      l10n.tapToContinue,
                      style: FolioTypography.mono(
                          fontSize: 10.5, color: t.inkMuted),
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.delete_outline_rounded,
                          size: 18, color: t.statusDanger),
                      onPressed: () async {
                        final l10n = AppLocalizations.of(context)!;
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: Text(l10n.deleteDraft,
                                style: FolioTypography.display(
                                    color: t.statusDanger, fontSize: 18)),
                            content: Text(l10n.deleteDraftConfirm,
                                style:
                                    FolioTypography.body(color: t.inkPrimary)),
                            actions: [
                              TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: Text(l10n.cancel)),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: Text(l10n.deleteAction,
                                    style: TextStyle(color: t.statusDanger)),
                              ),
                            ],
                          ),
                        );

                        if (confirm == true) {
                          await HiveCacheService.deleteChapterDraft(
                              widget.storyId!, draft['chapterId']);
                          _loadDrafts();
                        }
                      },
                    ),
                    onTap: () => _goToTextEditor(null, draft['chapterId']),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  // --- Tab 3: Story World ---
  Widget _buildWorldTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    return DefaultTabController(
      length: 6,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: t.surfaceCard,
              border: Border(
                bottom: BorderSide(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
            ),
            child: TabBar(
              isScrollable: true,
              dividerColor: Colors.transparent,
              indicatorColor: t.signalCoral,
              labelColor: t.inkPrimary,
              unselectedLabelColor: t.inkMuted,
              labelStyle:
                  FolioTypography.mono(fontSize: 11.5, color: t.inkPrimary),
              tabs: [
                Tab(text: l10n.charactersTab),
                Tab(text: l10n.glossaryTab),
                Tab(text: l10n.timelineTab),
                Tab(text: l10n.factionsTab),
                Tab(text: l10n.mapTab),
                Tab(text: l10n.relationsTab),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                CharactersTab(
                    storyId: widget.storyId!, isAuthor: true, searchQuery: ""),
                GlossaryTab(
                    storyId: widget.storyId!, isAuthor: true, searchQuery: ""),
                TimelineTab(
                    storyId: widget.storyId!, isAuthor: true, searchQuery: ""),
                FactionsTab(
                    storyId: widget.storyId!, isAuthor: true, searchQuery: ""),
                WorldMapTab(storyId: widget.storyId!, isAuthor: true),
                CharacterRelationMap(storyId: widget.storyId!, isAuthor: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Tab 4: 1-Read Nocturnal Author Analytics V2 ---
  Widget _buildAnalyticsTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final t = context.folio;
    if (widget.storyId == null || widget.storyId!.isEmpty) {
      return const SizedBox.shrink();
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FolioSectionHeader(title: l10n.detailedAnalysis),
          const SizedBox(height: 6),
          Text(
            l10n.analyticsSubtitle,
            style: FolioTypography.body(fontSize: 13, color: t.inkMuted),
          ),
          const SizedBox(height: 16),
          StoryAnalyticsV2Card(
            storyId: widget.storyId!,
            storyData: widget.storyData,
          ),
        ],
      ),
    );
  }

  // --- Tab 5: Settings (Zero redundant `.snapshots()`, Co-Author owner guard) ---
  Widget _buildSettingsTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final t = context.folio;
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final isPrimaryOwner = uid.isNotEmpty &&
        (widget.storyData['authorId']?.toString() ?? uid) == uid;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FolioSectionHeader(title: l10n.editMetadata),
          const SizedBox(height: 16),
          if (isPrimaryOwner)
            _buildSettingsItem(l10n.editStoryDetails, Icons.edit_rounded,
                t.petrolTeal, _showFullEditModal),
          if (widget.storyId != null && widget.storyId!.isNotEmpty)
            _buildSettingsItem(
                l10n.quizTitle, Icons.quiz_rounded, t.signalCoral, () {
              final rawMain = widget.storyData['mainCharacters'];
              final initialChars = rawMain is List
                  ? rawMain
                      .map((e) => e.toString().trim())
                      .where((s) => s.isNotEmpty)
                      .toList()
                  : <String>[];
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StoryQuizEditorScreen(
                    storyId: widget.storyId!,
                    storyTitle:
                        (widget.storyData['title'] ?? l10n.untitled).toString(),
                    initialMainCharacters: initialChars,
                  ),
                ),
              );
            }),
          if (isPrimaryOwner)
            _buildSettingsItem(
                _isCompleted ? l10n.markAsOngoing : l10n.markAsCompleted,
                Icons.check_circle_outline_rounded,
                t.statusSuccess,
                _toggleStoryCompletion),
          if (isPrimaryOwner) ...[
            const SizedBox(height: 36),
            FolioSectionHeader(
              title: l10n.dangerZone,
              accentColor: t.statusDanger,
            ),
            const SizedBox(height: 14),
            _buildSettingsItem(
                l10n.deleteStoryPermanently,
                Icons.delete_forever_rounded,
                t.statusDanger,
                _deleteEntireStory),
          ],
        ],
      ),
    );
  }

  Widget _buildSettingsItem(
      String title, IconData icon, Color color, VoidCallback onTap) {
    final t = context.folio;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: FolioBentoCard(
        onTap: onTap,
        borderRadius: FolioMetrics.midRadius,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius:
                    BorderRadius.circular(FolioMetrics.innerRadius + 2),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: FolioTypography.body(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: t.inkPrimary,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 14, color: t.inkMuted),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isPublished = status == 'published' || status == 'completed';
    final label = isPublished ? l10n.published : l10n.draft;
    final badgeColor = isPublished ? t.statusSuccess : t.signalCoral;
    return FolioMonoBadge(
      icon: isPublished ? Icons.check_circle_rounded : Icons.edit_note_rounded,
      label: label.toUpperCase(),
      backgroundColor: badgeColor.withValues(alpha: 0.14),
      textColor: badgeColor,
      borderColor: badgeColor.withValues(alpha: 0.35),
    );
  }

  Widget _buildTimelineChapterItem(
      Map<String, dynamic> chapter, String id, int number, bool isLast) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    int wc = chapter['wordCount'] ?? 0;
    int likes = chapter['likes'] ?? 0;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 48,
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 14),
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: t.contrastBlock,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius + 2),
                    border: Border.all(
                      color: t.signalCoral,
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "$number",
                      style: FolioTypography.mono(
                        color: t.contrastInk,
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 1.5,
                    color: isLast ? Colors.transparent : t.borderSubtle,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: FolioBentoCard(
                onTap: () => _goToEditor(chapter, id),
                borderRadius: FolioMetrics.outerRadius,
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            chapter['title'] ?? l10n.untitled,
                            style: FolioTypography.display(
                              fontSize: 16,
                              color: t.inkPrimary,
                            ),
                          ),
                        ),
                        PopupMenuButton<String>(
                          icon: Icon(Icons.more_vert_rounded,
                              size: 20, color: t.inkMuted),
                          color: t.surfaceCard,
                          itemBuilder: (ctx) => [
                            PopupMenuItem(
                                value: 'edit',
                                child: Row(children: [
                                  Icon(Icons.edit_rounded,
                                      size: 18, color: t.inkPrimary),
                                  const SizedBox(width: 8),
                                  Text(l10n.edit,
                                      style: FolioTypography.body(
                                          color: t.inkPrimary)),
                                ])),
                            PopupMenuItem(
                                value: 'delete',
                                child: Row(children: [
                                  Icon(Icons.delete_rounded,
                                      size: 18, color: t.statusDanger),
                                  const SizedBox(width: 8),
                                  Text(l10n.delete,
                                      style: FolioTypography.body(
                                          color: t.statusDanger)),
                                ])),
                          ],
                          onSelected: (val) {
                            if (val == 'edit') {
                              _goToEditor(chapter, id);
                            } else if (val == 'delete') {
                              _deleteChapter(id, wc);
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 12,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _buildDetailStat(Icons.format_align_left_rounded,
                            "$wc ${l10n.words}"),
                        _buildDetailStat(Icons.thumb_up_alt_outlined, "$likes"),
                        if (chapter['hasAudio'] == true ||
                            (chapter['audioUrl'] as String?)?.isNotEmpty ==
                                true)
                          FolioMonoBadge(
                            icon: Icons.graphic_eq_rounded,
                            label: l10n.webAudioBadge,
                            backgroundColor:
                                t.petrolTeal.withValues(alpha: 0.14),
                            textColor: t.petrolTeal,
                            borderColor: t.petrolTeal.withValues(alpha: 0.3),
                          ),
                        if (chapter['hasPoll'] == true)
                          FolioMonoBadge(
                            icon: Icons.how_to_vote_rounded,
                            label: folioUpper(context, l10n.pollBadge),
                            backgroundColor:
                                t.signalCoral.withValues(alpha: 0.14),
                            textColor: t.signalCoral,
                            borderColor: t.signalCoral.withValues(alpha: 0.3),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailStat(IconData icon, String text) {
    final t = context.folio;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: t.inkMuted),
        const SizedBox(width: 4),
        Text(
          text,
          style: FolioTypography.mono(fontSize: 11, color: t.inkSecondary),
        ),
      ],
    );
  }
}
