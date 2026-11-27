import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';
import 'dart:ui';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import 'story_editor_screen.dart';
import 'podcast_studio_screen.dart';
import 'story_detail_screen.dart';
import 'package:share_plus/share_plus.dart';
import '../services/firestore_helper.dart';
import '../services/hive_cache_service.dart';
import '../services/notification_service.dart';
import '../services/community_poll_service.dart';
import '../services/chapter_version_service.dart';
import 'package:codex_app/services/story_service.dart';
import '../utils/category_helper.dart';

import '../widgets/dashboard/analytics_card.dart';
import '../widgets/dashboard/edit_story_modal.dart';
import '../widgets/story_world/characters_tab.dart';
import '../widgets/story_world/glossary_tab.dart';
import '../widgets/story_world/timeline_tab.dart';
import '../widgets/story_world/factions_tab.dart';
import '../widgets/story_world/world_map_tab.dart';
import '../widgets/story_world/character_relation_map.dart';
import 'package:codex_app/widgets/dashboard/collaborators_section.dart';
import 'web/dashboard/web_story_dashboard_screen.dart';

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
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  // View mode state for chapters

  // Cache-first: instant UI data
  Map<String, dynamic>? _cachedStoryDetails;
  List<Map<String, dynamic>> _cachedChapters = [];
  bool _hasCachedChapters = false;
  List<Map<String, dynamic>> _drafts = [];
  bool _isDraftsExpanded = true;
  int _currentTipIndex = 0;
  final List<String> _authorTips = [
    "Kapak görselinizin kalitesi okuyucuların dikkatini çeker. Çekici kapaklar %40 daha fazla tıklanır.",
    "Bölümlerinizi 1.500 - 2.500 kelime bandında tutmak okuma tamamlama oranını %35 artırır.",
    "Evren sekmesinden karakterlerinize profil görseli ve ilişki haritası ekleyerek kurgunuzu zenginleştirin.",
    "Düzenli bir yayın takvimi (örn. haftada 2 gün) sadık bir okur kitlesi edinmenizi kolaylaştırır.",
    "Bölüm sonlarına okuyucularınızın geleceği oylayabileceği Karar Anketleri ekleyerek etkileşimi katlayın.",
  ];

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.storyData['isCompleted'] ?? false;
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
      String path =
          "story_covers/${widget.storyId}_${DateTime.now().millisecondsSinceEpoch}.jpg";
      final ref = FirebaseStorage.instance.ref().child(path);

      if (kIsWeb) {
        final bytes = await file.readAsBytes();
        await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
      } else {
        // Ensure file exists before uploading
        final fileObj = File(file.path);
        if (!fileObj.existsSync()) {
          throw Exception("File not found at path: ${file.path}");
        }
        await ref.putFile(fileObj);
      }
      String url = await ref.getDownloadURL();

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
                        child: Text(l10n.cancel.toUpperCase())),
                    ElevatedButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        style: ElevatedButton.styleFrom(
                            backgroundColor:
                                newStatus ? Colors.green : Colors.orange,
                            foregroundColor: Colors.white),
                        child: Text(l10n.ok.toUpperCase())),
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
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'isPublished': true,
        'publishedDate': FieldValue.serverTimestamp()
      });
      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .update({"stats.works": FieldValue.increment(1)});

      // BİLDİRİM: Takipçilere yeni hikaye haberi ver
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        NotificationService.notifyFollowersOfNewStory(
          authorId: currentUserId,
          authorName: user.displayName ?? "Bir Yazar",
          storyId: widget.storyId!,
          storyTitle: widget.storyData['title'] ?? "İsimsiz",
          authorImg: user.photoURL,
        );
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
                        child: Text(l10n.cancel.toUpperCase())),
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
              if (showAudio ||
                  true) // Podcast studio standard for all now for better UX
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
    final result = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (c) => StoryEditorScreen(
                storyData: widget.storyData,
                chapterData: chapter ?? {"title": "", "content": ""},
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
        _saveChapter(result as Map<String, dynamic>, chapterId);
      }
    }
  }

  Future<void> _saveChapter(Map<String, dynamic> data, String? id) async {
    final String content = data["content"] ?? "";
    int wc = content.trim().isEmpty
        ? 0
        : content.trim().split(RegExp(r'\s+')).length;
    final chapterRef = FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId!)
        .collection('chapters');

    final Map<String, dynamic> chapterData = {
      "title": data["title"],
      "content": content,
      "wordCount": wc,
      "status": data["status"],
      if (data.containsKey('audioUrl')) "audioUrl": data['audioUrl'],
      if (data.containsKey('storagePath')) "storagePath": data['storagePath'],
      if (data.containsKey('duration')) "duration": data['duration'],
      if (data.containsKey('narratorId')) "narratorId": data['narratorId'],
      if (data.containsKey('isPremiumOnly'))
        "isPremiumOnly": data['isPremiumOnly'],
      if (data.containsKey('hasPoll')) "hasPoll": data['hasPoll'],
      if (data.containsKey('pollQuestion')) "pollQuestion": data['pollQuestion'],
      if (data.containsKey('pollOptions')) "pollOptions": data['pollOptions'],
    };

    // Handle Author Voice Note
    if (data['deleteVoiceNote'] == true) {
      chapterData['authorNoteAudioUrl'] = FieldValue.delete();
    } else if (data['authorVoiceNotePath'] != null) {
      try {
        final ref = FirebaseStorage.instance.ref().child(
            'stories/${widget.storyId}/chapters/${id ?? DateTime.now().millisecondsSinceEpoch}/author_note.m4a');

        if (kIsWeb) {
          // If we have a path on web, it's likely a blob URL or similar
          // But usually we'd have bytes. If the editor passed a path, we try to read it.
          // However, on web, XFile.fromData is more common.
          // For now, let's assume it's a path we can readAsBytes if it's an XFile path.
          final xfile = XFile(data['authorVoiceNotePath']);
          final bytes = await xfile.readAsBytes();
          await ref.putData(bytes, SettableMetadata(contentType: 'audio/m4a'));
        } else {
          final file = File(data['authorVoiceNotePath']);
          await ref.putFile(file);
        }
        final url = await ref.getDownloadURL();
        chapterData['authorNoteAudioUrl'] = url;
      } catch (e) {
        debugPrint("Sesli not yükleme hatası: $e");
      }
    }

    String targetChapterId;
    if (id != null) {
      targetChapterId = id;
      final old = await chapterRef.doc(id).get();
      int diff = wc - ((old.data()?['wordCount'] as num?)?.toInt() ?? 0);

      final oldData = old.data();
      if (data['hasPoll'] == true && oldData?['pollVotes'] == null) {
        chapterData["pollVotes"] = {
          for (int i = 0; i < (data["pollOptions"] as List).length; i++)
            i.toString(): 0
        };
      }

      await chapterRef.doc(id).update(chapterData);
      if (diff != 0) {
        await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId!)
            .update({'stats.totalWords': FieldValue.increment(diff)});
      }
    } else {
      chapterData["publishedDate"] = Timestamp.now();
      chapterData["likes"] = 0;
      chapterData["comments"] = 0;

      if (data['hasPoll'] == true) {
        chapterData["pollVotes"] = {
          for (int i = 0; i < (data["pollOptions"] as List).length; i++)
            i.toString(): 0
        };
      }

      final newChapterDoc = await chapterRef.add(chapterData);
      targetChapterId = newChapterDoc.id;

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId!)
          .update({
        'stats.chapters': FieldValue.increment(1),
        'stats.totalWords': FieldValue.increment(wc),
        if (data.containsKey('audioUrl')) 'podcast.isEnabled': true,
      });

      // Update author stats (Aggregation)
      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .update({
        'stats.chapters': FieldValue.increment(1),
      });

      // BİLDİRİM: Eğer hikaye zaten yayınlanmışsa, yeni bölüm bildirimini gönder
      if (widget.isPublished) {
        final l10n = AppLocalizations.of(context)!;
        final user = FirebaseAuth.instance.currentUser;
        NotificationService.notifySubscribersOfNewChapter(
          storyId: widget.storyId!,
          storyTitle: widget.storyData['title'] ?? l10n.untitledStory,
          chapterId: newChapterDoc.id,
          chapterTitle: data["title"] ?? l10n.newChapterNotif,
          authorName: user?.displayName ?? l10n.anAuthor,
          authorImg: user?.photoURL,
        );
      }
    }

    // Sürüm geçmişi: kaydedilen her hâl otomatik olarak saklanır.
    await ChapterVersionService.instance.snapshot(
      storyId: widget.storyId!,
      chapterId: targetChapterId,
      title: (data["title"] as String?) ?? '',
      content: content,
      status: (data["status"] as String?) ?? '',
      baseContent: id != null ? data['originalContent'] as String? : null,
      baseTitle: data['originalTitle'] as String?,
      source: (data['versionSource'] as String?) ?? 'save',
    );

    // Karar / Tahmin Anketi Senkronizasyonu
    if (data['hasPoll'] == true &&
        (data['pollQuestion'] as String?)?.trim().isNotEmpty == true) {
      await CommunityPollService.instance.createOrUpdatePoll(
        storyId: widget.storyId!,
        chapterId: targetChapterId,
        question: data['pollQuestion'],
        options: List<String>.from(data['pollOptions'] ?? []),
      );
    } else if (data['hasPoll'] == false && id != null) {
      await CommunityPollService.instance.deletePoll(
        storyId: widget.storyId!,
        chapterId: id,
      );
    }
  }

  Future<void> _deleteChapter(String id, int wc) async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
            content:
                Text(l10n.deleteChapterConfirm),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(l10n.cancel.toUpperCase())),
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
    if (kIsWeb) {
      return WebStoryDashboardScreen(
        storyData: widget.storyData,
        storyId: widget.storyId ?? '',
        isPublished: widget.isPublished,
      );
    }

    if (screenWidth >= 900) {
      return _buildWebDesktopStudio(context, isDark, l10n);
    }

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0F0F0F) : const Color(0xFFF5F5FA),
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
    final String title = widget.storyData['title'] ?? l10n.untitled;
    final String? coverUrl = widget.storyData['img'] ?? widget.storyData['coverUrl'];

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0B0B10) : const Color(0xFFF0F2F8),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(72),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF14141F) : Colors.white,
            border: Border(bottom: BorderSide(color: isDark ? Colors.white10 : Colors.black12)),
          ),
          child: Row(
            children: [
              if (coverUrl != null && coverUrl.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(coverUrl, width: 44, height: 44, fit: BoxFit.cover),
                ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(l10n.yazarStudyosu1, style: GoogleFonts.outfit(
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.orangeAccent,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _goToEditor(),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(l10n.newChapter),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Row(
        children: [
          // Studio Left Navigation Sidebar
          Container(
            width: 260,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF12121A) : Colors.white,
              border: Border(right: BorderSide(color: isDark ? Colors.white10 : Colors.black12)),
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildStudioNavItem(0, Icons.dashboard_outlined, Icons.dashboard, l10n.overview, isDark),
                _buildStudioNavItem(1, Icons.auto_stories_outlined, Icons.auto_stories, l10n.bolumlerUpper, isDark),
                _buildStudioNavItem(2, Icons.public_outlined, Icons.public, l10n.storyWorld, isDark),
                _buildStudioNavItem(3, Icons.people_outline, Icons.people, l10n.collaboratorsTab, isDark),
                _buildStudioNavItem(4, Icons.analytics_outlined, Icons.analytics, l10n.analysisTab, isDark),
                _buildStudioNavItem(5, Icons.settings_outlined, Icons.settings, l10n.settings, isDark),
              ],
            ),
          ),
          // Studio Main Content Area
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

  Widget _buildStudioNavItem(
      int index, IconData icon, IconData activeIcon, String label, bool isDark) {
    final isSelected = _tabController.index == index;
    final color = isSelected
        ? Colors.orangeAccent
        : (isDark ? Colors.grey[400] : Colors.grey[700]);

    return InkWell(
      onTap: () => setState(() => _tabController.animateTo(index)),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? Colors.orangeAccent.withValues(alpha: 0.15) : Colors.orange.withValues(alpha: 0.08))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: Colors.orangeAccent.withValues(alpha: 0.4))
              : null,
        ),
        child: Row(
          children: [
            Icon(isSelected ? activeIcon : icon, color: color, size: 20),
            const SizedBox(width: 14),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? (isDark ? Colors.white : Colors.black87) : color,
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
      return null; // Hide on World and Collaborators Tab
    }

    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF9800).withValues(alpha: 0.45),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: FloatingActionButton.extended(
        onPressed: () => _goToEditor(),
        label: Text(
          l10n.newChapter,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w800,
            fontSize: 14,
            letterSpacing: 0.3,
          ),
        ),
        icon: const Icon(Icons.add_rounded, size: 20),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        highlightElevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
      ),
    );
  }

  Widget _buildCinematicHeader(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    String? imageUrl = widget.storyData["img"] ?? widget.storyData["coverUrl"];
    final bool isLocal = widget.storyData["isLocalImage"] == true;
    final ImageProvider img = (isLocal && imageUrl != null)
        ? FileImage(File(imageUrl)) as ImageProvider
        : NetworkImage(imageUrl ?? "https://picsum.photos/150");

    return SliverAppBar(
      expandedHeight: 340,
      pinned: true,
      stretch: true,
      backgroundColor: isDark ? const Color(0xFF0F0F0F) : Colors.white,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios_new_rounded,
            color: isDark ? Colors.white : Colors.black87, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [
          StretchMode.zoomBackground,
          StretchMode.blurBackground
        ],
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image(image: img, fit: BoxFit.cover),
            ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.3),
                        isDark
                            ? const Color(0xFF0F0F0F)
                            : const Color(0xFFF5F5FA),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: _updateCoverImage,
                    child: Container(
                      height: 190,
                      width: 128,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withValues(alpha: 0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 10))
                        ],
                        image: DecorationImage(image: img, fit: BoxFit.cover),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2),
                            width: 1.5),
                      ),
                      child: Stack(
                        children: [
                          if (_isCompleted)
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.green.withValues(alpha: 0.9),
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomLeft: Radius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  l10n.completed.toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          if (widget.storyData['isOriginal'] == true ||
                              currentUserId == "codex_library_official")
                            Positioned(
                              top: 6,
                              left: 6,
                              child: Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.6),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: (currentUserId ==
                                                  "codex_library_official"
                                              ? Colors.cyanAccent
                                              : Colors.amber)
                                          .withValues(alpha: 0.8),
                                      width: 1.2),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.4),
                                        blurRadius: 4)
                                  ],
                                ),
                                child: Image.asset('assets/images/logo1.png',
                                    height: 10, width: 10, fit: BoxFit.contain),
                              ),
                            ),
                          if (_isUploadingCover)
                            const Center(
                                child: CircularProgressIndicator(
                                    color: Colors.white)),
                          // Cover Edit Affordance Badge
                          Positioned(
                            bottom: 8,
                            right: 8,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.65),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.4),
                                  width: 1.2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.5),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.camera_alt_rounded,
                                color: Colors.white,
                                size: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      widget.storyData['title'] ?? l10n.untitled,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.merriweather(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (widget.storyData['authorName'] != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      widget.storyData['authorName'],
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        color: isDark ? Colors.white60 : Colors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  _buildStatusBadge(
                      widget.isPublished ? 'published' : 'draft', isDark),
                ],
              ),
            ),
          ],
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0F0F0F) : Colors.white,
            border: Border(
              bottom: BorderSide(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.06),
                width: 1,
              ),
            ),
          ),
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            dividerColor: Colors.transparent,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF9800), Color(0xFFFF5722)],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF9800).withValues(alpha: 0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            labelColor: Colors.white,
            unselectedLabelColor: isDark ? Colors.white60 : Colors.black54,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 13),
            unselectedLabelStyle: GoogleFonts.outfit(fontWeight: FontWeight.w500, fontSize: 13),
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
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: _tabController.index == 1
                              ? Colors.white.withValues(alpha: 0.25)
                              : Colors.orange.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          "${_cachedChapters.length}",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: _tabController.index == 1
                                ? Colors.white
                                : Colors.orangeAccent,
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
        return {'flag': '🌐', 'name': langCode?.toUpperCase() ?? 'Türkçe'};
    }
  }

  // --- Tab 1: Overview ---
  Widget _buildOverviewTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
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
            return const Center(child: CircularProgressIndicator());
          }
        } else if (snapshot.hasData && snapshot.data!.exists) {
          data = snapshot.data!.data() as Map<String, dynamic>;
          _cacheOverview(data);
        }

        final stats = data['stats'] as Map<String, dynamic>? ?? {};

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quick Look Header with View Analytics shortcut
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.quickLook,
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _tabController.animateTo(4),
                    icon: const Icon(Icons.insights_rounded, size: 16, color: Colors.orangeAccent),
                    label: Text(
                      l10n.analytics,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.orangeAccent,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.5,
                children: [
                  _buildStatCard(l10n.views, stats['views'] ?? 0,
                      Icons.visibility_rounded, const Color(0xFF00E5FF), isDark),
                  _buildStatCard(l10n.likesNoun, stats['likes'] ?? 0,
                      Icons.favorite_rounded, const Color(0xFFFF2A6D), isDark),
                  _buildStatCard(l10n.commentsNoun, stats['comments'] ?? 0,
                      Icons.forum_rounded, const Color(0xFFFFB300), isDark),
                  _buildStatCard(l10n.libraryNoun, stats['library'] ?? 0,
                      Icons.collections_bookmark_rounded, const Color(0xFF00E676), isDark),
                ],
              ),
              const SizedBox(height: 24),

              // Dynamic Author Tips Box
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.orange.withValues(alpha: isDark ? 0.15 : 0.08),
                      Colors.deepOrange.withValues(alpha: isDark ? 0.05 : 0.02),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.orangeAccent.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.orangeAccent.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.tips_and_updates_rounded,
                              size: 16, color: Colors.orangeAccent),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.localeName == 'tr' ? "Yazar İpucu" : "Author Tip",
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.orangeAccent,
                          ),
                        ),
                        const Spacer(),
                        InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            setState(() {
                              _currentTipIndex =
                                  (_currentTipIndex + 1) % _authorTips.length;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            child: Row(
                              children: [
                                Icon(Icons.refresh_rounded,
                                    size: 14,
                                    color:
                                        isDark ? Colors.white60 : Colors.black45),
                                const SizedBox(width: 4),
                                Text(
                                  "${_currentTipIndex + 1}/${_authorTips.length}",
                                  style: GoogleFonts.outfit(
                                    fontSize: 11,
                                    color:
                                        isDark ? Colors.white60 : Colors.black45,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: Text(
                        _authorTips[_currentTipIndex],
                        key: ValueKey<int>(_currentTipIndex),
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          height: 1.4,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Story Specs Card (Hikaye Künyesi)
              _buildStorySpecsCard(data, isDark, l10n),
              const SizedBox(height: 24),

              // Categories Section with Quick Edit
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.localeName == 'tr' ? "Kategoriler" : "Categories",
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined,
                        size: 18, color: Colors.orangeAccent),
                    tooltip: l10n.editStoryDetails,
                    onPressed: _showFullEditModal,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Builder(builder: (context) {
                final categories = (data['categories'] as List<dynamic>? ?? [])
                    .where((c) =>
                        c.toString() != 'Genel' && c.toString() != 'General')
                    .toList();

                if (categories.isEmpty) {
                  return InkWell(
                    onTap: _showFullEditModal,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: Colors.orangeAccent.withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.add_circle_outline_rounded,
                              size: 16, color: Colors.orangeAccent),
                          const SizedBox(width: 8),
                          Text(
                            l10n.localeName == 'tr'
                                ? "Kategori ekle"
                                : "Add category",
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.orangeAccent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: categories
                      .map((catInfo) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              color:
                                  Colors.orangeAccent.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: Colors.orangeAccent
                                      .withValues(alpha: 0.3)),
                            ),
                            child: Text(
                              CategoryHelper.getTranslatedCategory(
                                  context, catInfo.toString()),
                              style: GoogleFonts.outfit(
                                fontSize: 12,
                                color: Colors.orangeAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ))
                      .toList(),
                );
              }),
              const SizedBox(height: 24),

              // Copyright Section
              Text(l10n.copyrights,
                  style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87)),
              const SizedBox(height: 12),
              _buildCopyrightBadge(data['copyright'], isDark, l10n),
              const SizedBox(height: 24),

              // Quick Actions
              _buildQuickActionsRow(data, isDark, l10n),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStorySpecsCard(
      Map<String, dynamic> data, bool isDark, AppLocalizations l10n) {
    final langInfo = _getLanguageInfo(data['language'] as String?);
    final format = data['readingFormat'] ??
        data['format'] ??
        (l10n.localeName == 'tr' ? 'Metin' : 'Text');
    final isMature = data['isMature'] == true;
    final chapterCount = _cachedChapters.isNotEmpty
        ? _cachedChapters.length
        : (data['chaptersCount'] ?? 0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline_rounded,
                  size: 18, color: Colors.orangeAccent),
              const SizedBox(width: 8),
              Text(
                l10n.localeName == 'tr' ? "Hikaye Künyesi" : "Story Specs",
                style: GoogleFonts.outfit(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: _showFullEditModal,
                child: Text(
                  l10n.edit,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.orangeAccent,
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
                  label: l10n.localeName == 'tr' ? "Dil" : "Language",
                  value: "${langInfo['flag']} ${langInfo['name']}",
                  isDark: isDark,
                ),
              ),
              Expanded(
                child: _buildSpecItem(
                  icon: Icons.menu_book_rounded,
                  label: l10n.localeName == 'tr' ? "Format" : "Format",
                  value: "$format",
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildSpecItem(
                  icon: isMature
                      ? Icons.explicit_rounded
                      : Icons.family_restroom_rounded,
                  label: l10n.localeName == 'tr' ? "Yaş Sınırı" : "Rating",
                  value: isMature
                      ? "+18 Yetişkin"
                      : (l10n.localeName == 'tr' ? "Genel Kitle" : "All Ages"),
                  isDark: isDark,
                  badgeColor: isMature ? Colors.redAccent : Colors.teal,
                ),
              ),
              Expanded(
                child: _buildSpecItem(
                  icon: Icons.library_books_rounded,
                  label: l10n.localeName == 'tr' ? "Bölümler" : "Chapters",
                  value: "$chapterCount ${l10n.chapters.toLowerCase()}",
                  isDark: isDark,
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
    required bool isDark,
    Color? badgeColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      margin: const EdgeInsets.only(right: 4),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF252525) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.04),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: badgeColor ?? Colors.orangeAccent),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    color: isDark ? Colors.white54 : Colors.black45,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: badgeColor ??
                        (isDark ? Colors.white : Colors.black87),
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

  Widget _buildStatCard(String title, dynamic rawValue, IconData icon,
      Color primaryColor, bool isDark) {
    final formattedValue = _formatNumber(rawValue);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            primaryColor.withValues(alpha: isDark ? 0.18 : 0.08),
            primaryColor.withValues(alpha: isDark ? 0.05 : 0.02),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: primaryColor.withValues(alpha: isDark ? 0.3 : 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: isDark ? 0.12 : 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: primaryColor, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  formattedValue,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    color: isDark ? Colors.white60 : Colors.black54,
                    fontWeight: FontWeight.w500,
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
      Map<String, dynamic> data, bool isDark, AppLocalizations l10n) {
    final storyTitle =
        data['title'] ?? widget.storyData['title'] ?? l10n.untitled;
    final coverUrl = data['coverUrl'] ?? widget.storyData['coverUrl'] ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.quickActions,
            style:
                GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildActionButton(
              l10n.previewAction,
              Icons.remove_red_eye_outlined,
              const Color(0xFF00E5FF),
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
              Colors.orangeAccent,
              _showFullEditModal,
            ),
            _buildActionButton(
              l10n.share,
              Icons.share_rounded,
              const Color(0xFF7C4DFF),
              () {
                final shareText =
                    "$storyTitle - Codex'te oku!\nhttps://codex.com/story/${widget.storyId}";
                Share.share(shareText, subject: storyTitle);
              },
            ),
            if (!widget.isPublished)
              _buildActionButton(
                l10n.publishNow,
                Icons.rocket_launch_rounded,
                Colors.greenAccent,
                _publishStory,
              ),
            _buildActionButton(
              _isCompleted ? l10n.continueAction : l10n.finishAction,
              _isCompleted
                  ? Icons.lock_open_rounded
                  : Icons.check_circle_outline_rounded,
              _isCompleted ? Colors.amber : const Color(0xFF00E676),
              _toggleStoryCompletion,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCopyrightBadge(
      String? copyrightId, bool isDark, AppLocalizations l10n) {
    String label = l10n.allRightsReserved;
    IconData icon = Icons.copyright_rounded;
    Color color = Colors.blueAccent;

    if (copyrightId == 'publicDomain') {
      label = l10n.publicDomain;
      icon = Icons.public_rounded;
      color = Colors.greenAccent;
    } else if (copyrightId == 'creativeCommonsAttribution') {
      label = l10n.creativeCommonsAttribution;
      icon = Icons.copyright_rounded;
      color = Colors.orangeAccent;
    } else if (copyrightId == 'creativeCommonsNonCommercial') {
      label = l10n.creativeCommonsNonCommercial;
      icon = Icons.copyright_rounded;
      color = Colors.redAccent;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? color.withValues(alpha: 0.9) : color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
      String label, IconData icon, Color color, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color.withValues(alpha: 0.12),
        foregroundColor: color,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: color.withValues(alpha: 0.3), width: 1),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        textStyle:
            GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
      ),
    );
  }

  // --- Tab 2: Chapters ---
  Widget _buildChaptersTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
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
            return const Center(child: CircularProgressIndicator());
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
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.history_edu,
                            size: 64, color: Colors.grey.withValues(alpha: 0.3)),
                        const SizedBox(height: 16),
                        Text(l10n.noStoriesYet,
                            style: GoogleFonts.outfit(color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
        } else {
          // Live Data
          final docs = snapshot.data!.docs;
          _cacheChapters(docs);
          chapters = docs;
        }

        return Column(
          children: [
            if (_drafts.isNotEmpty) _buildDraftsList(isDark, l10n),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
                itemCount: chapters.length,
                separatorBuilder: (c, i) => const SizedBox(height: 12),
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
                    opacity: usingCache ? 0.6 : 1.0,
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
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      color: isDark ? const Color(0xFF1E1E1E) : Colors.grey.shade50,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => setState(() => _isDraftsExpanded = !_isDraftsExpanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  Icon(Icons.edit_document, size: 18, color: Colors.amber.shade700),
                  const SizedBox(width: 8),
                  Text(
                    "${l10n.draft} (${_drafts.length})",
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: isDark ? Colors.white70 : Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    _isDraftsExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    size: 20,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ),
          if (_isDraftsExpanded)
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              itemCount: _drafts.length,
              separatorBuilder: (c, i) => const Divider(height: 1, thickness: 1),
              itemBuilder: (context, index) {
                final draft = _drafts[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.amber.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.edit, size: 16, color: Colors.amber.shade700),
                  ),
                  title: Text(
                    (draft['title'] as String?)?.isNotEmpty == true 
                        ? draft['title'] 
                        : l10n.untitledChapter,
                    style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    l10n.tapToContinue,
                    style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, size: 18, color: Colors.redAccent),
                    onPressed: () async {
                      final l10n = AppLocalizations.of(context)!;
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: Text(l10n.deleteDraft, style: GoogleFonts.outfit(color: Colors.redAccent)),
                          content: Text(l10n.deleteDraftConfirm, style: GoogleFonts.outfit()),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
                            TextButton(
                              onPressed: () => Navigator.pop(ctx, true), 
                              child: Text(l10n.deleteAction, style: TextStyle(color: Colors.redAccent))
                            ),
                          ],
                        )
                      );
                      
                      if (confirm == true) {
                        await HiveCacheService.deleteChapterDraft(widget.storyId!, draft['chapterId']);
                        _loadDrafts();
                      }
                    },
                  ),
                  onTap: () {
                    // Open the editor
                    _goToTextEditor(null, draft['chapterId']);
                  },
                );
              },
            ),
          const Divider(height: 1, thickness: 1),
        ],
      ),
    );
  }

  // --- Tab 3: Story World ---
  Widget _buildWorldTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    return DefaultTabController(
      length: 6,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            dividerColor: Colors.transparent,
            indicatorColor: Colors.orangeAccent,
            labelStyle:
                GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 12),
            tabs: [
              Tab(text: l10n.charactersTab),
              Tab(text: l10n.glossaryTab),
              Tab(text: l10n.timelineTab),
              Tab(text: l10n.factionsTab),
              Tab(text: l10n.mapTab),
              Tab(text: l10n.relationsTab),
            ],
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

  // --- Tab 4: Analytics ---
  Widget _buildAnalyticsTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData)
          return const Center(child: CircularProgressIndicator());
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.detailedAnalysis,
                  style: GoogleFonts.outfit(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(l10n.analyticsSubtitle,
                  style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey)),
              const SizedBox(height: 24),
              AnalyticsCard(
                  storyId: widget.storyId!,
                  storyStats: snapshot.data!.get('stats') ?? {}),
            ],
          ),
        );
      },
    );
  }

  // --- Tab 5: Settings ---
  Widget _buildSettingsTab(
      BuildContext context, bool isDark, AppLocalizations l10n) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.editMetadata,
                  style: GoogleFonts.outfit(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              _buildSettingsItem(l10n.editStoryDetails,
                  Icons.edit_rounded, Colors.blue, _showFullEditModal, isDark),
              _buildSettingsItem(
                  _isCompleted ? l10n.markAsOngoing : l10n.markAsCompleted,
                  Icons.check_circle_outline,
                  Colors.green,
                  _toggleStoryCompletion,
                  isDark),
              const SizedBox(height: 48),
              Text(l10n.dangerZone,
                  style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.redAccent)),
              const SizedBox(height: 16),
              _buildSettingsItem(
                  l10n.deleteStoryPermanently,
                  Icons.delete_forever_rounded,
                  Colors.redAccent,
                  _deleteEntireStory,
                  isDark),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSettingsItem(String title, IconData icon, Color color,
      VoidCallback onTap, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(title,
            style:
                GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded,
            size: 14, color: Colors.grey),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
                color: isDark
                    ? Colors.white10
                    : Colors.black.withValues(alpha: 0.05))),
        tileColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      ),
    );
  }

  Widget _buildStatusBadge(String status, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final isPublished = status == 'published' || status == 'completed';
    final label = isPublished ? l10n.published : l10n.draft;
    final badgeColor =
        isPublished ? const Color(0xFF00E676) : Colors.orangeAccent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: badgeColor.withValues(alpha: 0.5), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: badgeColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: badgeColor.withValues(alpha: 0.6),
                  blurRadius: 4,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label.toUpperCase(),
            style: GoogleFonts.outfit(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
                color: badgeColor),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineChapterItem(
      Map<String, dynamic> chapter, String id, int number, bool isLast) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    int wc = chapter['wordCount'] ?? 0;
    int likes = chapter['likes'] ?? 0;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline Line
          SizedBox(
            width: 60,
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 16),
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: Colors.orangeAccent, width: 2),
                      boxShadow: [
                        BoxShadow(
                            color:
                                Colors.orangeAccent.withValues(alpha: 0.3),
                            blurRadius: 8,
                            spreadRadius: 2)
                      ]),
                  child: Center(
                      child: Text("$number",
                          style: GoogleFonts.poppins(
                              color: Colors.orangeAccent,
                              fontWeight: FontWeight.bold,
                              fontSize: 12))),
                ),
                Expanded(
                    child: Container(
                        width: 2,
                        decoration: BoxDecoration(
                            gradient: isLast
                                ? null
                                : LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                        Colors.orangeAccent
                                            .withValues(alpha: 0.5),
                                        Colors.orangeAccent
                                            .withValues(alpha: 0.0),
                                      ])))),
              ],
            ),
          ),
          // Content Card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0, bottom: 24.0),
              child: GestureDetector(
                onTap: () => _goToEditor(chapter, id),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4))
                      ],
                      border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.1)
                              : Colors.grey.withValues(alpha: 0.1))),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              chapter['title'] ?? l10n.untitled,
                              style: GoogleFonts.merriweather(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color:
                                      isDark ? Colors.white : Colors.black87),
                            ),
                          ),
                          PopupMenuButton<String>(
                            icon: Icon(Icons.more_vert,
                                size: 20,
                                color: Colors.grey.withValues(alpha: 0.5)),
                            itemBuilder: (ctx) => [
                              PopupMenuItem(
                                  value: 'edit',
                                  child: Row(children: [
                                    const Icon(Icons.edit, size: 18),
                                    const SizedBox(width: 8),
                                    Text(l10n.edit)
                                  ])),
                              PopupMenuItem(
                                  value: 'delete',
                                  child: Row(children: [
                                    const Icon(Icons.delete,
                                        size: 18, color: Colors.red),
                                    const SizedBox(width: 8),
                                    Text(l10n.delete,
                                        style:
                                            const TextStyle(color: Colors.red))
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
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildDetailStat(Icons.format_align_left,
                              "$wc ${l10n.words}", isDark),
                          const SizedBox(width: 16),
                          _buildDetailStat(
                              Icons.thumb_up_alt_outlined, "$likes", isDark),
                          if (chapter['hasAudio'] == true ||
                              (chapter['audioUrl'] as String?)?.isNotEmpty ==
                                  true) ...[
                            const SizedBox(width: 16),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.purpleAccent
                                    .withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: Colors.purpleAccent
                                        .withValues(alpha: 0.3)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.graphic_eq_rounded,
                                      size: 13, color: Colors.purpleAccent),
                                  const SizedBox(width: 4),
                                  Text(
                                    l10n.localeName == 'tr' ? "Sesli" : "Audio",
                                    style: GoogleFonts.outfit(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.purpleAccent,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          if (chapter['hasPoll'] == true) ...[
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFF7C4DFF)
                                    .withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: const Color(0xFF7C4DFF)
                                        .withValues(alpha: 0.3)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.how_to_vote_rounded,
                                      size: 13, color: Color(0xFF7C4DFF)),
                                  const SizedBox(width: 4),
                                  Text(
                                    l10n.pollBadge,
                                    style: GoogleFonts.outfit(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF7C4DFF),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailStat(IconData icon, String text, bool isDark) {
    return Row(
      children: [
        Icon(icon,
            size: 14, color: isDark ? Colors.grey[400] : Colors.grey[600]),
        const SizedBox(width: 4),
        Text(text,
            style: GoogleFonts.poppins(
                fontSize: 12,
                color: isDark ? Colors.grey[400] : Colors.grey[600])),
      ],
    );
  }
}
